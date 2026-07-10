//
//  BugsReportingEndPoints.swift
//  FrameInvaders
//
//  Created by ibarts on 08/07/26.
//

import Foundation

enum BugsReportingEndPoints {
    case fetchAllBugs
    case reportBugs(CreateBugTicketRequest)
}

extension BugsReportingEndPoints: EndPointType {
    var baseURL: String {
        Config.baseUrl()
    }
    
    var path: String {
      switch self {
            case .fetchAllBugs:
          return "/bugs"
      case .reportBugs:
          return "/bugs"
        }
    }
    
    var url: URL? {
        switch self {
        case .fetchAllBugs:
            return URL(string: "\(baseURL)\(path)")
        case .reportBugs:
            return URL(string: "\(baseURL)\(path)")
        }
       
    }
    
    var httpMethod:     HTTPMethods? {
        switch self {
        case .fetchAllBugs:
            return .get
        case .reportBugs:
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

