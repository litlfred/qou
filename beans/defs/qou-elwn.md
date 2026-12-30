---
# qou-elwn
$schema: bean/1.0.0
title: "One Lean theorem for every item: 29 pages, from vertex words to the tritangent planes of Bring's curve"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T16:05:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21321

Pages whose Lean reference named one part only: nuclear-interactions/vertex-words-carry-no-strand-sign, nuclear-interactions/strand-merges-of-bond-words, nuclear-interactions/reversal-forces-bar-invariant-factor, nuclear-interactions/no-positive-basis-for-bond-letter, nuclear-interactions/bond-network-trace-lower-bound, nuclear-interactions/type-b-folding-half-twist, mass-archimedean-realisation/no-crossing-graded-mass, nuclear-interactions/q-beta-eigenphase-hecke-obstruction, nuclear-interactions/nucleon-split-sign-is-label, mass-archimedean-realisation/atom-word-additive-readout, eightfold-way/octet-mass-formula-second-order, eightfold-way/bag-pressure-balance-leaves-radius-free, appendix-standard-model/quark-word-mass-determinant, nuclear-interactions/wigner-term-range-active-orbitals, eightfold-way/mass-ansatz-content-dichotomy, eightfold-way/chiral-sum-rules-leave-rho-mass-free, eightfold-way/chiral-relations-leave-pion-decay-constant-free, observations/quartet-weight-not-port-share, observations/quartet-loop-half, dynamics-of-the-vacuum/dirac-square-varying-parameter, eightfold-way/gmo-epsilon-from-rung-law, nuclear-interactions/nucleon-split-one-or-two-scales, mass-archimedean-realisation/q-product-zeros-not-cusps, observations/chiral-mass-laws-content, mass-habiro-plancherel/order-of-magnitude-screen, mass-endomorphism/color-pair-s5-factorization, appendix-standard-model/neutral-lepton-fixes-charges, knots-particles-confinement/proton-borromean-assembly-pre-archimedean, brings-surface/bring-tritangent-planes.

## Done when
- [x] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 21cc4110e2, stands at 033b41214d); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 33b67a2e93: the 29 pages (statement, proof, note of today) against the theorem that each page names. The texts and
Lean files at e10551b7a2 (PR 21327) differ from these only by the corrections of qou-elwm.
All 29 theorems compile here, and each uses only `propext`, `Classical.choice`, `Quot.sound`.

26 pages are signed as they stand. Three need a small change:

1. `q-beta-eigenphase-hecke-obstruction`, proof of item 1. With `alpha = (z - 1) h / 2`, the bounds `z - 1 >= q - 2` and
   `h >= 1` give `alpha >= (q - 2)/2`, not `alpha >= q - 2`. Write `(q - 2)/2`. The conclusion (unbounded) stays.
2. `order-of-magnitude-screen`, item 6. The counterexample `t = 1`, `x = -19/2` needs a half, and Lean states it over the
   rationals only, while the page is about any linearly ordered commutative ring and the proof says that no item needs a
   division. With `t = 2`, `lambda = 10`, `x = -19` it holds in every such ring: `|x| = 19 <= 20`, `2 <= 190`, and
   `|x - t| = 21 > 20`. Change the item, its proof and the last clause of the Lean theorem.
3. `color-pair-s5-factorization`, item 3. The page says "a finite group", Lean asks for a commutative one. The written
   proof does not use commutativity. The general statement compiles; use it in the Lean theorem.

Lean proofs for 2 and 3 (`screen_counterexample`, `divisible_to_finite`, standard axioms) are in the project file
`second-readings/screen-counterexample-and-divisible.lean`.

Optional: item 1 of the q-beta page, "then this is impossible: no such pair exists", can be one phrase; item 6 of the
Dirac page defines `T_q` twice; in part 5 of the octet proof the targets `p, h, k` are 16 times the masses.

Settled at 21cc4110e2, no open clause (same reader). I read the difference from e10551b7a2 in the texts and Lean files. The
three changes and the three optional wordings are done. The two changed Lean files compile here; `color_pair_every_item`
(finite groups that need not be commutative) and `order_of_magnitude_screen_every_item` (counterexample over the ring of
the page) use only the three standard axioms.

The signature stands at 033b41214d (same reader). Since 21cc4110e2 this head has main merged in and
two proof edits, in `BondLetterPositiveBasisNoGo.lean` and `NucleonSplitScalesEveryItem.lean`; neither changes a theorem that a page names.
The texts of the pages are unchanged. All 48 theorems of qou-elwn and qou-elwo compile here on the merged tree b08a7b2add, on
the standard axioms only.
