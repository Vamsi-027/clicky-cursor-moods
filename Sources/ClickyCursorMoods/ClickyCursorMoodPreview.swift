//
//  ClickyCursorMoodPreview.swift
//  ClickyCursorMoods
//
//  Open Package.swift in Xcode, open this file, and the canvas shows every
//  mood. Click a mood to switch to it and watch the cursor blend over.
//

#if DEBUG && canImport(SwiftUI)
import SwiftUI

private struct ClickyCursorMoodGallery: View {
    @State private var moodPickedByClicking: ClickyCursorMood = .calm

    var body: some View {
        VStack(spacing: 20) {
            ClickyCursorMoodView(mood: moodPickedByClicking, audioPowerLevel: 0.2, drawingScale: 4)
            Text(moodPickedByClicking.rawValue)
                .font(.headline)
                .foregroundStyle(Color(red: 14 / 255, green: 28 / 255, blue: 54 / 255))
            LazyVGrid(columns: Array(repeating: GridItem(.fixed(90)), count: 5), spacing: 12) {
                ForEach(ClickyCursorMood.allCases, id: \.self) { mood in
                    Button {
                        moodPickedByClicking = mood
                    } label: {
                        VStack(spacing: 4) {
                            ClickyCursorMoodView(mood: mood, audioPowerLevel: 0.2, drawingScale: 1.5)
                            Text(mood.rawValue)
                                .font(.caption)
                                .foregroundStyle(Color(red: 51 / 255, green: 67 / 255, blue: 93 / 255))
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(24)
        .background(Color(white: 0.96))
    }
}

#Preview("Clicky cursor moods") {
    ClickyCursorMoodGallery()
}
#endif
