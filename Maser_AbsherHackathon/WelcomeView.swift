//
//  WelcomeView.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//

import SwiftUI

struct WelcomeView: View {
    @StateObject private var viewModel = WelcomeViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                CustomNavBar(title: "التبليغ الذكي عن حادث", isDark: false)
                
                Spacer()
                
                VStack(spacing: 20) {
                    Image(systemName: "camera.viewfinder") // أيقونة مشابهة للتصميم
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.primaryGreen)
//                        .overlay(
//                            Image(systemName: "car.fill")
//                                .resizable()
//                                .frame(width: 40, height: 30)
//                                .offset(x: 20, y: 20)
//                                .foregroundColor(.primaryGreen)
//                        )
//                    
                    Text("توثيق الحوادث المرورية بطريقة\nذكية وسريعة")
                        .font(.title2)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding(.top, 20)
                    
                    Text("وثّق حادثك المروري البسيط خلال دقائق بدون انتظار.\nالخدمة تحلل الصور وتستخرج بيانات المركبات تلقائياً.")
                        .font(.body)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                }
                
                Spacer()
                
                NavigationLink(destination: StepsView()) {
                    Text("ابدأ توثيق الحادث")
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
            .navigationBarHidden(true)
            .background(Color.white)
        }
        .environment(\.layoutDirection, .rightToLeft) // فرض الاتجاه العربي
    }
}

// هذا هو الكود المسؤول عن إظهار الواجهة الجانبية (Preview)
#Preview {
    WelcomeView()
}
