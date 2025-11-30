//
//  StepsView.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//
import SwiftUI

struct StepsView: View {
    @StateObject private var viewModel = StepsViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            CustomNavBar(title: "التبليغ الذكي عن حادث", isDark: false)
            
            ScrollView {
                VStack(spacing: 30) {
                    ForEach(viewModel.steps) { step in
                        HStack(alignment: .top, spacing: 15) {
                            
                            // محتوى النص
                            VStack(alignment: .leading, spacing: 5) {
                                HStack {
                                    Text(step.title)
                                        .font(.headline)
                                        .fontWeight(.bold)
                                    Spacer()
                                    Image(systemName: step.iconName)
                                        .foregroundColor(.primaryGreen)
                                }
                                
                                Text(step.description)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            
                            // الدائرة المرقمة
                            ZStack {
                                Circle()
                                    .fill(step.id <= 1 ? Color.primaryGreen : Color.gray.opacity(0.3)) // تلوين الخطوة الحالية
                                    .frame(width: 40, height: 40)
                                
                                Text("\(step.id)")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.top, 30)
            }
            
            NavigationLink(destination: AccidentSceneView()) {
                Text("التالي")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.primaryGreen)
                    .cornerRadius(12)
            }
            .padding()
        }
        .navigationBarHidden(true)
        .environment(\.layoutDirection, .rightToLeft)
    }
}
