//
//  AccidentSceneView.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//

import SwiftUI

struct AccidentSceneView: View {
    @StateObject private var viewModel = AccidentSceneViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            CustomNavBar(title: "تصوير مشهد الحادث", isDark: true)
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // قسم الصور
                    VStack(alignment: .leading) {
                        Text("صور الحادث")
                            .font(.headline)
                        Text("قم برفع الصور المطلوبة...")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        HStack(spacing: 15) {
                            ForEach(viewModel.requiredPhotos) { photo in
                                VStack {
                                    ZStack(alignment: .topTrailing) {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.gray.opacity(0.1))
                                            .frame(width: 100, height: 100)
                                            .overlay(
                                                Image(systemName: photo.imageName)
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 40)
                                                    .foregroundColor(photo.isTaken ? .primaryGreen : .gray)
                                            )
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(style: StrokeStyle(lineWidth: 1, dash: [5]))
                                                    .foregroundColor(.gray)
                                            )
                                        
                                        if photo.isTaken {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundColor(.primaryGreen)
                                                .background(Color.white.clipShape(Circle()))
                                                .offset(x: 5, y: -5)
                                        }
                                    }
                                    Text(photo.title)
                                        .font(.caption)
                                        .bold()
                                }
                            }
                        }
                        .padding(.top, 10)
                    }
                    .padding()
                    
                    Divider()
                    
                    // قسم المعلومات
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("معلومات الحادث")
                                .font(.headline)
                            Image(systemName: "square.and.pencil")
                                .foregroundColor(.primaryGreen)
                        }
                        
                        HStack(alignment: .top) {
                            Image(systemName: "mappin.and.ellipse")
                                .foregroundColor(.primaryGreen)
                            VStack(alignment: .leading) {
                                Text("الموقع :")
                                    .bold()
                                Text(viewModel.locationText)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundColor(.primaryGreen)
                            Text("الوقت :")
                                .bold()
                            Text(viewModel.timeText)
                                .font(.caption)
                        }
                        .padding(.top, 5)
                    }
                    .padding()
                }
            }
            
            Spacer()
            
            NavigationLink(destination: CameraCustomView()) {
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
