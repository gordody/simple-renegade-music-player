//
//  ContentView.swift
//  Renegade Music Player
//
//  Created by Gyuri Ordody on 2/16/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var selection: Int = 0

    var body: some View {

        TabView(selection: $selection) {
            PlayerView()
                .tag(0)
                .tabItem {
                    VStack {
                        Image(systemName: "music.note")
                        Text("Player")
                    }
                }
            SearchView()
                .tag(1)
                .tabItem {
                    VStack {
                        Image(systemName: "magnifyingglass")
                        Text("Search")
                    }
                }
        }
        .accentColor(.pink)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
