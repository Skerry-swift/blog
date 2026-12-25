import Foundation
import Testing
import Skerry
import SkerryTesting
@testable import SkerryBlog

let site = makeSite(url: "https://skerry-swift.github.io/blog")

@Test func everyRouteRenders() async throws {
    let check = try await checkEveryRoute(site)
    let visible = try await newestPosts(in: site)
    let addresses = visible.map { "/posts/\($0.id)/" } + Set(visible.flatMap(\.tagList).map { "/tags/\($0.slug)/" })
    #expect(check.prerendered.sorted() == (["/", "/about/"] + addresses).sorted())
}

@Test func draftsAreOnlyShownInDevelopment() async throws {
    var development = site
    development.stage = .development
    let drafts = Set(try await posts.entries().filter { $0.draft == true }.map(\.id))
    #expect(drafts.isDisjoint(with: try await newestPosts(in: site).map(\.id)))
    #expect(drafts.isSubset(of: try await newestPosts(in: development).map(\.id)))
}

@Test func tagsBecomeAddresses() {
    #expect(PostTag("Field notes").slug == "field-notes")
    #expect(PostTag("swift").slug == PostTag("Swift").slug)
}

@Test func structuredDataIsValid() async throws {
    let check = try await checkEveryRoute(site)
    for (path, html) in check.html {
        let report = SchemaOrgValidator.validate(html: html)
        #expect(report.errors.isEmpty, "\(path): \(report)")
    }
}

@Test func everyPageHasOneMainHeading() async throws {
    let check = try await checkEveryRoute(site)
    for (path, html) in check.html {
        #expect(html.components(separatedBy: "<h1").count == 2, "\(path) should have exactly one h1")
    }
}

/// GitHub Pages sends no headers of ours, so the build puts the policy in each page.
@Test func everyPageCarriesItsSecurityPolicy() async throws {
    let folder = FileManager.default.temporaryDirectory.appending(path: "skerry-blog-\(UUID().uuidString)")
    defer { try? FileManager.default.removeItem(at: folder) }
    _ = try await StaticBuilder(site: site, outputDirectory: folder).build()
    for path in ["index.html", "404.html", "about/index.html"] {
        let html = try String(contentsOf: folder.appending(path: path), encoding: .utf8)
        #expect(html.contains(#"<meta http-equiv="Content-Security-Policy" content="default-src 'self'; script-src 'none';"#), "\(path)")
    }
}
