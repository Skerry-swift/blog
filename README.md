# Skerry Blog

A blog with posts in Markdown, tags, drafts, a feed and an about page. Built with [Skerry](https://github.com/Skerry-swift/skerry): every page is a Swift value, every link is checked by the compiler, and the site ships plain HTML and CSS with no JavaScript.

## Work on it

```bash
swift run skerry dev
```

Open http://127.0.0.1:4321/. The page follows when you save: at once for the stylesheet, and after a few seconds of compiling for a Swift file or `routes.manifest`. The first build takes 10–30 s while SwiftPM fetches and compiles Skerry.

`skerry` is the tool that comes with Skerry, so `swift run` builds it the first time. `swift build` and `swift test` work in another terminal while `dev` runs; they wait only while it rebuilds.

Skerry stays at the version recorded in `Package.resolved` until you run `swift package update`, so commit that file.

## Where things are

| File | What it is |
| --- | --- |
| `Sources/SkerryBlog/routes.manifest` | Every URL of the site, one per line. The build turns it into `enum Route`, so `Link(to: .home)` is checked by the compiler. |
| `Sources/SkerryBlog/Site.swift` | The site's name, address and description, and which page renders which route. |
| `Sources/SkerryBlog/Layout.swift` | The header and footer around every page. |
| `Sources/SkerryBlog/Content/posts/` | The posts, one Markdown file each. Add a file to publish it. |
| `Sources/SkerryBlog/Content/pages/about.md` | The about page's text. |
| `Sources/SkerryBlog/Posts.swift` | What the lines at the top of a post hold, which posts are shown, and the feed. |
| `Sources/SkerryBlog/PostList.swift` | The post list, dates and tag links that pages share. |
| `Sources/SkerryBlog/Pages.swift` | The home page, the post page, the tag page, the about page and the not-found page. |
| `Sources/SkerryBlog/Public/` | Files served as they are. `styles.css` becomes `.stylesCss` in Swift, with a content hash in its URL. |
| `Tests/SkerryBlogTests/` | Checks every page renders, its structured data is valid and its security policy is in the HTML. Run with `swift test`. |

To add a page: add a line to `routes.manifest`, write a struct conforming to `PrerenderedPage`, add it to `pages:` and to the `switch` in `Site.swift`. The compiler points at each place you missed.

## Publish it

A push to `main` tests the blog, builds it and publishes it to https://skerry-swift.github.io/blog/ (`.github/workflows/publish.yml`). To look at a build first:

```bash
swift run skerry build
swift run skerry preview
```

A post with `draft: true` at the top is not published, but anyone can read it in this repository.
