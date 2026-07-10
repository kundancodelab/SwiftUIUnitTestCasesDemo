//
//  SignUpViewModel.swift
//  TestCaseDemo
//
//  Created by ibarts on 11/07/26.
//

import Foundation

import Combine
@MainActor
class SignUpViewModel: ObservableObject {
    
    @Published var isLoading: Bool = false
    @Published var isSuccess: Bool = false
    @Published var error: String? = nil
    
    @Published private var  loginAPISuccessResponse:String? = nil
    
    init() {
        print("LoginViewModel init")
    }
    
    
    deinit {
        print("LoginViewModel deinit")
    }
    
    
    
    func SignUp(useremail: String, password: String) {
        LoginHandler().authenticateUser(request: LoginRequest(userEmail: useremail, userPassword: password), completionHandler: { [weak self] (result) in
            DispatchQueue.main.async {
                if let loginResult = result?.response {
                    self?.isSuccess = true
                    self?.loginAPISuccessResponse = loginResult.errorMessage
                }else {
                    self?.error =  result?.errorMessage
                }
            }
        })
        
    }
}
