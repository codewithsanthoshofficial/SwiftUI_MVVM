//
//  NewsViewModel.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation
import Combine


class NewsViewModel:ObservableObject {
    
    @Published var articles:[Articles] = []
    @Published var isError:Bool = false
    @Published var errorMessage = String()
    @Published var isLoading = false
    
    private var service:NewsServiceProtocol
    
    init(service:NewsServiceProtocol = NewsService()) {
        self.service = service
    }
    
    @MainActor
    func getArticles() async {
        isError = false
        isLoading = true
            defer { isLoading = false }
        
        do {
            let response:NewsResponse = try await service.getNewsResponse()
            self.articles = response.articles
        }
        catch {
            isError = true
            errorMessage = "Unable to fetch news. Please try again."
            print("Error:\(error)")
        }
    }
    
}
