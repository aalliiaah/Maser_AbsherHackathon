//
//  CameraCustomView.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//

import SwiftUI

struct CameraCustomView: View {
    @Environment(\.dismiss) var dismiss
    @State private var zoomLevel: CGFloat = 1.0
    @State private var selectedMode = "PHOTO"
    
    let modes = ["CINEMATIC", "VIDEO", "PHOTO", "PORTRAIT", "PANO"]
    
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            // 1. Viewfinder (المشهد)
            VStack(spacing: 0) {
                // الشريط العلوي (أدوات الكاميرا)
                HStack {
                    Image(systemName: "bolt.slash.fill") // فلاش
                    Spacer()
                    Image(systemName: "chevron.up") // القائمة العلوية
                        .padding(5)
                        .background(Color.gray.opacity(0.5))
                        .clipShape(Circle())
                    Spacer()
                    Text("RAW")
                        .font(.caption)
                        .padding(5)
                        .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white, lineWidth: 1))
                    Spacer()
                    Image(systemName: "livephoto.slash")
                }
                .foregroundColor(.white)
                .padding()
                .padding(.top, 40)
                
                // مساحة الكاميرا (رمادي للمحاكاة)
                ZStack {
                    Color.gray
                    Text("Live Camera Preview")
                        .foregroundColor(.white.opacity(0.5))
                }
                .frame(maxHeight: .infinity)
                .cornerRadius(12)
                .overlay(
                    // مؤشرات التكبير (Zoom)
                    HStack(spacing: 15) {
                        ZoomButton(text: ".5", isSelected: false)
                        ZoomButton(text: "1x", isSelected: true)
                        ZoomButton(text: "3", isSelected: false)
                    }
                    .padding(.bottom, 10)
                    , alignment: .bottom
                )
                
                // الشريط السفلي (التحكم)
                VStack {
                    // شريط الوضعيات
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(modes, id: \.self) { mode in
                                Text(mode)
                                    .font(.system(size: 13, weight: mode == selectedMode ? .bold : .regular))
                                    .foregroundColor(mode == selectedMode ? .yellow : .white)
                            }
                        }
                        .padding(.horizontal, 50)
                    }
                    .frame(height: 40)
                    
                    // أزرار الالتقاط
                    HStack {
                        // معرض الصور
                        Button(action: {}) {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.gray.opacity(0.5))
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Image(systemName: "photo")
                                        .foregroundColor(.white)
                                )
                        }
                        
                        Spacer()
                        
                        // زر التصوير
                        ZStack {
                            Circle()
                                .stroke(Color.white, lineWidth: 4)
                                .frame(width: 75, height: 75)
                            Circle()
                                .fill(Color.white)
                                .frame(width: 65, height: 65)
                        }
                        
                        Spacer()
                        
                        // زر قلب الكاميرا
                        Button(action: {}) {
                            ZStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.5))
                                    .frame(width: 50, height: 50)
                                Image(systemName: "arrow.triangle.2.circlepath")
                                    .font(.title2)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 30)
                    .padding(.top, 10)
                }
                .background(Color.black)
            }
            
            // زر العودة (خاص بالتطبيق)
            VStack {
                HStack {
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.title)
                            .foregroundColor(.white)
                            .padding()
                    }
                }
                Spacer()
            }
        }
        .navigationBarHidden(true)
    }
}

// زر الزوم الصغير
struct ZoomButton: View {
    let text: String
    let isSelected: Bool
    
    var body: some View {
        Text(text)
            .font(.caption)
            .fontWeight(.bold)
            .foregroundColor(isSelected ? .yellow : .white)
            .frame(width: 35, height: 35)
            .background(Color.black.opacity(0.5))
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke(Color.black, lineWidth: 1)
            )
    }
}
