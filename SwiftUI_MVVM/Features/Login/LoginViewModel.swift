//
//  LoginViewModel.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation
import Combine

enum AppError: LocalizedError {
    case invalidCredentials
    case networkError
    
    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Invalid email or password"
        case .networkError:
            return "Network error occurred"
        }
    }
}

class LoginViewModel: ObservableObject {
    
    @Published var email:String = ""
    @Published var password:String = ""
    @Published var showError:Bool = false
    @Published var showErrorMessage = ""    
    @Published var isLoginSuccess = false
    @Published var isLoading = false
    
    private let loginservice:LoginServiceProtocol
    
    init(service:LoginServiceProtocol = LoginService()) {
        self.loginservice = service
    }
    
    
    func validation() -> Bool {
        showError = false
        if !email.contains("@") {
            showError = true
            showErrorMessage = "Enter valid email"
            return false
        }
        
        if password.isEmpty {
            showError = true
            showErrorMessage = "Enter valid password"
            return false
        }
        return true
    }
}


extension LoginViewModel {
    @MainActor
    func loginApi() async {

        showError = false
        isLoginSuccess = false
        
        guard validation() else {return}
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            let response:LoginResponse = try await loginservice.login(loginRequest: LoginRequest(email: email, password: password))
            print(response.token)
            self.isLoginSuccess = true
            self.showError = false
        } catch {
            self.showError = true
            self.isLoginSuccess = false
            
            if let error = error as? AppError {
                showErrorMessage = error.localizedDescription
            } else {
                showErrorMessage = "Something went wrong"
            }
        }
        
        
    }

}
