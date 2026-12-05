# Preregistration: edge share s(t) by triangle count t (committed before the rule run)

Question: which structure gives the share s of an edge's pair energy as a function of t, the number of triangles through the edge (targets, diagnostics only: ~0.98 lone, ~0.90 t=1, ~0.61 bulk)?

Setup: PR 12115 evaluator, production edges and cells, strong + cells - Coulomb vs AME2020, no shell term (as PR 12136). q0 proton pin. 0 fitted parameters.

Already measured before this file (diag.py, post hoc, N=Z sample, uniform share s* that reproduces AME): s* = 0.976 (2H), 0.898 (3H), 1.14 (4He), 0.477 (6Li), 0.81, 0.78, 0.71, 0.64, 0.63, 0.614, 0.614, 0.616 (A=8..40), 0.643 (48Ca), 0.617 (56Fe). Edges in the complexes have t in 0..4, mean t 2.2 at A=6 rising to 3.1 at A=40. So the bulk sits on t = 2..4, not on t = 4 alone, which makes s(4)=z_D with a monotone rule over-bind.

Rules (edge-local, each declared now):
- R0 s = 1/2 (production). R1 s = z_D. R4 s = min(1, 2/t) (reference only; withdrawn in PR 12136).
- E1 s = z_D^(t/4): one Markov step per triangle, saturating at the maximum t seen (4).
- E2 s = 1 - (1 - z_D) t/4: linear interpolation, same saturation.
- E3 s = z_D^max(0, t-2): up to two triangles through an edge lie in one fused cell and cost nothing; each further triangle adds one Markov step. E3 is post-hoc-SELECTED from the s* column above (mean exponent ~ t-2 for t in 2..3), so it is judged on the HOLDOUT only: every nucleus with Z != N, 2 <= A <= 40, B/A >= 5 MeV (the N=Z nuclei above were the sample it was read from).

Criteria, declared before running:
 C1 light: 2H, 3H, 4He each within 10 % of AME.
 C2 holdout (E3) / paired population (E1, E2, R1): wins vs R0 >= 60 % and |median signed error| <= 5 %.
 C3 per-A medians: no A band (A=8..40) with |median signed| > 10 %.
Trials: 5 rules x 3 criteria = 15 checks; look-elsewhere noted (E3 chosen after seeing 14 values of s*). Success on C2 for E3 is evidence of shape only and is NOT wired.
