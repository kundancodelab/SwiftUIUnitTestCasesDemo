//
//  SignUpAPIResources.swift
//  TestCaseDemo
//
//  Created by ibarts on 11/07/26.
//

import Foundation

struct SignUpAPIResources {
    func signUp(request: SignUpRequest)  async throws -> SignUpResponse {
        return try await NetworkClient().request(type: AuthenticationEndpoints.signUp)
        
    }
}
