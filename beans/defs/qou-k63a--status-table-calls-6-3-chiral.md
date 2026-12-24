---
# qou-k63a
$schema: bean/1.0.0
title: 'Status table calls the amphichiral knot 6_3 chiral, and puts Chern-Simons at depth 3'
status: completed
type: task
priority: normal
created_at: 2026-12-22T10:20:00Z
updated_at: 2026-12-22T10:20:00Z
parent: qou-vwtg
---

Found by the independent reader of prop:b1-figure-8-row-theorem (bean qou-me6g, 2026-12-22).

1. folio/quantum-observable-universe/appendix-surreals/b1-current-status-table1-data.md, row "chiral hyperbolic rows (5_2, 6_2, 6_3)": 6_3 is amphichiral, like 4_1 (the corpus says so in computations/probes/gap2_mtau_hyperbolic_census_torsion/PREREGISTRATION.md).
2. The same row and its neighbours put the Chern-Simons partner at depth 3. The dictionary in conj:gb-depth-period-correspondence takes depth n to mean weight n, and Chern-Simons is the other component of the weight-2 extended Bloch-group invariant. Decide this for the whole corpus, not in one row.

Done when: both are corrected or shown to be right. Item 2 changes content, so it needs an owner card.

## 2026-12-22 (thread "Work the backlog, lane 1 of 3"): traced, owner card posted
- neumann2004: Vol + i CS of a hyperbolic 3-manifold is one Rogers dilogarithm value on the extended Bloch group, so CS has weight 2. The depth index of conj:gb-depth-period-correspondence is the weight. For torus knots CS is in pi^2 Q, already in P_2 (the corpus says so itself in conj:b1-torus-knot-rows-theorem).
- Files that say 3: appendix-surreals/{b1-current-status-table1-data, b1-torus-knot-rows-theorem, its -proof, transcendental-accounting-table-data, qou-infra-discharges-goncharov-zeta5}, mass-endomorphism/chirality-period-pairing, mass-theory/{bring-figure-eight-depth-2-witness, knot-indexed-convolution-grid(+table1-data), hq-bi-filtration, two-filtration-bridge, two-filtration-bridge-general(+proof), cl3-zeta5-geometric-realization}, mechanics-of-the-aether/two-filtration-bridge-small-cases(+table-data).
- Consequences: (H-parity) of prop:cellular-depth-filtration item 4 (orientation reversal acts on depth d by (-1)^d) fails on CS, which is odd at weight 2; route 1 of the Goncharov-at-zeta_5 proposal gives relations in weight 2, not in K_5; candidate 2 for Cl_3(2 pi/5) is ruled out in weight. computations/two_filtration_bridge_small_cases.py puts CS at depth 3 by hand, so its check of the bridge is circular.
- The torus-knot CS values disagree inside the corpus: -1/6 and -3/10 (times pi^2) in b1-torus-knot-rows-theorem-table-data, -1/12 and 1/20 in cl3-zeta5-geometric-realization. Separate question.

## 2026-12-22 PR open
PR #17335 (issue #17319), branch claude/chern-simons-depth-2. Corrected in 24 files; merging needs an owner card. Left for later: computations/two_filtration_bridge_small_cases.py still assigns depth 3 to Chern-Simons by hand; the torus-knot values disagreed in normalisation between two blocks.

## 2026-12-22 closed
PR #17335 merged 2026-12-22T18:32:55Z (03e85c1a16). Done. Left over: the torus-knot values are qou-si8d (PR #17519); the hand-assigned depth in computations/two_filtration_bridge_small_cases.py is qou-tfb3.
