//
//  SearchView.swift
//  Renegade Music Player
//
//  Created by Gyuri Ordody on 2/23/26.
//

import SwiftUI

public struct SearchView: View {
    @State private var searchText: String = ""
    let songs: [String] = ["Blinding Lights", "That Way", "This Is Me"]

    var filteredSongs: [String] {
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return songs }
        return songs.filter { $0.localizedCaseInsensitiveContains(trimmed) }
    }

    public var body: some View {
        
        NavigationStack {
            List {
                ForEach(songs, id:\.self) { songTitle in
                    HStack {
                        Image(systemName: "rectangle.stack.fill")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .cornerRadius(5)
                            .shadow(radius: 2)

                        VStack(alignment: .leading) {
                            Text(songTitle)
                                .font(.headline)
                            Text("Artist Name")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Button(action: {
                            print("Playing \(songTitle)")
                        }) {
                            Image(systemName: "play.fill")
                                .foregroundColor(.pink)
                        }
                    }
                }
            }
            .accentColor(.pink)
            .navigationTitle("Search Songs")
            .searchable(text: $searchText, placement: .automatic, prompt: "Songs")
            .onSubmit {
                print("Searching...")
            }
        }
    }
}

#Preview {
    SearchView()
}
