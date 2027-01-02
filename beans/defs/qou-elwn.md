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
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21321

Pages whose Lean reference named one part only: nuclear-interactions/vertex-words-carry-no-strand-sign, nuclear-interactions/strand-merges-of-bond-words, nuclear-interactions/reversal-forces-bar-invariant-factor, nuclear-interactions/no-positive-basis-for-bond-letter, nuclear-interactions/bond-network-trace-lower-bound, nuclear-interactions/type-b-folding-half-twist, mass-archimedean-realisation/no-crossing-graded-mass, nuclear-interactions/q-beta-eigenphase-hecke-obstruction, nuclear-interactions/nucleon-split-sign-is-label, mass-archimedean-realisation/atom-word-additive-readout, eightfold-way/octet-mass-formula-second-order, eightfold-way/bag-pressure-balance-leaves-radius-free, appendix-standard-model/quark-word-mass-determinant, nuclear-interactions/wigner-term-range-active-orbitals, eightfold-way/mass-ansatz-content-dichotomy, eightfold-way/chiral-sum-rules-leave-rho-mass-free, eightfold-way/chiral-relations-leave-pion-decay-constant-free, observations/quartet-weight-not-port-share, observations/quartet-loop-half, dynamics-of-the-vacuum/dirac-square-varying-parameter, eightfold-way/gmo-epsilon-from-rung-law, nuclear-interactions/nucleon-split-one-or-two-scales, mass-archimedean-realisation/q-product-zeros-not-cusps, observations/chiral-mass-laws-content, mass-habiro-plancherel/order-of-magnitude-screen, mass-endomorphism/color-pair-s5-factorization, appendix-standard-model/neutral-lepton-fixes-charges, knots-particles-confinement/proton-borromean-assembly-pre-archimedean, brings-surface/bring-tritangent-planes.

## Done when
- [x] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 21cc4110e2, stands at ca88d0946419); owner card; merged.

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

## Comparison of PR 21501 at ca88d0946419, 2027-01-02 (thread "Prove cited formal-group results in Lean")

This note is about the whole pull request, not only the pages of this bean. I compared the version signed at 189f25cd8f47 with ca88d0946419.

**By script:** the statements of the 333 theorems that changed pages name. Two differ, `bond_letter_every_item` and `frobenius_pairing_every_item`. A third name,
`hopf_trace_every_item`, moved to `MathlibExt.HopfTrace` with the same statement. The comparison is of the text of the statements. I did not compare the body of every
definition below them.

1. `bond_letter_every_item`: the same content over `Module.End K (Fin 2 -> K)`, the arbitrary family included, since `M_2(K)` and `End(K^2)` are the same algebra. New in the
   statement is the action of `e_1` and `e_2` on vectors, which is the matrices of the page.
2. `frobenius_pairing_every_item`: the second snake identity is now `sum x_i e(y_i b) = b` for the copairing `sum x_i (x) y_i`. Together with the first one,
   `sum e(a x_i) y_i = a`, these are the two identities of the page, and the categorical part of the theorem has the same two. The earlier hypothesis
   `sum e(x_i b) y_i = b` was a different one. I had not noticed this at 189f25cd8f47. The new statement is the right one.
3. `two_component_seifert_every_item`, `hopf_trace_every_item`, `standard_part_functor_every_item`: compared line by line, no difference.

**`prop:force-carrier-bring-uniqueness`**, read by me: statement, proof and theorem agree. For coprime `2 <= m <= n` the theorem has the genus formula, the equality with the genus of
Bring's surface exactly for `(2,9)` and `(3,5)`, rank 8 for the first homology of every Seifert surface of least genus over every domain, and the free cohomology of rank 8 over every
ring in which 30 is a unit. The crossing numbers in the last paragraph of the proof are not in this theorem; the page says that they add to the statement and links to part 4 of
`prop:torus-knot-generators`. I did not write this page or its Lean file. Compared with main the page says "free of rank 8 where 30 is a unit" in place of
`H_1(Sigma_4, Z) = Z^8` with its intersection form. That is the part that is proved; the change of wording belongs on the owner's card.

How it was checked: on Lean 4.24, with older copies of the files that are now in MathlibContrib, `bond_letter_every_item`, `hopf_trace_every_item` and the algebra part of
`frobenius_pairing_every_item` (`pairing_bijective`) compile on at most `propext`, `Classical.choice`, `Quot.sound`. I did not compile on Lean 4.35. This is a reading, not an approval to
merge.
