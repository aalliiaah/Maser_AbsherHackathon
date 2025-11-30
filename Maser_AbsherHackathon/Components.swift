//
//  Components.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//
import SwiftUI

// زر التطبيق الرئيسي (الأخضر)
struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.primaryGreen)
                .cornerRadius(12)
        }
        .padding(.horizontal)
        .padding(.bottom, 20)
    }
}

// الهيدر العلوي (يدعم اللون الفاتح والغامق)
struct CustomNavBar: View {
    let title: String
    let isDark: Bool
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        HStack {
            Button(action: { dismiss() }) {
                HStack(spacing: 5) {
                    Image(systemName: "chevron.right")
                    Text("الرجوع")
                }
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(isDark ? .white : .primaryGreen)
            }
            
            Spacer()
            
            Text(title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(isDark ? .white : .black)
            
            Spacer()
            
            // عنصر وهمي للحفاظ على توسيط العنوان
            Color.clear.frame(width: 60, height: 20)
        }
        .padding()
        .background(isDark ? Color.primaryGreen : Color.lightBackground)
    }
}
