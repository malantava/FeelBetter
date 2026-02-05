//
//  FeelBetterApp.swift
//  FeelBetter
//
//  Created by Air on 8.12.24.
//

import SwiftUI

@main
struct FeelBetterApp: App {
    
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
