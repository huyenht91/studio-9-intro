# Studio9Intro

A Swift Package that delivers a 3.5-second studio intro animation for Studio9 iOS games. Drop it into any SpriteKit project and present it with a single line.

## Preview

The animation plays as follows:

| Time | Element | Action |
|------|---------|--------|
| 0.0s | Background | Ink color fills the screen |
| 0.3s | Circle | Fades and scales in |
| 0.9s | "9" | Fades and scales in |
| 1.3s | "Studio9" | Slides in from left |
| 1.75s | Full logo | Holds |
| 2.75s | Full scene | Fades out |
| 3.25s | — | `onComplete` fires |

Built on SpriteKit with no external dependencies. Fonts (Space Grotesk) are bundled inside the package — no extra setup required.

## Requirements

- iOS 15+
- Swift 5.9+
- Xcode 15+

## Installation

### Swift Package Manager

**In Xcode:** File → Add Package Dependencies → paste the URL:

```
https://github.com/huyenht91/studio-9-intro
```

**In `Package.swift`:**

```swift
dependencies: [
    .package(url: "https://github.com/huyenht91/studio-9-intro", from: "1.0.0")
]
```

Then add `"Studio9Intro"` to your target's dependencies.

## Usage

### Basic

```swift
import SpriteKit
import Studio9Intro

// In your view controller or scene presenter:
let intro = Studio9IntroScene {
    // Called after the animation completes (~3.25s)
    let game = MyGameScene(size: skView.bounds.size)
    skView.presentScene(game, transition: .fade(withDuration: 0.1))
}
skView.presentScene(intro)
```

Make sure the view's class is set to `SKView` in your storyboard, or swap it in code.

### Custom configuration

```swift
let intro = Studio9IntroScene(
    configuration: .init(
        duration: 4.0,              // scale all timings proportionally
        background: .black          // override background color
    ),
    onComplete: {
        skView.presentScene(myGameScene)
    }
)
skView.presentScene(intro)
```

### Full example (GameViewController)

```swift
import UIKit
import SpriteKit
import Studio9Intro

class GameViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let skView = view as? SKView else { return }

        let intro = Studio9IntroScene {
            let game = GameScene(size: skView.bounds.size)
            game.scaleMode = .resizeFill
            skView.presentScene(game, transition: .fade(withDuration: 0.2))
        }
        skView.presentScene(intro)
    }
}
```

## API Reference

### `Studio9IntroScene`

```swift
public class Studio9IntroScene: SKScene
```

**Initializer:**

```swift
public init(configuration: Configuration = .default, onComplete: @escaping () -> Void)
```

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `configuration` | `Configuration` | `.default` | Controls duration and background color |
| `onComplete` | `() -> Void` | — | Called once the animation finishes |

### `Studio9IntroScene.Configuration`

```swift
public struct Configuration
```

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `duration` | `TimeInterval` | `3.5` | Total animation length in seconds |
| `background` | `UIColor` | Ink (`#1a0508`) | Background color |

## Brand Assets

The package exposes its color and font constants if you want to match the Studio9 brand in your game UI:

```swift
import Studio9Intro

let background = BrandAssets.inkColor    // #1a0508 — deep ink
let text       = BrandAssets.paperColor  // #ffe8d6 — warm paper

let fontMedium   = BrandAssets.FontName.medium   // "SpaceGrotesk-Medium"
let fontSemiBold = BrandAssets.FontName.semiBold // "SpaceGrotesk-SemiBold"
```

Fonts are registered automatically when `Studio9IntroScene` is first presented. If you need them before that, call `BrandAssets.registerFonts()` once at app launch.

## License

MIT License. Space Grotesk font is licensed under the [SIL Open Font License 1.1](https://scripts.sil.org/OFL).
