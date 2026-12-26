---
# qou-dk0e
$schema: bean/1.0.0
title: Formalise geckpfeiffer2000 in Lean (cor:lr-tensor-character-bridge, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-26T11:34:29Z
parent: qou-pcit
---

`cor:lr-tensor-character-bridge` (`folio/quantum-observable-universe/mass-theory/lr-tensor-character-bridge.ts`) is provedIn **geckpfeiffer2000**: Ch. 7 and Ch. 9 (parabolic restriction of Iwahori–Hecke characters along H_{n_1} ⊗ ⋯ ⊗ H_{n_k} ↪ H_n and q-invariance of Littlewood–Richardson multiplicities; iterated LR character rule in macdonald1995, Ch. I, §9).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidsAndKnots.lr_tensor_character_bridge`
- Block caveat: The Lean declaration `lr_tensor_character_bridge` derives the displayed Littlewood–Richardson factorisation from the assumed sum-over-copies decomposition of the tensor character (a class field); that decomposition, the restriction of $V_\nu$ along the parabolic chain, is not formalised.

Beans the block already names: qou-d4kh (todo); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement geckpfeiffer2000 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Claimed: the character of a product of parabolic factors as a sum of products of characters, from matrix units.


## 2026-12-22, backlog lane 2 (evening)

Lane 2: proved in Lean over any field with q not a root of unity (BraidKnotOctonion/HeckeParabolicCharacter.lean: hecke_char_parabolic, _unique, _consecutive; MathlibExt/SplitRestriction.lean, any commutative ring). Axioms propext, Classical.choice, Quot.sound only. Block lr-tensor-character-bridge has a written proof and no longer cites. On branch lane2-markov-weights, waiting for a pull request; stays in progress until merged.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of cor:lr-tensor-character-bridge is `QOU.SchurWeyl.HeckeParabolic.hecke_char_parabolic`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.

## 2026-12-26 closed (stale-bean sweep, thread "Finish misc Lean and guard PRs")

The work is already on main: 870a17d1fa: BraidKnotOctonion/HeckeParabolicCharacter.lean and MathlibExt/SplitRestriction.lean, no sorry; the block is proved from matrix units, no longer cited. (Re-check only: the bean was already closed on the current mount.)
