//
//  LoginView.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject private var loginVM = LoginViewModel()
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        NavigationStack {
            ZStack {
                //Background Gradient
                LinearGradient(colors: [.yellow.opacity(0.4), .gray.opacity(0.1)], startPoint: .top, endPoint: .center)
                    .ignoresSafeArea()
                VStack {
                    VStack(spacing: 8) {
                        Text("Hello, \nWelcome back ")
                            .multilineTextAlignment(.center)
                            .font(.system(size: 32, weight: .bold))
                        Text("Please enter your email and password details to access your account.")
                            .multilineTextAlignment(.center)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                            .padding(.horizontal, 50)
                            .padding(.bottom, 50)
                    }
                    
                    
                    InputField(icon: "envelope", placeHolder: "Email Address", text: $loginVM.email, isError: loginVM.showError, textIndentifier: "emailTextField")
                    
                    VStack(alignment: .trailing) {
                        InputField(icon: "lock", placeHolder: "Password", text: $loginVM.password, isError: loginVM.showError, textIndentifier: "passwordTextField")
                        
                        Button("Forgot Password") {
                            print("Forgot Password Action")
                        }
                        .font(.caption)
                        .foregroundStyle(.gray)
                        .padding(.top, 10)
                        .padding(.horizontal, 50)
                        
                    }
                    if loginVM.showError {
                        Text(loginVM.showErrorMessage)
                            .font(.caption)
                            .foregroundStyle(.red)
                            .multilineTextAlignment(.center)
                            .accessibilityIdentifier("errorMessage")
                    }
                    
                    Button {
                        
                            guard !loginVM.isLoading else { return }
                        Task {
                            await loginVM.loginApi()
                            if loginVM.isLoginSuccess {
                                isLoggedIn = true
                            }
                        }
                    } label : {
                        Text("Login")
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            .padding(20)
                    }
                    .disabled(loginVM.isLoading)
                    
                    if loginVM.isLoading {
                        ProgressView()
                    }
                }
            }
        }
    }
}

#Preview {
    LoginView(isLoggedIn: .constant(false))
}
