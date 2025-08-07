//
//  PasswordStrengthView.swift
//  ToDoList
//
//  Created by Mehmet Emin Çetin on 8.08.2025.
//

import SwiftUI

struct PasswordStrengthView: View {
    let password: String
    
    private var strength: (color: Color, text: String) {
        let length = password.count
        
        switch length {
        case 0:
            return (.clear, "")
        case 1..<4:
            return (.red, "Çok Zayıf")
        case 4..<8:
            return (.orange, "Zayıf")
        case 8..<12:
            return (.yellow, "Orta")
        default:
            return (.green, "Güçlü")
        }
    }
    
    var body: some View {
        HStack {
            Text("Şifre Gücü: ")
            Text(strength.text)
                .bold()
                .foregroundColor(strength.color)
            Spacer()
        }
        .padding(.horizontal)
        .font(.footnote)
        .animation(.easeInOut, value: password)
    }
}
