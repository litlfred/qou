# Preregistration addendum: TF with the cell-count closed fraction (written before any run)

Issue qou#12781. Scope (a), nothing wired, no scorecard row (rows stay with the strong-volume thread). Same evaluator, table, filter and scores as `edge_link_closure_probe.py` (PR 12667).

## Why
PR 12667's TF uses the dihedral-angle fraction φ_e = (t_e θ_tet + o_e θ_oct)/2π. Two exact facts, proved in Lean on this branch (`QOU/Nuclear/EdgeShareGluing.lean`):
1. **No-go for the angle fraction.** θ_tet/π = arccos(1/3)/π is irrational, so on every partly closed class (t1o0, t2o0, t2o1) φ_e is irrational, and a share whose q-exponent is c·φ_e with c ≠ 0 is not a rational function of any q^(1/N). Hecke/Markov trace values are, so the angle form has no trace derivation.
2. **Gluing.** If the edge weight is multiplicative over the cells around the edge (Turaev–Viro gluing), the log-share is affine in the cell counts, L = a + t·x + o·y, and closure fixes only 2x + 2y = b − a. Equal cell factors (x = y) give the cell-count fraction φ = k/4, k = t_e + o_e.

## Rules (no free parameter)
- **TF-C**: s_e = z_D^(1−k/4)·(1/2)^(k/4).
- **TF-CG**: s_e = z_D^(1−k/4)·(1/[2]_q)^(k/4) = q^(2−k/2)/[2]_q (mirror endpoint; half-integer framing per closed cell, in Z[q^(±1/2)][[2]_q^(−1)]).

## Bar (PR 12667's)
Weighted ≤ 2.24 %, light A ≤ 20 mean within 1 % of L1's 21.91 %, |⁴He| ≤ 28.7 %. Else scope-(a) negative.

## Predictions (written now)
k/4 exceeds the angle fraction on every partly closed class (t1o0 0.25 vs 0.196; t2o0 0.50 vs 0.392; t2o1 0.75 vs 0.696), so every partly closed edge moves toward the smaller closed value: both count rules bind less than their angle forms. TF-C: signed mean −25 to −12 MeV, weighted 2.15 to 2.6 %. TF-CG: below TF-C by 2 to 4 MeV signed, weighted 2.2 to 2.8 %. ⁴He: all four edge classes at A = 4 are t1o0, so the ⁴He binding drops below TF's 21.295 MeV for both. I expect TF-C to pass B1 narrowly or fail narrowly (coin flip) and TF-CG to fail B1.

## Addendum (written before the run): second base

At the binding thread's request, the same two count rules are also scored on its one-density + octahedral-cell + site-sum Coulomb base (`computations/probes/octahedral_cells/one_density_octahedral_row.py`, branch `claude/octahedral-row-tf-edges-1796627664`, 2542 nuclides), as the shift `strong(rule) − strong(S0)` in place of its TF shift. Its TF row: 4.77 % mean, 4.08 % weighted, signed by band +10.3 / 0.0 / −3.5 / −4.2 %. Prediction: both count rules bind less than TF there too, so the light band moves down from +10.3 % and the heavy bands move further negative; mean 4.6 to 5.6 %, TF-CG the worse of the two.
