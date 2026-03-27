//
//  ProfileView.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import SwiftUI

struct ProfileView: View {
    
    @Binding var isLoggedin:Bool
    @State private var showingLogoutAlert:Bool = false
    
    var body: some View {
        NavigationStack {
            List {
                Section("Account") {
                    Button(role: .destructive) {
                        showingLogoutAlert = true
                    } label: {
                        HStack {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                            Text("Log Out")
                        }
                    }
                }
            }
            .navigationBarTitle("Settings")
            .alert("Logout", isPresented: $showingLogoutAlert) {
                Button("Logout", role: .destructive) {isLoggedin = false}
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure want to logout")
            }

        }
    }
}

//#Preview {
//    ProfileView(isLoggedin: .constant(false))
//}
