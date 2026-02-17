//
//  Renegade_Music_PlayerApp.swift
//  Renegade Music Player
//
//  Created by Gyuri Ordody on 2/16/26.
//

import SwiftUI
import SwiftData

@main
struct Renegade_Music_PlayerApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
