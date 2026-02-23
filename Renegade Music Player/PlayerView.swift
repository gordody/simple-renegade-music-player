//
//  PlayerView.swift
//  Renegade Music Player
//
//  Created by Gyuri Ordody on 2/16/26.
//

import SwiftUI

public struct PlayerView: View {
    public var body: some View {
        GeometryReader { geo in
            // Calculate space for controls (texts + button) and use the rest for the square image
            let horizontalPadding: CGFloat = 8
            let verticalSpacing: CGFloat = 12
            let controlTextHeight: CGFloat = 28 + 22 // approximate title + subtitle heights
            let buttonHeight: CGFloat = 56 // approximate button height including padding
            let reservedControlsHeight = controlTextHeight + buttonHeight + (verticalSpacing * 3)

            let maxSquareByWidth = geo.size.width - (horizontalPadding * 2)
            let maxSquareByHeight = max(0, geo.size.height - reservedControlsHeight)
            let imageSide = min(maxSquareByWidth, maxSquareByHeight)

            VStack(spacing: verticalSpacing) {
                // Resizable square image that shrinks/grows with available space, but never exceeds width
                Image(systemName: "a.square")
                    .resizable()
                    .scaledToFill()
                    .frame(width: imageSide, height: imageSide)
                    .clipped()
                    .cornerRadius(20)
                    .shadow(radius: 10)
                    .frame(maxWidth: .infinity) // center horizontally

                VStack(spacing: 8) {
                    Text("Song Title")
                        .font(.system(.title))
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                    Text("Artist Name")
                        .font(.system(.headline))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
                .frame(maxWidth: .infinity)
                
                HStack(spacing: 8) {
                    
                    Button(action: {
                        print("Rewind")
                    }) {
                        ZStack {
                            Circle()
                                .frame(width: buttonHeight, height: buttonHeight)
                                .accentColor(.pink)
                                .shadow(radius: 10)
                            Image(systemName: "backward.fill")
                                .foregroundColor(.white)
                                .font(.system(.title))
                        }
                    }
                    //.frame(maxWidth: .infinity)
                    
                    Button(action: {
                        print("Rewind")
                    }) {
                        ZStack {
                            Circle()
                                .frame(width: buttonHeight, height: buttonHeight)
                                .accentColor(.pink)
                                .shadow(radius: 10)
                            Image(systemName: "pause.fill")
                                .foregroundColor(.white)
                                .font(.system(.title))
                        }
                    }
                    //.frame(maxWidth: .infinity)
                    
                    Button(action: {
                        print("Skip")
                    }) {
                        ZStack {
                            Circle()
                                .frame(width: buttonHeight, height: buttonHeight)
                                .accentColor(.pink)
                                .shadow(radius: 10)
                            Image(systemName: "forward.fill")
                                .foregroundColor(.white)
                                .font(.system(.title))
                        }
                    }
                    //.frame(maxWidth: .infinity)
                }

            }
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, 8)
            .frame(width: geo.size.width, height: geo.size.height, alignment: .top)
        }
    }
}

#Preview {
    PlayerView()
}
