# Results: Hecke self-braiding (H) and the exclusion slot (I1)

Preregistration: `PREREGISTRATION.md` (commit 1fd623bd1, pushed before any run). Exact sympy;
outputs `probe.out.txt`, `q4_general_block.out.txt`. No measured value.

| Q | Prediction | Outcome |
|---|---|---|
| Q1 H alone forces exclusion? | no (super Hecke) | **Confirmed.** Standard gl(1|1) and gl(2|1) are braid + Hecke + weight-preserving; the odd level has `R̂(v⊗v) = −q⁻¹ v⊗v`, so exclusion fails there. |
| Q2 L = 2 full family | even, super, degenerate | **Confirmed.** Invertible solutions: the standard family (a, b ∈ {q, −q⁻¹}, off-diagonal block `[[h, 1/s],[s, 0]]` or its mirror, seen in the Gröbner cross-check at q = 2) and the scalars `q·id`, `−q⁻¹·id`. |
| Q3 L = 2 with antisymmetric rank 1 | exclusion on both levels | **Confirmed.** Rank one forces a = b = q, the even standard braiding. |
| Q4 L = 3 with antisymmetric rank 3 | exclusion on every level | **Refuted in general.** True on the multiparameter (diagonal-type) family. But leaving the weight-2 block {v0v2, v1v1, v2v0} free (the only block where weight preservation allows mixing, since 0 + 2 = 1 + 1) and every other entry standard, a Gröbner solve at q = 2 finds a one-parameter family that holds at symbolic q: braid and Hecke exact, det = −q³, antisymmetric rank 3, and one −q⁻¹ eigenvector `−v0v2 − e q v1v1 + v2v0` with v1v1 coefficient `−e q ≠ 0` for e ≠ 0. The general 19-unknown L = 3 solve did not finish in 25 min (reported not run). |

## Verdict

H (with the even bi-rank that axiom 5 and N46 already give for V) derives exclusion on two levels,
which is the case of V itself and the idempotent half of N68. It does not derive I1 on three or
more levels: a weight-preserving Hecke symmetry of even rank can put the middle level `v1 ⊗ v1`
partly in the −q⁻¹ channel (a Cremmer–Gervais-type deformation inside the grading). What I1 needs
beyond H is that every `v_m ⊗ v_m` is a braiding eigenvector, which is I1 restated. So H does not
merge N68 and N20 into one premise. Adopted, H would derive the idempotent half of N68
(`HeckeSelfBraidingIndecomposable`) and would leave N20's exclusion clause as it is.
