// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "skerry-blog",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/Skerry-swift/skerry.git", .upToNextMinor(from: "0.2.1"), traits: ["Content"]),
    ],
    targets: [
        // The site: routes, pages, layout, the posts in Content/ and the files in Public/.
        .executableTarget(
            name: "SkerryBlog",
            dependencies: [
                .product(name: "Skerry", package: "skerry"),
                .product(name: "SkerryContent", package: "skerry"),
            ],
            // The build plugin reads routes.manifest and generates `enum Route`, and turns
            // each file in Public/ into a typed asset such as `.stylesCss`.
            exclude: ["routes.manifest"],
            resources: [.copy("Public"), .copy("Content")],
            plugins: [
                .plugin(name: "SkerryPlugin", package: "skerry"),
            ]
        ),
        .testTarget(
            name: "SkerryBlogTests",
            dependencies: [
                "SkerryBlog",
                .product(name: "SkerryTesting", package: "skerry"),
            ]
        ),
    ]
)
