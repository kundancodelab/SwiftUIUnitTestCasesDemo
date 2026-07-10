//
//  APIManager.swift
//  FrameInvaders
//
//  Created by ibarts on 01/07/26.
//

import Foundation

protocol NetworkClientProtocol {
    func request<T: Codable>(type: EndPointType) async throws -> T
}

// Concreate classs NetworkClient who confirms NetworkClientProtocol
final class NetworkClient: NetworkClientProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder
    
    init(session: URLSession = .shared,
         decoder: JSONDecoder = JSONDecoder(),
         encoder: JSONEncoder = JSONEncoder()) {
        self.session = session
        self.decoder = decoder
        self.encoder = encoder
    }

    func request<T: Codable>(type: EndPointType) async throws -> T {
        // Validate URL
        guard let url = type.url else {
            throw DataError.invalidURL
        }
        
        // Build request
        var request = URLRequest(url: url)
        request.httpMethod = type.httpMethod?.rawValue ?? "GET"
        
        // Add body if needed
        if let body = type.httpBody {
            do {
                request.httpBody = try encoder.encode(body)
                request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            } catch {
                throw DataError.invalidRequest
            }
        }
        
        // Add headers
        type.header?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        // Make request with timeout
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        let session = URLSession(configuration: configuration)
        
        do {
            let (data, response) = try await session.data(for: request)
            
            // Validate response
            guard let httpResponse = response as? HTTPURLResponse else {
                throw DataError.invalidResponse
            }
            
            // Check status code
            try validateStatusCode(httpResponse.statusCode, data: data)
            
            // Check if data is empty
            guard !data.isEmpty else {
                if T.self == EmptyResponse.self {
                    return EmptyResponse() as! T
                }
                throw DataError.noData
            }
            
            // Decode data
            do {
                return try decoder.decode(T.self, from: data)
            } catch {
                // Try to decode error response
                if let apiError = try? decoder.decode(APIErrorResponse.self, from: data) {
                    if let errorDetail = apiError.error {
                        throw DataError.apiError(code: errorDetail.code, message: errorDetail.message)
                    }
                    if let message = apiError.message {
                        throw DataError.custom(message: message)
                    }
                }
                throw DataError.decodingError(error)
            }
            
        } catch let error as DataError {
            // Re-throw our custom errors
            throw error
        } catch let error as NSError {
            // Convert URLSession errors to our error types
            switch error.code {
            case NSURLErrorNotConnectedToInternet:
                throw DataError.noInternetConnection
            case NSURLErrorTimedOut:
                throw DataError.requestTimeout
            default:
                throw DataError.networkError(error)
            }
        }
    }
    
    private func validateStatusCode(_ statusCode: Int, data: Data) throws {
        switch statusCode {
        case 200...299:
            return // Success
            
        case 400:
            let errorMessage = parseErrorMessage(from: data) ?? "Bad request"
            throw DataError.badRequest(message: errorMessage)
            
        case 401:
            // Trigger logout or token refresh
            throw DataError.unauthorized
            
        case 403:
            throw DataError.forbidden
            
        case 404:
            throw DataError.notFound
            
        case 500...599:
            let errorMessage = parseErrorMessage(from: data) ?? "Internal server error"
            throw DataError.serverError(statusCode, message: errorMessage)
            
        default:
            throw DataError.invalidStatusCode(statusCode)
        }
    }
    
    private func parseErrorMessage(from data: Data) -> String? {
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return nil
        }
        
        // Try common error formats
        if let message = json["message"] as? String {
            return message
        }
        if let error = json["error"] as? String {
            return error
        }
        if let error = json["error"] as? [String: Any],
           let message = error["message"] as? String {
            return message
        }
        return nil
    }
}

