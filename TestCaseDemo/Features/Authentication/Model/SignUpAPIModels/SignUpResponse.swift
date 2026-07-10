//
//  SignuUpResponse.swift
//  TestCaseDemo
//
//  Created by ibarts on 11/07/26.
//

import Foundation
import Foundation


struct SignUpResponse : Decodable {

    let errorMessage: String?
    let data: SignUpResponseData?
}

struct SignUpResponseData : Decodable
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
