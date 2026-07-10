//
//  SignuUpResponse.swift
//  TestCaseDemo
//
//  Created by ibarts on 11/07/26.
//

import Foundation
import Foundation


struct SignUpResponse : Codable {

    let errorMessage: String?
    let data: SignUpResponseData?
}

struct SignUpResponseData : Codable
{
    let userName: String
    let userID: Int
    let email: String

    enum CodingKeys: String, CodingKey {
        case userName
        case userID = "userId"
        case email
    }
}
