//
//  NewsView.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import SwiftUI

struct NewsView: View {
    
    @StateObject private var newsVM =  NewsViewModel()
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                if newsVM.isLoading {
                    ProgressView()
                } else if newsVM.articles.isEmpty {
                    Text("No articles available")
                }
                else {
                    List(newsVM.articles) { news in
                        VStack(alignment: .leading) {
                            Text(news.title ?? "No Title")
                                .font(.headline)
                            
                            Text(news.description ?? "")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                }
                
            }
            .onAppear {
                if newsVM.articles.isEmpty {
                    Task {
                        await newsVM.getArticles()
                    }
                }
            }
            .alert("Error", isPresented: $newsVM.isError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(newsVM.errorMessage)
            }
            
        }
    }
}

#Preview {
    NewsView()
}
