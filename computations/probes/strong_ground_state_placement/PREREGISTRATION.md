# Preregistration: proton placement as the strong ground state

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired, production unchanged. Committed before any number was computed.

## Question
On the best site-sum base (one density + octahedra + TF edges, `one_density_octahedral_row.py`, 4.77 % mean on 2542 nuclides, signed by band +10.3 / 0.0 / −3.5 / −4.2 %), protons sit on a fixed list `p_pref` (the even-z planes of the FCC ball, L1_0 order) filled in radial order. The strong count (mixed edges at b, like edges at b·w_like, mixed triangles, 2p2n tetrahedra, 2p2n hinges) depends on that placement, and the β thread found the per-conversion strong step grows like |N − Z| (PR 12867). Coulomb on this base is the site sum Z(Z−1)S(A)/(A(A−1)), which does not depend on placement.

Owner ruling 2026-12-04 (reading-3 ILP): the selected configuration is the ground state. Applied here: **the placement is the one that maximises the strong count at fixed Z** (Coulomb is placement-independent on this base, so this is also the minimum of the energy). No parameter enters: every weight is the existing row's.

## Method
* Evaluator: `strong(z, n, var="TF")` from `computations/probes/edge_link_closure/edge_link_closure_probe.py`, re-implemented for an arbitrary placement; check 0 reproduces `P.strong` to 1e-20 relative at the `p_pref` placement for A = 4, 16, 56, 208.
* Search: start from the `p_pref` placement; repeated proton–neutron swaps chosen by vectorised single-flip gains (edges, triangles, tetrahedra), each accepted only if the exact full strong count (hinges included) rises; stop when no ranked candidate improves. Search in float64, final placement re-scored in mpmath at the row's precision. The result is a local maximum, so B_gs ≥ B_row for every nuclide by construction.
* Row: B = strong_gs + oct(OV-any) − E_C(site sum) + shell.delta_b(z, n, ·), exactly as the TF+octahedra row with only the placement changed.

## Predictions (written before running)
* P1: N = Z nuclides with A ≤ 40 move by less than 0.5 % (L1_0 is already near the strong maximum there).
* P2: for N > Z the gain grows with N − Z (protons spread into the neutron skin gain mixed edges and triangles).
* P3: the heavy band (A ≥ 151) signed mean moves from −4.2 % toward zero by at least 1 point.
* P4: the light band (A ≤ 16) over-binding does not improve (it can only grow, since B_gs ≥ B_row).
* P5: charge symmetry: |strong_gs(Z, N) − strong_gs(N, Z)| / strong_gs < 0.5 % on the 50 mirror-paired nuclides where both exist in the ball list (the strong rules are p ↔ n symmetric, so a global maximum is symmetric; a larger gap measures search quality).

## Bars
* **Pass** if mean |error| < 4.77 % and |heavy signed mean| < 2 %.
* **Partial** if heavy improves by ≥ 1 point but the mean does not drop.
* **Fail** otherwise. A fail is reported as scope (a): this placement rule alone does not close the shortfall.

## Also reported
Per-band signed means, weighted error, the residual projection on (A, A^{2/3}, (N−Z)²/A, Z(Z−1)/A^{1/3}) as a diagnostic only (a fit, never a candidate rule), the per-conversion strong step S(Z+1, N−1) − S(Z, N) along isobars A = 40, 100, 208 for both placements, and 4He (unchanged by construction: K4 has one placement class at Z = 2).

## Amendment 1 (13:45Z, before any number): S_A-average arm
At the β thread's request (PR 12867, route C), one more arm on the same base: the strong count averaged over all placements of Z protons on the A sites (exact hypergeometric probabilities: mixed edge 2ZN/A^(2); mixed triangle 3[ZN^(2) + Z^(2)N]/A^(3); 2p2n tetrahedron 6Z^(2)N^(2)/A^(4); 2p2n hinge [Z^(4)N^(2) + 8Z^(3)N^(3) + Z^(2)N^(4)]/A^(6), x^(k) the falling factorial), each edge keeping its TF share. No search.
* P6: the average lies below the p_pref placement for every nuclide with A ≥ 8 (L1_0 has more 2p2n tetrahedra than a random placement), so its heavy signed mean is more negative than −4.2 % and its mean |error| is above 4.77 %.
* The table reports all three placements (p_pref, S_A average, ground state) on the same base, and the per-conversion strong step of each along isobars A = 40, 100, 208.
