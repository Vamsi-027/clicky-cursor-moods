# Clicky cursor moods

A blue triangle cursor with eyes that shows how it feels. It has nine moods: calm, listening, thinking, pointing, working, happy, unsure, startled and sorry. Moods blend into each other over half a second.

![Clicky's cursor moods playing one after another](media/moods-chained.gif)

## The moods

![All eight moods side by side](media/all-moods.gif)

| Listening | Thinking | Unsure | Sorry | Working |
|:---:|:---:|:---:|:---:|:---:|
| ![Listening](media/listening.gif) | ![Thinking](media/thinking.gif) | ![Unsure](media/unsure.gif) | ![Sorry](media/sorry.gif) | ![Working](media/working.gif) |
| Turns its ear to you | Raised brows, looks up | Shrugs | Shakes its head, droops | Types on a tiny keyboard |

Full-quality videos: [moods one after another](media/moods-chained.mp4), [all moods](media/all-moods.mp4). A still is in [media/all-moods.png](media/all-moods.png).

These clips are design previews made in the browser. The Swift code draws the same poses.

## Code

The code uses only SwiftUI and Foundation (macOS 14+).

- `ClickyCursorMoods.swift` holds the moods, poses, blending and body outline. It is plain math and has no UI.
- `ClickyCursorMoodView.swift` is the SwiftUI view that draws a mood.
- `ClickyCursorMoodTests.swift` has the tests, written with Swift Testing. Change the module name in its `@testable import` line to your app's.

## Use

```swift
ClickyCursorMoodView(
    mood: .thinking,          // any ClickyCursorMood
    audioPowerLevel: 0,       // mic level 0...1 while listening
    isAnimating: true         // false pauses redraws when hidden
)
```

To pick a mood from your app's state, use `ClickyCursorMoodRules.moodToShow(...)`. Happy, unsure, startled and sorry are reactions: they play once, and `reactionLengthInSeconds` says how long. When it is up, switch back to the mood for what your app is doing.

MIT licensed, from Clicky (github.com/Vamsi-027/clicky).
