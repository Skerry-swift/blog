---
title: Hello from Skerry
summary: What Skerry is, what works today, and why you shouldn't run a production site on it yet.
date: 2026-12-25T08:00:00Z
tags: [Skerry]
---

Skerry is a web framework in Swift, modeled on [Astro](https://astro.build). You write pages as Swift values, and it turns them into plain HTML. This blog is made with it, so it seems a good place to say what that means.

## Pages the compiler can check

Every address of a site is a line in one file. The build turns that file into a Swift type, so a link names a page rather than spelling out its address:

```swift
Link(to: .post(slug: "hello-from-skerry")) { "Hello from Skerry" }
```

If you rename or remove a page, the links to it stop compiling. What the compiler can't see, the build checks: links written in Markdown, headings that are linked to, and structured data for search engines. A mistake stops the build and says where it is.

## No JavaScript unless a page needs it

The pages you are reading have none. When a page does need a script, such as a form that shows errors without reloading, it still works with JavaScript turned off.

Pages are built ahead of time by default. If a page depends on who is asking, you can have a server make it on demand. Forms, sign-in rules, file uploads and live updates are there for that.

## Where it stands

Skerry is an early preview. Its API can change with every 0.x version, and nobody outside the project has reviewed its security, so don't run a production site on it yet. A static blog about the framework itself is about the right amount of risk.

If you'd like to try it, the [documentation](https://skerry-swift.github.io/docs/) starts from an empty folder. Reviews of the code are welcome too, and most of all from people who know web security.
