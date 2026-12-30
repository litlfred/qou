---
# qou-elwo
$schema: bean/1.0.0
title: "One Lean theorem for every item: 19 pages, from the two-ended bond share to the selection rule"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T16:38:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21324

Pages whose Lean reference named one part only: observations/two-ended-share-half, nuclear-interactions/uniform-ball-against-separated-charges, nuclear-interactions/tower-trace-weights-quantum-dimensions, nuclear-interactions/lowering-operator-pivotal-weight, nuclear-interactions/jucys-murphy-power-sums-casimir, nuclear-interactions/isobaric-line-with-wigner-term, nuclear-interactions/fixed-occupation-no-hopping, nuclear-interactions/fcc-tetrahedron-two-proton-sites, nuclear-interactions/fcc-octahedral-holes, nuclear-interactions/coherent-pair-overlap, nuclear-interactions/closed-bond-cycle-negative-trace, nuclear-interactions/alpha-q-value-isospin-blind, mass-theory/no-volume-mass-element, nuclear-interactions/cpt-d6-d7-d8-closure, mass-habiro-plancherel/fake-degree-euler-not-concentrated, mass-archimedean-realisation/staircase-shell-weight, predicted-spectra/bohr-kinetic-scale-from-dirac, appendix-standard-model/charm-lock-coefficient-from-bar-even-mass, climax-volume-mass/selection-rule-anchors-c1-c3.

## Done when
- [x] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 11d68e0244, stands at b08a7b2add); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 24444db6d4: the 19 pages (statement, proof, note of today) against the theorem that each page names. All 19 theorems
compile here, and each uses only `propext`, `Classical.choice`, `Quot.sound`. The four changed wordings of issue 21324
are included.

17 pages are signed as they stand. Two need a change:

1. `staircase-shell-weight`, item 2. The page asks that `q^2 + 1` and the products of the `[h]_q` are units. This allows
   `q = 1`, for example over the rationals. The Lean weight `ocneanuWeight` divides by `prod (q^(2h) - 1)` with
   `Ring.inverse`, so at `q = 1` it is `0` by convention only, and the theorem says nothing about the weight of the page
   there. The cited formula for `y_lambda` also needs `1 - q^m` to be units. The general statement is true: cancel
   `q^2 - 1` in every cell. Say on the page that `q` is a unit and that `y_lambda` is a power of `q` times
   `prod P_(j-i)(z) / prod [h]_q`, with `P_s` from the page on the vanishing order, and add
   `prod P_(j-i)(z) = 0` to the Lean theorem. Lean for this (`cell_numerator`, `reduced_numerator_eq_zero`, standard
   axioms) is in the project file `second-readings/reduced-markov-weight.lean`. The narrower way is to ask that
   the numbers `q^(2h) - 1` are units.
2. `selection-rule-anchors-c1-c3`, proof. `[m]_q` is given as `(q^m - q^(-m))/(q - q^(-1))`. This has no value at `q = 1`,
   which the statement includes, and `q - q^(-1)` need not be a unit in the ring. Write
   `[m]_q = q^(m-1) + q^(m-3) + ... + q^(1-m)`, as in Lean, and take `[4]_q = [2]_q (q^2 + q^(-2))` from this form.

Optional, same page: "Range of q" and "They hold once the q^(-1) denominators are cleared" still speak of real `q` only.

Settled at 11d68e0244 (PR 21340), no open clause (same reader). I read the difference from 24444db6d4 in the texts and Lean
files. Both changes are done, and the optional wording too. `staircase_shell_every_item` now covers the weight that the page
defines, `q = 1` included. It compiles here and uses only the three standard axioms.

The signature stands at b08a7b2add (same reader). Since 11d68e0244 this head has main merged in and
the two proof edits of qou-elwn.
The texts of the pages are unchanged. All 48 theorems of qou-elwn and qou-elwo compile here on the merged tree b08a7b2add, on
the standard axioms only.
