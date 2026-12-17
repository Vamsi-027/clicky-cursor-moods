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
            ClickyCursorMoodView(mood: moodPickedByClicking, audioPowerLevel: 0.2)
                .scaleEffect(3)
                .frame(width: 180, height: 180)
            Text(moodPickedByClicking.rawValue)
                .font(.headline)
            LazyVGrid(columns: Array(repeating: GridItem(.fixed(90)), count: 5), spacing: 12) {
                ForEach(ClickyCursorMood.allCases, id: \.self) { mood in
                    Button {
                        moodPickedByClicking = mood
                    } label: {
                        VStack(spacing: 4) {
                            ClickyCursorMoodView(mood: mood, audioPowerLevel: 0.2)
                            Text(mood.rawValue).font(.caption)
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
