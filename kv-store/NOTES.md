# Key-value store

## [Video takeaways · 0:54](https://www.youtube.com/watch?v=pDoXRzSDwR0&t=54s)

The video builds up a tiny Redis one requirement at a time.

| Requirement | Idea to explore |
| --- | --- |
| Look up a value by its exact key | An in-memory **hash map** |
| Keep values across restarts | Persistence on disk |
| Reclaim space taken by obsolete writes | File compaction |
| Find keys in a range | An ordered index such as a **B-tree** |

## First milestone · Remember the latest value

- [ ] Store two keys, overwrite one, and verify that the other stays unchanged.
- [ ] Check that a missing key is distinguishable from a key holding an empty value.

## Later checks

Write several versions of the same key. Can you recover the latest value after a restart, both before and after compaction?

For range queries, imagine asking for every key from “apple” through “pear” in alphabetical order. What information does a hash map lack that would help with that request?
