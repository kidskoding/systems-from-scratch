# Rate limiter

## [Video takeaways · 0:33](https://www.youtube.com/watch?v=pDoXRzSDwR0&t=33s)

- A rate limiter protects an API from a client that sends more requests than the server can handle.
- The core pattern is a **sliding window**. As time moves forward, old requests stop counting toward the limit.

## First milestone · Decide which requests get through

Try a limit of three accepted requests per client in any ten seconds. For this exercise, a request expires when it is exactly ten seconds old.

- [ ] One client sends requests at seconds 0, 1, and 2. All three pass.
- [ ] At second 9, the same client gets blocked. A different client's first request still passes.
- [ ] At second 10, the first client gets one slot back. A second request at that instant gets blocked.

**Why only one slot?** Explain which requests still count at second 10. What would change if every client's count reset at each ten-second boundary?
