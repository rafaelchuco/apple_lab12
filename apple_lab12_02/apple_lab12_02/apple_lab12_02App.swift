//
//  apple_lab12_02App.swift
//  apple_lab12_02
//
//  Created by Rafael Diego Chuco Yantas on 1/06/26.
//

import SwiftUI
import CoreData

@main
struct apple_lab12_02App: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
