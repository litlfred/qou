---
# qou-kvok
$schema: bean/1.0.0
title: Give def:stable-atom, def:unstable-atom and def:lp-stable a basis-independent form
status: in-progress
type: task
priority: normal
created_at: 2026-12-28T18:56:56Z
updated_at: 2027-01-02T16:42:02Z
parent: qou-x2v3
---

Each asks that the coordinates of G·x be non-negative in the normal-form basis of the Hecke algebra: x pairs non-negatively with every basis element. Another basis can give a different answer. Open: name a natural family of operators to pair with, so the condition is stated for any particle of the braided category, or say the basis is a choice. Found while surveying chart-only definitions (owner 2026-12-28 18:28Z). Issue #21377, PR #21378.


2026-12-28: the basis goes away (pair with every permutation braid), the word does not: at q=13/10 the proton's word B passes and s0^3 B s0^-3 fails (exact, analysis section 8, commit 1fb8bf1994). Owner card posted: by the word, same test (recommended) / by the closed braid, block characters / nothing.

2026-12-28: owner tap 22:26:50Z 'By the word, same test'. DONE on PR 21410, commit f66ec2a6e9: three definitions restated by trace pairings with permutation braids; prop:stability-matrix-form; prop:stability-depends-on-word; Lean QOU/Confinement/WordStability.lean (sorry-free). Close when the PR merges.

2027-01-02: PR #21410 merged with main (five volumes, Lean 4.35), head aee0eee809; WordStability.lean compiles on 4.35. Close when it merges.
