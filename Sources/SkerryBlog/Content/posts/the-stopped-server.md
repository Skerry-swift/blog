---
title: The stopped server that kept taking visitors
summary: A test failed once, on one machine, in code nobody had touched. It was right.
date: 2026-12-25T10:00:00Z
tags: [Skerry, Bugs]
---

Skerry 0.2.1 was meant to be a small release with a better blog template. Then one test failed on Linux, in a part of the code that hadn't changed. It had passed for the commit before, and it passed on my Mac.

It would have been easy to run it again and move on. The failure was odd, though. The test opens a connection to a small local server and waits for two messages. It got the start of the response, and then the connection closed with nothing in it. A slow machine would have made the test late, not wrong.

## A number that changes hands

When a program opens a socket, the system gives it a number. When the socket is closed, that number is free, and the next one opened usually gets it.

The server had a thread that waited for visitors in a loop. Stopping the server closed the socket:

```swift
public func stop() {
    shutdown(socket, Int32(SHUT_RDWR))
    close(socket)
}
```

Nothing here waits for the thread. If the thread was just about to ask for the next visitor, it still had the old number. If another server had started by then, that number was now *its* socket. The stopped server took a visitor meant for the new one, answered as if nothing had happened, and hung up because it was stopped.

The tests start and stop many servers at the same time, so sooner or later two of them would meet.

## Proving it

I wrote a test that starts a server, stops it at once, starts another and connects to that one. It was set to try 300 times. It failed within the first four tries, on each of three runs.

## The fix

The thread now waits for two things: a visitor, or a signal to stop. Stopping sends the signal, waits for the thread to finish, and only then closes the socket. By the time the number is free, nobody is holding on to it.

I only ever saw this in the tests. `skerry dev` keeps its servers open until you quit, so it had little chance to happen there. But the failure wasn't a flaky test to run again. It was the only one that had noticed.
