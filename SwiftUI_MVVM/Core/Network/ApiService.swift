//
//  ApiService.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation


enum HttpMethod:String {
    case get = "GET"
    case POST
}

enum NetworkError : Error {
    case invliadURL
    case unknown
    case serverError(Int)
    case decodingError(Error)
}


class ApiService {
    
    static let shared = ApiService()
    private let urlsession:URLSession
    
    init(urlsession: URLSession = .shared) {
        self.urlsession = urlsession
    }
    
    func requestMethod<T:Codable>(endpoint:String, httpmethod:HttpMethod, params:[String:Any]? = nil, headers:[String:String]? = nil) async throws -> T {
        
        guard var urlcomponent = URLComponents(string: endpoint) else {throw NetworkError.invliadURL}
        if httpmethod == .get, let params {
            urlcomponent.queryItems = params.map {
                URLQueryItem(name: $0.key, value: "\($0.value)")
            }
        }
        guard let url = urlcomponent.url else {throw NetworkError.invliadURL}
        var urlrequest = URLRequest(url: url)
        
        if httpmethod != .get, let params {
            urlrequest.httpBody = try JSONSerialization.data(withJSONObject: params)
            urlrequest.setValue("application/type", forHTTPHeaderField: "Content-Type")
        }
        
        urlrequest.httpMethod = httpmethod.rawValue
        headers?.forEach {
            urlrequest.addValue($0.value, forHTTPHeaderField: $0.key)
        }
        
        let (data, response) = try await urlsession.data(for: urlrequest)
        guard let httpresponse = response as? HTTPURLResponse else {throw NetworkError.unknown}
        guard (200...299).contains(httpresponse.statusCode) else {throw NetworkError.serverError(httpresponse.statusCode)}
        
        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(T.self, from: data)
        }
        catch {
            throw NetworkError.decodingError(error)
        }
        
        
    }

}
