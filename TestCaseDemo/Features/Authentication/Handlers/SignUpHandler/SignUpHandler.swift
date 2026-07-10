//
//  SignUpHandler.swift
//  TestCaseDemo
//
//  Created by ibarts on 11/07/26.
//


import Foundation


struct SignUpHandler {

    private let validation = SignupValidation()
    private let signUpApiResource = SignUpAPIResources()

    func signUp(request: SignUpRequest) async throws -> SignUpData {
        
        let validationResult = validation.validate(request: request)
        if(validationResult.isValid) {
            do {
                let response = try await signUpApiResource.signUp(request: request)
                return SignUpData(errorMessage: nil, response: response)
            } catch {
                return SignUpData(errorMessage: "Error: \(error.localizedDescription)", response: nil)
            }
            
        } else {
            return SignUpData(errorMessage: "Validation Error Please check the fields", response: nil)
        }
    }
 
}
