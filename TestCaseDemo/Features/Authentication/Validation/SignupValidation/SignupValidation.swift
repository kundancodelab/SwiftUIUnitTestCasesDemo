//
//  SignupValidation.swift
//  TestCaseDemo
//
//  Created by ibarts on 10/07/26.
//

import Foundation


struct SignupValidation {
    
    func validate(request: SignUpRequest) -> ValidationResponse {

        guard !request.userEmail.isEmpty  && !request.userPassword.isEmpty else {
            return ValidationResponse(message: "email or password cannot be empty", isValid: false)
        }

        guard request.userEmail.isValidEmail() else {
            return ValidationResponse(message: "email id is invalid", isValid: false)
        }
        
        guard request.userPassword.count >= 6 else {
            return ValidationResponse(message: "password should be minimum 6 characters", isValid: false)
        }
        
        return ValidationResponse(message: nil, isValid: true)
    }
}
