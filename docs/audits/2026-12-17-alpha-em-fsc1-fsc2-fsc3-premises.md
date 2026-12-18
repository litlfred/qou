# Unified Fine-Structure Constant (`Form C`) Ring-First Premise Reductions (`FSC-1`, `FSC-2`, `FSC-3`)

**Date:** 2026-12-17  
**Tracking Issue:** `#15381`  
**Calibration & Fitting Discipline:** Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`), operating strictly under the three-constant calibration triple `(Cal_e, Cal_q, Cal_pi)` with local ambient patch benchmark `q_0` (`q0Anchor = "proton"`, while `q(x) > 1` varies locally across spacetime patches).

---

## 1. Executive Summary & Ring-First Theorems Discharged

This audit records the pure ring-first Lean 4 formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` unproved goals, `0` custom axioms, `0` coordinate-matrix or module-category imports, `0` choice tactics, `0` division-ring binders, `0` analytic continuum imports) in:

- `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmTreeCurlS5PeriodAndDysonResummation.lean`

together with the 95/85-dps `mpmath` + `SymPy` witness producer and committed witness:

- `computations/standard_model/alpha_em_tree_curl_s5_period_dyson_resummation_probe.py`
- `computations/standard_model/alpha-em-tree-curl-s5-period-dyson-resummation.witness.json`

### 1.1 Section 1 (`FSC-1`): 2-Strand Rank-2 Cartan Selection of `T(2, 9)` & Unique Single-Curl Shift `s = 1`

1. **Genus-4 Torus-Knot Classification (`bring_genus_four_torus_knots_iff`):**
   Every normal-form torus-knot pair `(p, r)` (`2 <= p < r`, `gcd(p, r) = 1`) whose Seifert genus matches Bring's genus `g = 4` (`(p - 1)(r - 1) = 2 g = 8`) is uniquely either `(2, 9)` or `(3, 5)`.
2. **Constructive Rank-2 Doublet Wedge Obstruction (`rank2_doublet_wedge_obstruction`, `rank2_cartan_selects_T29_at_bring_genus_four`):**
   On the rank-2 fundamental weak/Cartan doublet `R x R` (`N46`), the alternating `SL_2` bilinear determinant `doubletDet2` evaluates to `1` at `p = 2` (`Nat.choose 2 2 = 1`), whereas for every `p >= 3`, constructive pigeonhole on `Fin p -> Bool` forces every basis tuple `fun k => doubletBasis (b k)` to repeat at least two among its first three strands, killing **every** alternating `p`-form on `(R x R)^p` (`Nat.choose 2 p = 0`). Imposing rank-2 fundamental doublet admissibility eliminates `T(3, 5)` and uniquely selects **`(p, r) = (2, 9)` (`N = r = 9`)**.
