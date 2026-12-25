import Skerry

/// The header and footer on every page. The layout primitives (`Stack`, `Spacer`,
/// `.frame`, `.padding`) write the flexbox CSS for you; `styles.css` only sets colors and type.
struct SiteChrome: SiteLayout {
    var pageHeader: some HTML {
        header(.class("site-header")) {
            Stack(.horizontal, alignment: .center, spacing: 16) {
                Link(to: .home) {
                    Img(decorative: .logoSvg, width: 28, height: 28, loading: .eager)
                    span { "Skerry Blog" }
                }
                .attributes(.class("brand"))
                Spacer()
                Nav(label: "Main") {
                    ul(.class("nav-links")) {
                        li { Link(to: .home) { "Posts" } }
                        li { Link(to: .about) { "About" } }
                        li { OutboundLink(url: websiteURL, label: "Skerry") }
                    }
                }
            }
            .frame(maxWidth: .rem(44))
            .padding(.horizontal, .rem(2))
        }
    }

    var pageFooter: some HTML {
        footer(.class("site-footer")) {
            p { "© \(author.name). Built with Skerry; this site ships no JavaScript." }
                .frame(maxWidth: .rem(44))
                .padding(.horizontal, .rem(2))
        }
    }
}

/// A link to another site, for a list: `li` takes only `Sendable` content.
struct OutboundLink: HTML, Sendable {
    let url: String
    let label: String

    var body: some HTML { ExternalLink(url) { label } }
}
