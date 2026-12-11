# Preregistration: a cell-level principle for the edge-share exponent (written before any per-edge number was computed)

Thread 2026-12-06 (coordinator relay). Goal: find a rule for the bond share s in B = s*E_edge + cells - Coulomb + shell - ladder
that uses only cell structure of the contact complex (per-edge triangle count t_e, tetrahedra through the edge m_e) and z_D, with no
braid word and no graph sum, and that reproduces the production row binding_pauli_ladder_edge_share (z_D^(n_t/n_e), weighted 1.98 %, mean 3.43 %).
Scope (a), nothing wired. No empirical input in any rule. Population: the 2542 nuclides of PR 12236 (rows_cache.json), 30 dps mpmath, ladder as in
ladder_plus_edge_share (arm LE). Baseline arm N3 is recomputed by this script and must reproduce 3.43 / 1.98.

## Literature (first)
/mnt/project-files/yd-rmatrix-lit/graph-sum-alternatives.md: Kikuchi/region-graph counting numbers c_R = 1 - sum_{R' > R} c_R' (Yedidia-Freeman-Weiss 2005),
junction-tree factorisation prod p_C / prod p_S (Lauritzen 1996, not read), no standard principle gives 1/2 in the bulk with triangle dependence.

## Candidates (declared; bulk values computed analytically from FCC: t_e = 4, m_e = 4)
- A  "triangle step shared by its three edges": each triangle carries one Markov step z_D (the 12242 assumption, NOT derived here), divided equally
     among its three edges. Per edge x_e = t_e/3, s_e = z_D^(t_e/3). Bulk 4/3 -> s = 0.52. Identity to be checked: sum_e x_e = n_t, so the
     mean exponent is n_t/n_e, i.e. N3 is the global-mean form of A.
- B  Kikuchi counting numbers on triangle + tetrahedron regions (c_tet = 1, c_T = 1 - m_T). Identity: sum of c over regions = n_t - 3 n_tet = M4 of 12242.
     Per edge x_e = t_e/3 - m_e/2 (a tet's step shared over its 6 edges, c_tet=+1 on top of the face steps with c_T). Bulk 4/3 - 2 < 0, so s > 1: predicted to over-bind.
- C  Euler characteristic of the edge link: Kikuchi count of the edge region is c_e = 1 - chi(Lk e) = 1 - t_e + m_e (identity, derived by hand). An interior edge in a
     3-manifold has circle link, chi = 0, c_e = 1, so no exponent built from chi(Lk e) can vary in the bulk: analytic negative, no table.
- D  Junction-tree diagnostic (not a scoring rule): chordality of the contact graph per A. Hypothesis from the lit note: N3 is exact for 2-trees
     (n_t/n_e -> 1/2) and degrades where the graph is non-chordal. Report chordal fraction vs A and the correlation of the N3 error with it.

## Criteria (all must hold to call a candidate a cell-level principle for the exponent)
C1 Derivation: rule uses only cell counts and z_D, no constant fitted to any binding energy; the step "one Markov step per triangle" is declared as assumption.
C2 Bulk: analytic bulk share within [0.45, 0.65].
C3 Light: mean |error| over the 15 nuclides A<=8 (arm LE) strictly lower than the N3 value computed by the same script.
C4 Whole table: arm LE mean <= 3.43 % and weighted <= 1.98 % (within 0.05 points), with at least one strictly lower.

## Predictions
A: C1 yes, C2 yes (0.52), identical to N3 on every nucleus whose edges all have equal t_e (2H, 3H? no: 3H has one triangle, t_e = 1 for all 3 edges: identical;
   4He t_e = 2 for all 6: identical); differs only on mixed-t complexes, by Jensen (convex) A gives a share >= N3. Predict |difference in mean| < 0.5 points, so C3 and C4
   fail (not strictly lower by a meaningful margin) unless Jensen helps; expected verdict: reproduces N3, adds no accuracy, derives no exponent.
B: C2 fails (s > 1 in the bulk), predicted to over-bind heavy nuclei.
C: analytic fail of C2.
D: chordal fraction falls with A (exact on A <= 4 trees of triangles), N3 error correlates with non-chordality only weakly (no claim stronger than that is pre-registered).
Derivation status of any passing candidate: still conditional on the one-Markov-step-per-triangle assumption; nothing becomes Derived.
