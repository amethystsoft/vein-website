import Raptor

struct FAQs: HTML {
    var body: some HTML {
        Text("FAQs")
        .font(.title1)
        .fontWeight(.medium)
        .padding(.bottom, 10)
        FAQList {
            FAQItem(title: "Does Vein support Skip?") {
                Text("To use Vein with Skip, add Vein as a dependency and import VeinCore. Automatic UI reactivity is currently unsupported, but we still believe it's a valuable improvement of comfort over plain SQL.")
            }
            FAQItem(title: "How is Vein tested?") {
                Text(markdown: """
                Vein is tested automatically on macOS, Linux, Android and Windows. It's test suite contains property based tests, multihreaded tests, macro expansion tests and regular unit/integration tests. 
                
                On macOS and Linux the full test suite is ran with thread sanitizer enabled.
                
                Early December 2026 there is a test to framework code ratio of about 1.5 to 1.
                """)
            }
            FAQItem(title: "What platforms and versions are supported?") {
                Text(markdown: """
                Vein supports Apple platforms starting at iOS 16 and macOS 13 (with the 'VeinFilter' trait), without 'VeinFilter' support starts at iOS 17 and macOS 14, due to the availability of `#Predicate`.
                
                Linux and Windows are supported with Swift 6.2 or later.
                
                Android is supported with Swift 6.4 or later.
                
                VeinSCUI supports versions 0.11.0 or later with the 'VeinSCUI' trait enabled.
                """)
            }
            FAQItem(title: "Can it be used with SwiftData in the same app?") {
                Text(markdown: """
                Yes, SwiftData and Vein can co-exist. To support it for VeinSwiftUI, enable the `SwiftDataCompat` trait.
                
                Now Vein uses different KeyPaths for environment propagation: `veinContainer` instead of `modelContainer` and `veinContext` instead of `modelContext`.
                
                To use a Vein Query in the same file you use a SwiftData Query (or import SwiftData) either do `VeinSwiftUI.Query` or create a typealias.
                """)
            }
        }
    }
}

struct FAQList<C: HTML>: HTML {
    @HTMLBuilder
    var content: () -> C
    var body: some HTML {
        Include("faq.html")
        Tag("faq-list") {
            content()
        }
    }
}

struct FAQItem<C: HTML>: HTML {
    let title: String
    @HTMLBuilder
    var content: () -> C
    var body: some HTML {
        Include("faq.html")
        Tag("faq-item") {
            content()
        }
            .attribute("title", title)
    }
}
