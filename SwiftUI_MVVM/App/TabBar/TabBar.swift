//
//  TabBar.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import SwiftUI

enum TabSelection:Hashable {
    case Home
    case Profile
}


struct TabBar: View {
    
    @State private var curretnTab:TabSelection = .Home
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView (selection: $curretnTab) {
                
                Tab("Home",systemImage: "house", value: .Home) {
                    NewsView()
                }
                
                Tab("Profile",systemImage: "person", value: .Profile) {
                    ProfileView(isLoggedin: $isLoggedIn)
                }
            }
        }
    }
}

#Preview {
    TabBar(isLoggedIn: .constant(false))
}
