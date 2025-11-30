//
//  Models.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//
import Foundation

struct ReportStep: Identifiable {
    let id: Int
    let title: String
    let description: String
    let iconName: String
}

struct AccidentPhoto: Identifiable {
    let id = UUID()
    let title: String
    let imageName: String // اسم الأيقونة في SF Symbols
    let isTaken: Bool
}
