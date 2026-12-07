# F15e pre-registration: faces, not edges (⁴He): no numbers

Owner-chosen lead "Faces, not edges (⁴He)", relayed by the M_tower lead on 2026-12-01 at about
13:58Z. The idea is a 2-cell (3-body) term on the simplicial complex of the `A` nucleons:
- zero at `A = 2`;
- one face at `A = 3`;
- four faces at `A = 4`, together with a closed `H₂` cycle (upper Hodge Laplacian `B₂W₂B₂ᵀ`);
- possibly living on the 2-cells of Bring's `(2,4,5)` map.

Ground rules (#10604):
- Nothing is adopted.
- The pasted "4 × 3.74 MeV" per-face constant is a fitted value and is REJECTED.
- Any face weight must be derived; otherwise it is reported as a choice.

This file was written before any proof or computation.

## Readings (both CHOICES)

- **F-V (vertex space).** Each face `{a,b,c}` adds a PSD term `w_f f fᵀ` on the nucleon (vertex)
  space, alongside the pairwise edge terms.
- **F-E (edge space).** The slot operator acts on edge 1-cochains. Faces enter through
  `B₂ W₂ B₂ᵀ`, the upper Hodge Laplacian with face weights `W₂`.

## Hypotheses

- **F1 (faces escape the pairwise cap; the bound becomes edges plus faces).**
  - Both readings add PSD terms, so `resolvent_convex` and the log-det submodularity still hold.
  - `sub_pairwise` (PR #10620) is stated for arbitrary disjoint groups of PSD rank-one terms. With
    face groups it gives `B(K_A) ≤ C(A,2)·b_e + C(A,3)·b_f`. Here `b_e` is the gain of one edge
    group alone and `b_f` the gain of one face alone.
  - Faces are absent at `A = 2`, so `b_e = B(2)`. The ratio caps therefore become
    `B(3)/B(2) ≤ 3 + b_f/b_e` and `B(4)/B(2) ≤ 6 + 4 b_f/b_e`.
  - FACE COUNTING DOES BREAK the pairwise caps 3 and 6. The new caps are controlled by the ratio
    `b_f/b_e`, which depends on the face weight relative to the edge weight.
  - Pass = Lean: a corollary of `sub_pairwise` with face groups, plus the scalar ratio lemma.
- **F2 (the closed `H₂` cycle reduces).** At `A = 4` the four face boundaries in edge space satisfy
  `Σ_f ±∂f = 0`, so `rank B₂ = 3`, not 4. Under F-E the four face terms span only 3 directions.
  Submodularity then gives a face gain at most `4 b_f`, and the cycle cannot enhance it.
  Pass = Lean: the explicit boundary vectors of the tetrahedron's faces sum to zero with
  orientation signs.
- **F3 (what reaching AME would need; comparison only).** From F1's caps, reaching
  `³H/²H = 3.813` and `⁴He/²H = 12.72` needs `b_f/b_e ≥ 0.81` and `≥ 1.68` respectively. So a
  single face must gain at least about 1.7 times a pair. This is a NECESSARY condition on a derived
  face weight, not a fit, and no weight is chosen.
- **F4 (corpus face weight).** Grep result, recorded before any proof: the corpus Bring cochain
  complex uses unit inner products (`bring54_cochain_complex_probe.py`, `bring_discrete_harmonics_probe.py`,
  `bring_map_hodge_probe.py`). A unit weight is a convention, not a derivation. Expectation: no
  derived 2-cell weight exists, so the verdict is OPEN-with-route; the route is a derived `W₂`.