3. **Unique Single-Curl Exponent `s = 1` (`p9_bar_even_and_treeShift_mirror_law`, `treeShift_single_curl_ratio_iff_s_eq_one`):**
   Over any `[CommRing R]` with reciprocal pair `q * qi = 1`, the balanced parabolic dipole product `P_9(q, qi) = [9]_q [10]_q` is bar-even (`P_9(qi, q) = P_9(q, qi)`, `P_9(1, 1) = 90`), so the shifted tree candidate `treeShift(s, q, qi) = q^s [9]_q [10]_q` (`s in Z`) satisfies the exact mirror-ratio law
   $$T_s(q) = q^{2s} \, T_s(q^{-1}).$$
   Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`, strict positivity of `P_9(q, qi)` and strict monotonicity of `s |-> q^s` prove that **`s = 1` is the unique integer shift `s in Z`** whose particle-to-mirror ratio equals the single fundamental Hecke curl ratio `q / q^{-1} = q^2`.

### 1.2 Section 2 (`FSC-2`): `S_5 x Z_2` Hodge Irreducibility on `H^1(Sigma_4, R) = W_4 (+) W_4` & Schur Period-Share Theorem

1. **Division-Free Schur Uniqueness on `W_4 (+) W_4` (`s5_swap_invariant_bilin_on_w4`, `hodge_w4_plus_w4_s5_j_schur_uniqueness`, `hodge_w4_plus_w4_schur_ordered_ring`):**
   Modelling `H^1(Sigma_4, R) = W_4 (+) W_4` on `HodgeVec5 R x HodgeVec5 R` (`sum_{i=1}^5 x_i = 0`, `sum_{i=1}^5 y_i = 0`) with diagonal `S_5` coordinate transpositions and Hodge complex-structure exchange `J(x, y) = (y, -x)`:
   - Over **every** `[CommRing R]` without division or order assumptions, `2 * ((A_{00} - A_{01}) - (B_{00} - B_{01})) = 0`, `4 * (C_{00} - C_{01}) = 0` (cross-block coupling vanishes up to 4-torsion), and
     $$4 \, Q_{A,B,C}(x, y) = 4 \, (A_{00} - A_{01}) \left(\sum_{i=1}^5 x_i^2 + \sum_{i=1}^5 y_i^2\right).$$
   - Whenever `IsUnit (2 : R)` or `[IsStrictOrderedRing R]`, `B_{00} - B_{01} = A_{00} - A_{01}`, `C_{00} - C_{01} = 0`, and `Q_{A,B,C}(x, y) = (A_{00} - A_{01}) (|x|^2 + |y|^2)`.
2. **8-Handle Schur Period-Share Reduction (`BringHodgeLoopEquivariancePremise`, `bringHodge_schur_period_share_reduction`, `bringHodgeLoopEquivariance_satisfiable_and_refutable`):**
   Under the zero-instance equivariance carrier `BringHodgeLoopEquivariancePremise w mu_1 a_0` (certified both satisfiable and refutable over `Z`), all `b_1(Sigma_4) = 8` handle shares coincide (`w_{c,a} = w_{0,0}`, `8 * w_{0,0} = a_0`) and each 4-handle `W_4` channel carries `mu_1 = 4 * w_{0,0}`, proving **`2 * mu_1 = a_0`** (`mu_1 = a_0 / 2 = 1 / (8 pi)` when `a_0 = 1 / (4 pi)`).

### 1.3 Section 3 (`FSC-3`): All-Orders Geometric Dyson Ladder Resummation vs Two-Term Cut

1. **Exact Cleared Polynomial Defect (`dyson_resum_vs_trunc_exact_defect`):**
   Clearing denominators by `A^2 (A + h^2)` in the all-orders geometric Dyson equation `A = T_0 + H / (A + h^2) + c_2 / A^2` yields the quartic
   $$G_{\mathrm{resum}}(T_0, H, h^2, c_2; A) = (A^3 - T_0 A^2 - c_2)(A + h^2) - H A^2,$$
   while clearing denominators by `A^2` in the two-term geometric truncation `A = T_0 + H / A - H h^2 / A^2 + c_2 / A^2` yields the cubic
   $$F_{\mathrm{trunc}}(T_0, H, h^2, c_2; A) = A^3 - T_0 A^2 - H A + (H h^2 - c_2).$$
   Over every `[CommRing R]`, their polynomial defect is **identically constant in `A`**:
   $$G_{\mathrm{resum}}(A) - (A + h^2) \, F_{\mathrm{trunc}}(A) = -H \, (h^2)^2 = -H \, h^4,$$
   yielding the exact root-secant identity `(A_resum - A_trunc) * D(A_resum, A_trunc) = H h^4`.
2. **Strict Monotonicity & Sub-`10^{-10}` Window Bound (`g_resum_strictMono_above_125`, `dyson_resum_minus_trunc_sub_1e10_ring`, `dyson_resum_minus_trunc_rat_window`):**
   Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `dG_resum(A) >= 546624 > 0` for `A >= 125` (when `T_0 <= 155`, `h^2 >= 0`, `H <= 1`, `c_2 <= 1`), ensuring at most one root in `[125, infinity)`. Across the entire rational window `110 <= 100 * q <= 112` (split division-freely at `9 * q <= 10` vs `10 < 9 * q` with `q * P_9(q) >= 128` and `q * P_9(q) >= 137`), **`0 < A_resum - A_trunc`** and **`10^{10} * (A_resum - A_trunc) < 1`** (`A_resum - A_trunc < 10^{-10}`).

---

## 2. 85-dps Proton-Pinned Numerical Results (`q_0 = q_at(95)`)

Comparison against NIST CODATA 2022 (`qou_substrate.codata.codata("inverse fine-structure constant")`, `137.035999177 +- 0.000000021`):

| Quantity | Value at Local Ambient Benchmark `q_0` (first 36 digits shown; 85 dps in witness) | CODATA 2022 Offset (`ppb`) | CODATA 2022 Pull (`sigma`) |
| --- | --- | --- | --- |
| `q_0` (proton-pinned) | `1.10997858275138080759166909561076888` | — | — |
| `T_0 = q_0 [9]_{q_0}[10]_{q_0} + 8/(12 pi)` | `137.035415444371778089071283755604831` | — | — |
| `H = [2]_{q_0}/(8 pi)` | `0.080011044096110672518446019032665730` | — | — |
| `h^2 = (q_0 - q_0^{-1})^2` | `0.043706208532521989402019335677388310` | — | — |
| `c_2 = H (zeta(3) - Li_3(q_0^{-2}))/(8 pi)` | `0.000877818935976949070099788761123439` | — | — |
| `A_trunc` (root of `F_trunc = 0`) | `137.035999173695760684870828881654901` | `-0.024112199239` | `-0.1573447293` |
| `A_resum` (root of `G_resum = 0`) | `137.035999173755134075588982038351174` | `-0.023678930674` | `-0.1545174250` |
| **`A_resum - A_trunc` (all-orders tail)** | **`+5.937339071815315669627305951870e-11`** | **`+0.000433268565`** | **`+0.0028273043`** |

### Remaining Open Premises Isolated Honestly (`0` Premise Laundering)

1. **`BringHodgeLoopEquivariancePremise` (awaiting `08a2` Gauss–Manin keystone):** Once the `08a2` fermion-loop period functional on `H^1(Sigma_4)` is proved `S_5 x Z_2`-equivariant with total Betti trace `a_0 = 1/(4 pi)`, `bringHodge_schur_period_share_reduction` discharges `2 * mu_1 = a_0` (`mu_1 = 1/(8 pi)`) automatically without free constants.
2. **Two-Loop Bloch-`B_3` Period Identification (`FSC-4`):** Identifying the irreducible two-loop non-geometric diagram coefficient `c_2 = H (zeta(3) - Li_3(q^{-2})) / (8 pi)` from the hyperbolic volume / Bloch-group trilogarithm regulator on the Bring cusped complement remains tracked separately under `FSC-4`.

---

## 3. Literature Checked

1. **D. Rolfsen**, *Knots and Links*, Publish or Perish, Berkeley (1976), Ch. 7, §7.D — Seifert genus `(p - 1)(r - 1) / 2` of coprime torus knots `T(p, r)`.
2. **C. Kassel**, *Quantum Groups*, Graduate Texts in Mathematics **155**, Springer-Verlag, New York (1995), Ch. VII & XII — `U_q(sl_2)` fundamental representation tensor powers, quantum determinants, and ribbon twist / curl factors.
3. **W. Fulton and J. Harris**, *Representation Theory: A First Course*, Graduate Texts in Mathematics **129**, Springer-Verlag, New York (1991), §2.3 (Schur's Lemma) & §4.1 (irreducibility of the 4-dimensional standard representation `W_4` of `S_5`).
4. **W. L. Edge**, *Bring's curve*, Journal of the London Mathematical Society (2) **18** (1978), 539–545 — `S_5` automorphism action on Bring's genus-4 curve `Sigma_4` and its 8-dimensional first cohomology `H^1(Sigma_4) = W_4 (+) W_4`.
5. **F. J. Dyson**, *The S matrix in quantum electrodynamics*, Physical Review **75** (1949), 1736–1755 — geometric Dyson self-energy resummation `Pi / (1 - Pi)` of one-particle-irreducible vacuum-polarization insertions.
6. **P. J. Mohr, D. B. Newell, B. N. Taylor, and E. Tiesinga**, *CODATA recommended values of the fundamental physical constants: 2022*, Reviews of Modern Physics **97** (2025), 025002 — NIST CODATA 2022 inverse fine-structure constant `alpha^{-1} = 137.035999177(21)`.
