//
//  DataError.swift
//  FrameInvaders
//
//  Created by ibarts on 08/07/26.
//

import Foundation

// 1. Comprehensive Error Enum
enum DataError: Error, LocalizedError {
    // Network errors
    case networkError(Error)
    case noInternetConnection
    case requestTimeout
    
    // URL & Request errors
    case invalidURL
    case invalidRequest
    
    // Response errors
    case invalidResponse
    case invalidStatusCode(Int)
    case noData
    case decodingError(Error)
    
    // Authentication errors
    case unauthorized
    case forbidden
    case tokenExpired
    
    // Server errors
    case serverError(Int, message: String?)
    case badRequest(message: String?)
    case notFound
    
    // API specific errors
    case apiError(code: String, message: String)
    case custom(message: String)
    
    // LocalizedError conformance for user-friendly messages
    var errorDescription: String? {
        switch self {
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .noInternetConnection:
            return "No internet connection. Please check your network."
        case .requestTimeout:
            return "Request timed out. Please try again."
        case .invalidURL:
            return "Invalid URL. Please contact support."
        case .invalidRequest:
            return "Invalid request. Please try again."
        case .invalidResponse:
            return "Invalid response from server."
        case .invalidStatusCode(let code):
            return "Server returned status code: \(code)"
        case .noData:
            return "No data received from server."
        case .decodingError(let error):
            return "Failed to parse data: \(error.localizedDescription)"
        case .unauthorized:
            return "Please login to continue."
        case .forbidden:
            return "You don't have permission to access this resource."
        case .tokenExpired:
            return "Session expired. Please login again."
        case .serverError(let code, let message):
            return "Server error (\(code)): \(message ?? "Please try again later.")"
        case .badRequest(let message):
            return "Bad request: \(message ?? "Please check your input.")"
        case .notFound:
            return "Resource not found."
        case .apiError(let code, let message):
            return "API Error [\(code)]: \(message)"
        case .custom(let message):
            return message
        }
    }
}
