---
# qou-tfnb
$schema: bean/1.0.0
title: "The three-strand nucleon braid is not a Toffoli gate: correct the pages, add the two-control part of the flip"
status: completed
type: task
priority: normal
tags:
    - correctness
created_at: 2026-12-27T14:40:00Z
updated_at: 2026-12-27T18:05:00Z
parent: qou-5vkl
targets:
    - 'prop:flip-amplitude-and-part'
---

Issue 20798. Owner card 2026-12-27 14:18:58Z, option "Correct and add the result". Claimed by thread "Check Toffoli gate and nucleon correspondence", branch claude/project-thread-1j1da5, stacked on PR 20764.

## Done when

- `prop:flip-amplitude-and-part` with Lean (`QOU.InformationTheory.FlipAndPart`) is on main.
- No page identifies the braid at q = 1 with the Toffoli gate, or infers universality from a non-zero flip amplitude.
- The owner has read the pull request.

## Summary

PR 20808 merged into main 2026-12-27 18:02Z (owner card 14:51:23Z, "Merge when ready"), after PR 20764. It also adds `prop:controlled-flip-inactive-pairs` with Lean (`QOU.InformationTheory.ExtraStrands`), owner card 14:39:21Z. Not done: translated pages keep the old wording.
