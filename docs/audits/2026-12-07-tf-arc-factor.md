# The per-cell factor q^(−1/2): conditional on link-locality (2026-12-07)

**Follow-up to:** qou#12781, PR 12827 · **Preregistration:** `computations/probes/edge_link_closure/PREREGISTRATION-arc-factor.md` (committed before the derivation) · **Lean:** `QOU/Nuclear/EdgeLinkArcFactor.lean` · **Scope (a).** Exact; nothing wired; no measured value.

## Literature first

- Turaev–Viro (Topology 31, 1992); Kirillov–Balsam (arXiv:1004.1533): an edge carries a weight from its own label only, w_j² in the interior and w_j on the boundary; gluing two boundary copies restores the interior weight.
- Coxeter, *Regular Polytopes* §4.7: the tet-oct honeycomb; every edge lies in two tetrahedra and two octahedra, alternating around it.
- Corpus: gluing and the trace no-go (PR 12827: `EdgeShareGluing.CellGluing`, `countForm_iff`; the survivor s = q^(2−k/2)/[2]_q); mirror endpoint 1/[2]_q (PR 12776); pivot KMS twist `lower_kms` (PR 12833): tr(K F X) = q⁻² tr(K X F).

## The open step

Gluing gives log s = a + t·x + o·y with 2x + 2y = b − a. The survivor needs x = y, a factor q^(−1/2) per closed cell when b − a = −2 log q.

## Routes (preregistered predictions in brackets)

1. **Honeycomb symmetry: does not give it** [predicted no; held]. An isometry fixing an edge maps cells to congruent cells, so tetrahedra to tetrahedra. The edge's site symmetry (mmm) never exchanges a tetrahedron with an octahedron.
2. **Turaev–Viro: does not give it** [predicted no; held]. TV weights an edge by its label, w_j on the boundary and w_j² in the interior, independent of how many cells surround it. That is the step rule TB (which failed the PR 12667 bar), not per-cell factors.
3. **Link-locality: gives it, as a Conditional** [predicted yes; held]. Class `EdgeLinkLocal L a x` (no instance): the log share depends only on which arcs of the edge's link (a 4-cycle) are present, additively, and is unchanged by rotating the cycle. Proved: every arc carries the same factor (`arcs_equal`); the share is affine in the number of present arcs, 4(L S − a) = |S|(L univ − a) (`count_form`). Multiplicatively, in an ordered commutative ring, a positive per-arc factor w with w⁴q² = 1 equals s⁻¹ for the positive square root s of q (`arc_factor_eq`): w = q^(−1/2) is forced, no other positive fourth root. With it, the open value q²·g goes to g on closure (`closed_is_mirror`), i.e. z_D → 1/[2]_q. Axioms propext, Classical.choice, Quot.sound; no `sorry`.
4. **Pivot / KMS: gives the full-turn ratio, not the split** [predicted; held]. The KMS twist of one full transport of the lowering vertex, q⁻², equals the closed/open ratio (1/[2]_q)/z_D = q⁻² exactly. This is a second reading of the mirror endpoint (closing the link = one full KMS turn). `lower_kms` concerns the whole turn and does not divide it into four, so it does not supply x = y.

## Verdict

The per-cell factor q^(−1/2) is **Conditional on link-locality** (one class, no instance), not Derived. Link-locality is the statement that the edge weight sees only the combinatorics of its link and forgets whether an arc is a tetrahedron or an octahedron. Neither the honeycomb's symmetry nor Turaev–Viro supplies it. Together with PR 12827 the chain is: gluing (Conditional) + link-locality (Conditional) + mirror endpoint (Conditional, PR 12776) ⇒ s = q^(2−k/2)/[2]_q, with each closed arc carrying q^(−1/2).

**What would discharge it:** a state sum on the edge's link in which the arc weight is a function of the arc alone (for example, one quarter of the pivot's modular flow, Ad K^(1/4), per arc); equivalently, a proof that the octahedral and tetrahedral cell amplitudes contribute the same factor to an edge they contain. Neither is in the corpus.

**Scores** are those of TF-CG in PR 12827 (production base 2.26 % weighted, misses the 2.24 % bar by 0.02; one-density octahedral base 5.09 % mean). Nothing new is scored here.
