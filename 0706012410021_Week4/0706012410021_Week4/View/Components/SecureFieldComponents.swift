//
//  SecureFieldComponents.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct SecureFieldComponents: View {
    
    var placeholder: String
    @Binding var text: String
    
    var body: some View {
        SecureField(placeholder, text: $text)
            .padding()
            .background(.gray.opacity(0.1))
            .cornerRadius(10)
            .padding([.leading, .trailing], 30)
            .padding([.top, .bottom], 5)
    }
}

#Preview {
    SecureFieldComponents(placeholder: "Password", text: .constant(""))
        .padding()
}
