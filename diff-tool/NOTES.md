# Diff tool

## [Video takeaways · 1:36](https://www.youtube.com/watch?v=pDoXRzSDwR0&t=96s)

- A line diff shows what stayed the same, what disappeared, and what was added between two versions of a file.
- **Longest common subsequence (LCS)** is a dynamic programming problem that captures the shared lines in order. Matching lines can have gaps between them.
- The video uses LCS to explain the idea behind a Git diff. Git uses more sophisticated algorithms.

## First milestone · Compare two short files

Imagine a shopping list with milk, bread, and eggs on separate lines. In the new version, rice replaces bread.

- [ ] Milk and eggs appear as unchanged lines, even though the middle line changed.
- [ ] Bread appears as a removal and rice as an addition.
- [ ] If the original file is empty, all three lines in the new file appear as additions.

**Try a repeated line.** Put two identical milk lines at the start of the original list and just one in the new version. Can two different alignments both preserve the longest possible sequence?
