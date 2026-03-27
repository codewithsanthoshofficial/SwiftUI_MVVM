//
//  APIEndPoint.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation


enum APIEndPoint {
    
    static let baseURL = "https://newsapi.org/v2/everything?q=tesla&from=2026-02-25&sortBy=publishedAt&apiKey="
    
    case news
    
    
    var path:String {
        switch self {
        case .news: return "\(APIEndPoint.baseURL)452aad4896e34de98e566f53f812a39a"
        }
    }
    
    
}
