//
//  SegmentButton.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation
import SwiftUI

struct SegmentButton: View {
    @Binding var isLogin:Bool
    
    var body: some View {
        //Main Card
        VStack(spacing: 20) {
            //Custom Toggle (signup/ login)
            HStack(spacing: 0){
                Button("Login") {isLogin = true}
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                   // .background(isLogin ? Color.white : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                    .shadow(radius: isLogin ? 2:0)
              
//                Button("Sign Up") { isLogin = false}
//                    .frame(maxWidth: .infinity)
//                    .padding(.vertical, 12)
//                    .background(!isLogin ? Color.white : Color.clear)
//                    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
//                    .shadow(radius: !isLogin ? 2:0)
            
            }
            .padding(5) // This is the small gap INSIDE the gray bar
            .background(Color.gray.opacity(0.1)) // The gray bar itself
            .cornerRadius(20)
            .padding(.horizontal, 10)
        }
    }
}
