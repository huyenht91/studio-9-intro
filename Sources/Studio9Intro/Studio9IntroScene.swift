import SpriteKit

public class Studio9IntroScene: SKScene {

    // MARK: - Configuration

    public struct Configuration {
        public var duration: TimeInterval
        public var background: UIColor

        public static let `default` = Configuration()

        public init(duration: TimeInterval = 3.5, background: UIColor = BrandAssets.inkColor) {
            self.duration = duration
            self.background = background
        }
    }

    // MARK: - Init

    private let configuration: Configuration
    private let onComplete: () -> Void

    public init(configuration: Configuration = .default, onComplete: @escaping () -> Void) {
        self.configuration = configuration
        self.onComplete = onComplete
        super.init(size: CGSize(width: 390, height: 844))  // resized to view bounds by .resizeFill
        scaleMode = .resizeFill
    }

    required public init?(coder: NSCoder) { fatalError("init(coder:) not supported") }

    // MARK: - Scene lifecycle

    public override func sceneDidLoad() {
        super.sceneDidLoad()
        BrandAssets.registerFonts()
        backgroundColor = configuration.background
        setupNodes()
    }

    public override func didMove(to view: SKView) {
        super.didMove(to: view)
        startAnimation()
    }

    // MARK: - Node setup

    private func setupNodes() {
        let r  = min(size.width, size.height) * 0.28
        let cx = size.width  / 2
        let cy = size.height / 2 + r * 0.3

        // Filled circle with outline
        let circle = SKShapeNode(circleOfRadius: r)
        circle.name        = "circle"
        circle.fillColor   = BrandAssets.inkColor
        circle.strokeColor = BrandAssets.paperColor
        circle.lineWidth   = 2
        circle.position    = CGPoint(x: cx, y: cy)
        circle.alpha       = 0
        circle.setScale(0.85)
        addChild(circle)

        // Italic "9" inside the circle
        let nine = SKLabelNode()
        nine.name = "nine"
        nine.attributedText = NSAttributedString(
            string: "9",
            attributes: [
                .font: UIFont(name: BrandAssets.FontName.medium, size: r * 1.5)
                    ?? UIFont.systemFont(ofSize: r * 1.5, weight: .medium),
                .foregroundColor: BrandAssets.paperColor,
                .obliqueness: 0.2
            ]
        )
        nine.verticalAlignmentMode   = .center
        nine.horizontalAlignmentMode = .center
        nine.position = CGPoint(x: cx, y: cy - r * 0.06)
        nine.alpha    = 0
        nine.setScale(0.6)
        addChild(nine)

        // "Studio9" wordmark below the circle — starts 18pt left of final position
        let studio = SKLabelNode()
        studio.name = "studio"
        studio.attributedText = NSAttributedString(
            string: "Studio9",
            attributes: [
                .font: UIFont(name: BrandAssets.FontName.semiBold, size: r * 0.38)
                    ?? UIFont.boldSystemFont(ofSize: r * 0.38),
                .foregroundColor: BrandAssets.paperColor,
                .kern: -1.0
            ]
        )
        studio.verticalAlignmentMode   = .center
        studio.horizontalAlignmentMode = .center
        studio.position = CGPoint(x: cx - 18, y: cy - r - 22)
        studio.alpha    = 0
        addChild(studio)
    }

    // MARK: - Animation

    private func startAnimation() {
        let scale = configuration.duration / 3.5
        guard
            let circle = childNode(withName: "circle") as? SKShapeNode,
            let nine   = childNode(withName: "nine")   as? SKLabelNode,
            let studio = childNode(withName: "studio") as? SKLabelNode
        else { return }

        let nodes    = AnimationSequence.Nodes(circle: circle, nine: nine, studio: studio)
        let sequence = AnimationSequence.build(nodes: nodes, scale: scale)

        run(.sequence([
            sequence,
            .run(onComplete)
        ]))
    }
}
