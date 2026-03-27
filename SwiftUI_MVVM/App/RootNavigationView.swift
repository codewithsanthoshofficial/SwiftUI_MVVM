//
//  RootNavigationView.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import SwiftUI


struct RootNavigationView : View {
    
    @AppStorage("isLoggedIn") private var isLoggedIn:Bool = false
    
    var body: some View {
        Group {
            if isLoggedIn {
                TabBar(isLoggedIn: $isLoggedIn)
            }
            else {
                LoginView(isLoggedIn: $isLoggedIn)
            }
        }
    }
}


