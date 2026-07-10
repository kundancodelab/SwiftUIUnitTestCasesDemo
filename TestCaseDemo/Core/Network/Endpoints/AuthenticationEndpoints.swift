//
//  BugsReportingEndPoints.swift
//  FrameInvaders
//
//  Created by ibarts on 08/07/26.
//

import Foundation

enum LoginEndpoints {
    case login
    case signUp
}

extension BugsReportingEndPoints: EndPointType {
    var baseURL: String {
       "www.google.com"
    }
    
    var path: String {
      switch self {
            case .login:
          return "/login"
      case .signUp:
          return "/signUp"
        }
    }
    
    var url: URL? {
        switch self {
        case .login:
            return URL(string: "\(baseURL)\(path)")
        case .signUp:
            return URL(string: "\(baseURL)\(path)")
        }
       
    }
    
    var httpMethod:     HTTPMethods? {
        switch self {
        case .login:
            return .post
        case .signUp:
            return .post
        }
    }
    
    var httpBody: (any Encodable)? {
        nil
    }
    
    var header: [String : String]? {
        nil
    }
    
    var mockFileName: String {
        "Users"
    }
    
    
}

