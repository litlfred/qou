---
# qou-3fb8
$schema: bean/1.0.0
title: Small text slips found in the agreement reviews of 22 December
status: todo
type: task
created_at: 2026-12-22T18:54:51Z
updated_at: 2026-12-22T18:54:51Z
parent: qou-qm2d
---

Independent readers noted these older slips while reading blocks for PRs 17149, 17282 and 17493. None affects a statement's truth, and none is fixed yet. They change content, so offer them on an owner card before a PR.

1. `mass-endomorphism/binding-period-involution-statistic-hook-minimum-proof`: the level bound k+1 <= n used in the proof fails at n = 1. The statement still holds there.
2. `molecular-construction/p-shell-term-ratio`, item 2: say that the integer matrix entries are inputs from an exact computation. The Lean proves only the relation between the two blocks.
3. `appendix-standard-model/ckm-fibre-is-h1-multiplicity-plane-proof`: "c commutes with S_5 because Bring's curve is defined over Q" is not enough. The reason is that the automorphisms (coordinate permutations) are themselves defined over R.
4. `mass-theory/jones-markov-weights-unique`: check whether "this general case is cited, not formalised" is still true.
5. Lean headers in `FiveTwoLevelSevenBridge.lean` and `FiveTwoLevelSevenAssembly.lean` describe an older state of the argument.
