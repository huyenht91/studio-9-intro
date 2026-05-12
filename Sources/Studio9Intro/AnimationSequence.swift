import SpriteKit

// All duration math is relative to a 3.5s baseline.
// Multiply each constant by `scale` = (configuredDuration / 3.5).
enum AnimationSequence {

    struct Nodes {
        let circle: SKShapeNode
        let nine:   SKLabelNode
        let studio: SKLabelNode
    }

    // Time from animation start until onComplete should fire.
    static func totalDuration(scale: Double = 1.0) -> TimeInterval {
        // 0.3 (wait) + 0.6 (circle) + 0.4 (nine) + 0.45 (studio) + 1.0 (hold) + 0.5 (fade out)
        return 3.25 * scale
    }

    // Returns an SKAction run on the scene node.
    // Nodes must already be at alpha=0 and initial positions before this is called.
    static func build(nodes: Nodes, scale: Double = 1.0) -> SKAction {
        let s = scale

        let revealCircle = SKAction.group([
            .fadeIn(withDuration: 0.6 * s),
            .scale(to: 1.0, duration: 0.6 * s)
        ])

        let revealNine = SKAction.group([
            .fadeIn(withDuration: 0.4 * s),
            .scale(to: 1.0, duration: 0.4 * s)
        ])

        let revealStudio = SKAction.group([
            .fadeIn(withDuration: 0.45 * s),
            .moveBy(x: 18, y: 0, duration: 0.45 * s)
        ])

        let fadeOutAll: SKAction = .run {
            let fade: SKAction = .fadeOut(withDuration: 0.5 * s)
            nodes.circle.run(fade)
            nodes.nine.run(fade)
            nodes.studio.run(fade)
        }

        return SKAction.sequence([
            .wait(forDuration: 0.3 * s),
            .run { nodes.circle.run(revealCircle) },
            .wait(forDuration: 0.6 * s),
            .run { nodes.nine.run(revealNine) },
            .wait(forDuration: 0.4 * s),
            .run { nodes.studio.run(revealStudio) },
            .wait(forDuration: 0.45 * s),
            .wait(forDuration: 1.0 * s),
            fadeOutAll,
            .wait(forDuration: 0.5 * s)
        ])
    }
}
