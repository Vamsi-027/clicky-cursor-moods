# Clicky cursor moods

A blue triangle cursor with eyes that shows how it feels. It has nine moods: calm, listening, thinking, pointing, working, happy, unsure, startled and sorry. Moods blend into each other in a quarter second, and reactions snap in.

![Clicky's cursor moods playing one after another](media/moods-chained.gif)

## The moods

![All eight moods side by side](media/all-moods.gif)

| Listening | Thinking | Unsure | Sorry | Working |
|:---:|:---:|:---:|:---:|:---:|
| ![Listening](media/listening.gif) | ![Thinking](media/thinking.gif) | ![Unsure](media/unsure.gif) | ![Sorry](media/sorry.gif) | ![Working](media/working.gif) |
| Turns its ear to you | Raised brows, looks up | Shrugs | Shakes its head, droops | Types on a tiny keyboard |

Full-quality videos: [moods one after another](media/moods-chained.mp4), [all moods](media/all-moods.mp4). A still is in [media/all-moods.png](media/all-moods.png).

These clips are design previews made in the browser. The Swift code draws the same poses.

## Install

It's a Swift package (macOS 14+, SwiftUI only, no other dependencies).

**In Xcode:** File → Add Package Dependencies…, paste `https://github.com/Vamsi-027/clicky-cursor-moods`, set the rule to **Branch: main**, and add `ClickyCursorMoods` to your app.

**In a `Package.swift`:**

```swift
dependencies: [
    .package(url: "https://github.com/Vamsi-027/clicky-cursor-moods", branch: "main")
],
targets: [
    .target(name: "YourApp", dependencies: [
        .product(name: "ClickyCursorMoods", package: "clicky-cursor-moods")
    ])
]
```

**Or try it from the terminal:**

```bash
git clone https://github.com/Vamsi-027/clicky-cursor-moods
cd clicky-cursor-moods
swift test
```

## Use

```swift
import SwiftUI
import ClickyCursorMoods

struct ContentView: View {
    var body: some View {
        ClickyCursorMoodView(mood: .thinking)
    }
}
```

`ClickyCursorMoodView(mood:audioPowerLevel:isAnimating:drawingScale:)`:
- `mood` is any `ClickyCursorMood`: `.calm`, `.listening`, `.thinking`, `.pointing`, `.working`, `.happy`, `.unsure`, `.startled` or `.sorry`. Change it and the cursor blends into the new mood (0.25 s, 0.12 s into a reaction).
- `audioPowerLevel` is the microphone level, which drives the sound waves while listening.
- `isAnimating: false` pauses redrawing while the cursor is hidden.
- `drawingScale` is 1 for cursor size (about 20 pt). Use 4 for a sharp 80 pt mascot; `scaleEffect` would blur it.

To pick a mood from your app's state, use `ClickyCursorMoodRules.moodToShow(isListening:isWaitingForAnswer:isWorkingInApps:reactionMood:)`. Happy, unsure, startled and sorry are reactions: they play once, and `reactionLengthInSeconds` says how long. When it is up, switch back to the mood for what your app is doing.

## What's inside

- `Sources/ClickyCursorMoods/ClickyCursorMoods.swift` holds the moods, poses, blending and body outline. It is plain math and has no UI.
- `Sources/ClickyCursorMoods/ClickyCursorMoodView.swift` is the SwiftUI view that draws a mood in a `Canvas`.
- `Sources/ClickyCursorMoods/ClickyCursorMoodPreview.swift` is an Xcode preview of every mood: open `Package.swift` in Xcode, open this file, and click a mood in the canvas.
- `Tests/` has 24 tests, written with Swift Testing.

MIT licensed. From [Clicky](https://clickyformac.vercel.app), a Mac companion that points, draws and talks you through your screen.
