---
# qou-3fb8
$schema: bean/1.0.0
title: Small text slips found in the agreement reviews of 22 December
status: completed
type: task
created_at: 2026-12-22T18:54:51Z
updated_at: 2026-12-22T22:48:34Z
parent: qou-qm2d
---

Independent readers noted these older slips while reading blocks for PRs 17149, 17282 and 17493. None affects a statement's truth, and none is fixed yet. They change content, so offer them on an owner card before a PR.

1. `mass-endomorphism/binding-period-involution-statistic-hook-minimum-proof`: the level bound k+1 <= n used in the proof fails at n = 1. The statement still holds there.
2. `molecular-construction/p-shell-term-ratio`, item 2: say that the integer matrix entries are inputs from an exact computation. The Lean proves only the relation between the two blocks.
3. `appendix-standard-model/ckm-fibre-is-h1-multiplicity-plane-proof`: "c commutes with S_5 because Bring's curve is defined over Q" is not enough. The reason is that the automorphisms (coordinate permutations) are themselves defined over R.
4. `mass-theory/jones-markov-weights-unique`: check whether "this general case is cited, not formalised" is still true.
5. Lean headers in `FiveTwoLevelSevenBridge.lean` and `FiveTwoLevelSevenAssembly.lean` describe an older state of the argument.

## 2026-12-22T20:31Z thread "Drain the exposition backlog lane"

Fixes are on branch `claude/text-slips` (head 02a4d463af, on top of PR 17585's branch). Owner card for opening and merging posted 2026-12-22 20:50Z; no PR before the answer. KG check passes there.

- Items 1, 2, 3 and 5 fixed. Item 5 also covers `QOU/Core/FiveTwoExtendIdentification.lean`.
- Item 4 needs no change: Lean has the character table for n = 3, 4, 5 only, so "cited, not formalised" is still true for general n.
- Added from qou-sfms: em-coupling-projection ("lives in R"), reverse-limit (q = 1 cell, "GB filtration level"), and the counting barrier: its Lean now uses the statement's bound C n^k + C (`PolyBounded` is C n^k, which excludes n + 1 because of n = 0).
- Not touched: the "Archimedean specialisation" paragraph. The same boilerplate stands in 80 blocks; it needs its own look and its own card.

## 2026-12-22T21:41Z thread "Drain the exposition backlog lane"

PR #17660 (issue #17656, head e16cb39c21) is ready and with the merge steward; owner card tap "Open it, merge when checks pass", 21:25Z (DR-2032). Paper preflight, KG check, 14 ratchets and result completeness pass at that head. It contains PR 17585's commits. Close this bean when it merges.

## 2026-12-22T22:48Z thread "Drain the exposition backlog lane"

Done: PR #17660 merged on 2026-12-22 (owner card of 21:25Z); issue #17656 is closed.
