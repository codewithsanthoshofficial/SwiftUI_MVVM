//
//  InputField.swift
//  SwiftUI_MVVM
//
//  Created by Koneti Santhosh Kumar on 25/03/26.
//

import Foundation
import SwiftUI


struct InputField : View {
    var icon:String
    var placeHolder:String
    @Binding var text:String
    var isSecure:Bool = false
    var isError:Bool
    var textIndentifier:String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(isError ? .red : .gray)
                .frame(width: 30)
            if isSecure {
                SecureField(placeHolder,text: $text)
                    .accessibilityIdentifier(textIndentifier)
            } else {
                TextField(placeHolder, text:$text)
                    .accessibilityIdentifier(textIndentifier)
            }
            
            if isSecure {
                Image(systemName: "eye")
                    .foregroundStyle(.gray)
            }
        }
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(isError ? Color.red.opacity(0.5): Color.clear, lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.03), radius: 5, x:0, y:2)
        .padding(.horizontal, 20)
    }
}
