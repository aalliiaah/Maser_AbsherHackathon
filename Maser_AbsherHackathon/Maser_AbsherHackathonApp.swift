//
//  Maser_AbsherHackathonApp.swift
//  Maser_AbsherHackathon
//
//  Created by Aliah Alhameed on 09/06/1447 AH.
//

import SwiftUI

@main
struct Maser_AbsherHackathonApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
