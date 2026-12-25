---
title: Showing a change without compiling
summary: Swift takes seconds to compile. Most edits to a site don't need it to.
date: 2026-12-25T09:00:00Z
tags: [Skerry, Speed]
---

A web framework in a compiled language has an awkward moment built in: you change a color, and then you wait for a compiler. Skerry's `dev` command now skips that wait whenever it can.

These are the times from saving a file to the browser being told, on a Mac with an M5 chip. Each kind of change was made three times.

| You save | What happens | Time |
| --- | --- | --- |
| A stylesheet | The stylesheet is swapped and the page stays as it is | 0.1–0.4 s |
| A Markdown file | The site is built again and the page reloads | 0.1–0.5 s |
| A Swift file | It compiles, then the page reloads | 2.9–3.0 s |

## Why a stylesheet needed the compiler

In Skerry, the files you serve are Swift names. `styles.css` becomes `.stylesCss`, and a hash of what's in the file goes into its address, so browsers can keep it forever. That hash used to be compiled in. Change the file and the hash is wrong, so everything had to be compiled again.

Now `dev` tells the site where its source folders are. If a file there differs from the compiled copy, its contents and hash come from the source instead. The program that is already built just runs again.

Adding or deleting a file in that folder still compiles, because it changes which names exist. That is the same check that stops you from linking to a stylesheet that isn't there.

## Telling the browser

Pages shown by `dev` get a small script that listens for changes. Only the development server adds it, as it sends each page. It is never in the files a build writes, so it can't end up on your site by accident.

Swift files still take about three seconds. That's the part I'd most like to improve.
