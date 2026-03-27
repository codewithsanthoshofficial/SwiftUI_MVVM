//
//  LoginModel.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation


struct LoginRequest:Codable {
    let email:String
    let password:String
}


struct LoginResponse:Codable {
    let token:String
}

