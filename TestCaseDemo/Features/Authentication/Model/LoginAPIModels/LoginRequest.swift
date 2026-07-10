//
//  LoginRequest.swift
//  TestCaseDemo
//
//  Created by ibarts on 10/07/26.
//

import Foundation


struct LoginRequest: Encodable {
    let userEmail, userPassword: String
}
