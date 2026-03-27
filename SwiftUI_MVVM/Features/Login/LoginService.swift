//
//  LoginService.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation


protocol LoginServiceProtocol {
    func login(loginRequest:LoginRequest) async throws  -> LoginResponse
}


class LoginService: LoginServiceProtocol {
    
    func login(loginRequest: LoginRequest) async throws -> LoginResponse {
        let params:[String:Any] = [
            "email":loginRequest.email,
            "password":loginRequest.password
        ]
        
        //test purpose - remove this line
        return LoginResponse(token: "12345")
        
        
        let response:LoginResponse = try await ApiService.shared.requestMethod(endpoint: "", httpmethod: .POST, params: params)
        return response
    }
    
}


