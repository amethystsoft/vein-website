import Foundation
import Raptor

@main
struct RaptorWebsite {
    static func main() async {
        var site = ExampleSite()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

struct ExampleSite: Site {    
    var name = "Amethyst Vein "
    var titleSuffix = ""
    var url = URL(static: "https://vein.amethystsoft.de")
    
    nonisolated var themes: [any Theme] = [
        MainTheme()
    ]
    
    nonisolated var author = "Mia Koring"

    var homePage = Home()
    nonisolated var layout = MainLayout()
    nonisolated var prettifyHTML: Bool = false
    nonisolated var description: String? {
        """
        A SwiftData inspired framework, based on SQLite and SQLCipher. Compatible with Apple, Android, Linux and Windows. Works with frameworks like SwiftUI, SwiftCrossUI or Skip.
        """
    }
}

struct MainTheme: Theme {
    func theme(site: Content, colorScheme: ColorScheme) -> Content {
        if colorScheme == .dark {
            site.accent(Color(hex: "#DE69FF"))
        } else {
            site.accent(Color(hex: "#83239e"))
        }
    }
}
