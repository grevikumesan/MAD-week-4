//
//  ButtonComponents.swift
//  0706012410021_Week4
//
//  Created by student on 05/03/26.
//

import SwiftUI

struct ButtonComponents: View {
    
    var title: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.black)
                .foregroundStyle(.white)
                .cornerRadius(12)
                .padding([.leading, .trailing], 30)
                .padding(.top, 30)
        }
    }
}

#Preview {
    ButtonComponents(title: "Sign In") {
        
    }.padding()
}
