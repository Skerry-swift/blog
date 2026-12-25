import Skerry

/// Who writes the blog. Used for the about page and in each post's structured data.
let author = Person(name: "Proxy alt", url: "/about/", description: "Makes Skerry, a web framework in Swift.")

let tagline = "Notes on building Skerry, a web framework in Swift."
let websiteURL = "https://skerry-swift.github.io/"
let sourceURL = "https://github.com/Skerry-swift/skerry"

/// The picture shown when a page is shared.
let socialCard = SocialImage(.ogImagePng, alt: "Skerry: HTML-first websites, typed end to end in Swift.", width: 1200, height: 630)

/// The site: its name and address, and which page renders each route in routes.manifest.
func makeSite(url: String) -> Site<Route> {
    Site(
        name: "Skerry Blog",
        url: url,
        description: tagline,
        language: "en",
        publisher: .organization(name: "Skerry", logo: url + PublicAsset.ogImagePng.href, sameAs: [sourceURL]),
        pages: [HomePage.self, PostPage.self, TagPage.self, AboutPage.self],
        page: { route in
            switch route {
            case .home: HomePage.self
            case .post: PostPage.self
            case .tag: TagPage.self
            case .about: AboutPage.self
            }
        },
        layout: SiteChrome(),
        notFound: NotFoundPage(),
        stylesheets: [.stylesCss],
        favicon: .faviconSvg,
        assets: PublicAsset.all,
        generatedFiles: [feed],
        // GitHub Pages reads no _headers file.
        staticHeaders: .metaFallback,
        // SKERRY_STAGE=development keeps search engines out of a staging copy.
        stage: .fromEnvironment()
    )
}
