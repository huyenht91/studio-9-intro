import UIKit
import CoreText

public enum BrandAssets {

    public static let inkColor   = UIColor(red: 26/255, green: 5/255,   blue: 8/255,   alpha: 1)
    public static let paperColor = UIColor(red: 1,      green: 232/255, blue: 214/255, alpha: 1)

    public enum FontName {
        public static let medium   = "SpaceGrotesk-Medium"
        public static let semiBold = "SpaceGrotesk-SemiBold"
    }

    // Call once before the scene renders. Safe to call multiple times.
    public static func registerFonts() {
        for name in [FontName.medium, FontName.semiBold] {
            guard let url = Bundle.module.url(forResource: name, withExtension: "ttf") else {
                // Font file not yet bundled (added in Task 5). Fall back to system font.
                continue
            }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}
