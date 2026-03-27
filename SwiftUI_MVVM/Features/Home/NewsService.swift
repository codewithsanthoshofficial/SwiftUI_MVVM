//
//  NewsService.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation


protocol NewsServiceProtocol {
    func getNewsResponse() async throws -> NewsResponse
}


class NewsService : NewsServiceProtocol {
    
    func getNewsResponse() async throws -> NewsResponse {
        let response:NewsResponse = try await ApiService.shared.requestMethod(endpoint: APIEndPoint.news.path, httpmethod: .get)
        return response
    }
    
}
