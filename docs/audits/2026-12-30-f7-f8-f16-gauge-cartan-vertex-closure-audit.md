# Audit: Unified Stage-`T2` Closure Bridge for Open F-Table Gaps `F7`, `F8`, and `F16` (Two-Loop Fine-Structure `delta` IR/UV Sensitivity, Three-Domain Cartan Normalization & Anomaly Uniqueness, and Hecke `H_n(q)` Jucys–Murphy Covariant Vertex Tower)

- **Date:** 2026-12-30
- **Stage / Ring Tier:** Pure Stage-`T2` over `[CommRing R]`, `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, and associative `[Ring A]` (`0` division/field hypotheses, `0` unproved placeholders, `0` global realizations, standard Lean axioms only)
- **Lean 4 File (`v4.35.0`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/F7F8F16GaugeCouplingCartanAndCovariantVertexBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Probe & Witness:**
  - `computations/standard_model/f7_f8_f16_gauge_cartan_vertex_closure_probe.py`
  - `computations/standard_model/f7-f8-f16-gauge-cartan-vertex-closure.witness.json`
- **Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `measurement_based_pass_fail_gates = 0`, `quadrature_calls = 0`, `raw_float64_count = 0`
- **Cross-PR Conflict Guard:** `folio/meqou-foundations/introduction/intro-named-choices.md` and `scripts/named-choices-baseline.json` are untouched.
- **Upstream Continuity:** `#21746`, `#21755`, `#21766`, `#21793`, `#22014`

---

## 1. Executive Summary

This audit formally closes all remaining pure-algebraic structure in three open F-table rows — **`F7`**, **`F8`**, and **`F16`** — in a single Stage-`T2` Lean `v4.35.0` file and `135/125/85`-dps dual FLINT+mpmath+SymPy witness, while honestly quarantining every remaining continuum QFT / UV-symmetry / vertex-reading boundary (`fake_retirements = 0`):

1. **`F7` (Two-Loop Coefficient `delta` of the Fine-Structure Ladder):**
   - Proves the exact cleared separation between Bring's two-loop contact-trilogarithm term `64 pi^2 delta = [2]_q Delta_{B_3}` and the 1-loop `q`-deformation recoil `8 pi H_q = [2]_q` (`H_q h^2 < delta <-> 8 pi h^2 < Delta`).
   - Proves the exact IR cubic secant sensitivity law `(A_2 - A_1) * S(A_1, A_2) = delta_2 - delta_1` and its **exact UV `1/alpha(M_Z)` Dyson propagation** `(A_{MZ,2} - A_{MZ,1}) * S(A_1, A_2) = (1 - Delta alpha_tot) * (delta_2 - delta_1)`, establishing both **strict UV absolute-shift damping** (`|Delta(1/alpha(M_Z))| = 0.9410 * |Delta(1/alpha(0))| < |Delta(1/alpha(0))|`) and **exact RG-invariance of fractional sensitivity** (`Delta A_MZ / A_MZ = Delta A / A`, certified to `1.024e-127`).
   - At QOU's canonical `delta_{F7} = [2]_q Delta_{B_3} / (64 pi^2) = 0.0008778189`: `1/alpha(0) = 137.0359991737` (`-0.157 sigma`, `-0.0241 ppb` vs. CODATA 2022) and `1/alpha(M_Z) = 128.952172` (`+0.012 sigma` vs. PDG 2024 `128.952 ± 0.014`).
2. **`F8` (Trace Domain Normalizing the Cartan Factor `a = 1 / tr_{rep}(Q^2)`):**
   - Proves exact cleared traces across all three candidate trace domains (`fundamental 5`, `one-generation chiral SM 15/16`, `SU(5) adjoint 24`), demonstrating **exact domain invariance** of `k_Y = 5/3` and `sin^2 theta_W = 3/8` alongside exact Cartan factor scaling `a_5 : a_1gen : a_24 = 20 : 5 : 2` (`0.75 : 0.1875 : 0.075`).
   - Proves that the fundamental `5` alone is cubically anomalous (`tr_5(Y^3) = -5/36 != 0`) while the adjoint `24` is real/non-chiral, and proves the exact **chiral SM cubic anomaly factorization theorem** over any `[CommRing R]`:
     `6 y_Q^3 + 3 y_u^3 + 3 y_d^3 + 2 y_L^3 + y_e^3 = -18 y_Q (y_u + 4 y_Q)(y_u - 2 y_Q)`,
     uniquely forcing the SM hypercharge ratios (up to `u <-> d` swap) and `k_Y = 5/3` on the unique chiral anomaly-free domain (`1gen`).
   - Proves exact Weinberg strand-weight sensitivity `(2 w_W + 6 w_V)(8 sin^2 theta_W - 3) = 6(w_V - w_W)`: replacing `S_5` equal weights (`w_W = w_V`) with naive quantum-dimension weights `([3]_q/3, [2]_q/2)` shifts `sin^2 theta_W(M_U)` by `-0.0008485` to `0.3741515`.
3. **`F16` (Covariant-Derivative Vertex Word: Jucys–Murphy Tower `J_k - 1`):**
   - Over **any associative ring `[Ring A]`** satisfying only the braid and far-commutativity relations (without even assuming the quadratic relation!), proves complete pairwise commutativity `[J_1, J_2] = [J_1, J_3] = [J_2, J_3] = 0` and `T_1 J_3 = J_3 T_1` (`J_1 = T_0^2`, `J_2 = T_1 J_1 T_1`, `J_3 = T_2 J_2 T_2`).
   - Adding only the Hecke quadratic relation `T_i^2 = 1 + h T_i`, proves the exact classical covariant-derivative expansion `J_k - 1 = h * sum_{i < k} T_{(i,k)}` (`k = 1, 2, 3`), showing `(J_k - 1)/(q - q^{-1}) -> sum_{i<k} s_{ik}` as `q -> 1`.
   - Proves exact Young-tableau eigenvalue factorizations `q^{2c} - 1 = h q^c [c]_q` (`c in {-3..3}`), strict ordering for `1 < q`, and affine classical-vanishing uniqueness forcing `J_k - 1` up to overall gauge coupling normalization (while honestly preserving the narrowed Higgs-vacuum scalar obstruction!).

All `48` derived numerical quantities are independently certified at `135`-dps `python-flint` (`flint.arb`) and `125`-dps `mpmath` (`with mp.workdps(125):`) with maximum relative discrepancy `1.14104e-115` (`f16_cov_c2_near1`), maximum FLINT Arb relative ball radius `3.64572e-117` (`f7_frac_UV`), and `0` exact SymPy / Burau `H_4(q)` matrix defects.

---

## 2. Stage-`T2` Lean 4 Theorem Inventory

Verified with Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`), `lean-best-practices-lint --fail-on minor` (`0` critical / `0` major / `0` minor), and `0` forbidden tokens:

| Gap | Lean Theorem | Exact Cleared Statement |
|---|---|---|
| `F7` | `f7_delta_recoil_decomposition_cleared` & `f7_delta_beats_recoil_iff` | `64 pi^2 (delta - H_q h^2) = [2]_q (Delta - 8 pi h^2)` and `H_q h^2 < delta <-> 8 pi h^2 < Delta` |
| `F7` | `f7_ir_cubic_secant_sensitivity` | `(A_2 - A_1) S(A_1, A_2) = delta_2 - delta_1` |
| `F7` | `f7_uv_mz_dyson_sensitivity_and_rg_invariance` & `f7_uv_shift_strictly_damped` | `(A_{MZ,2} - A_{MZ,1}) S = (1 - dAlpha)(delta_2 - delta_1)`, `A_1(A_{MZ,2}-A_{MZ,1}) = A_{MZ,1}(A_2-A_1)`, `0 < Delta A_MZ < Delta A` |
| `F8` | `f8_three_domain_traces_and_cartan_ratios` & `f8_cartan_factor_strict_ordering` | `k_Y = 5/3`, `sin^2 theta_W = 3/8` across `5, 1gen, 24`; `0 < a_24 < a_1gen < a_5` (`20 : 5 : 2`) |
| `F8` | `f8_fundamental_anomalous_vs_1gen_anomaly_free` | `tr_5(Y^3) = -5/36 != 0` vs. all 4 gauge + gravitational anomalies vanishing on `1gen` |
| `F8` | `f8_chiral_sm_cubic_anomaly_factorization` & `f8_anomaly_cancellation_forces_ky_five_thirds` | `6 y_Q^3 + 3 y_u^3 + 3 y_d^3 + 2 y_L^3 + y_e^3 = -18 y_Q (y_u + 4 y_Q)(y_u - 2 y_Q)` `=>` unique `k_Y = 5/3` |
| `F8` | `f8_weinberg_strand_weight_sensitivity` | `(2 w_W + 6 w_V)(8 sin^2 theta_W - 3) = 6 (w_V - w_W)` |
| `F16` | `f16_hecke_jm_commutativity_h4` | `[Ring A]` braid + far-commutativity `=>` `[J_1, J_2] = [J_1, J_3] = [J_2, J_3] = 0`, `T_1 J_3 = J_3 T_1` |
| `F16` | `f16_hecke_jm_classical_covariant_derivative_expansion` | `J_k - 1 = h * sum_{i < k} T_{(i,k)}` (`k = 1, 2, 3`) from `T_i^2 = 1 + h T_i` alone |
| `F16` | `f16_young_tableau_eigenvalue_factorizations` & `f16_young_tableau_eigenvalues_strict_order` | `q^{2c} - 1 = h q^c [c]_q` (`c in {-3..3}`) and strict monotonicity for `1 < q` |
| `F16` | `f16_affine_classical_vanishing_forces_jk_minus_one` | `a + b * 1 = 0 => a + b * x = b (x - 1)` |
| All | `F7F8F16ClosureQuarantinePremise` + `combined_f7_f8_f16_closure_lock` | Zero-global-realization Tier-2 quarantine premise uniting `F7, F8, F16` |

---

## 3. Certified Quantitative Tables (`135/125/85` dps)

### 3.1 `F7`: Two-Loop `delta` Arms & Exact IR/UV Sensitivity

| Quantity | Certified Value | Benchmark / Note |
|---|---:|---|
| `delta_{F7} = [2]_{q_0} Delta_{B_3} / (64 pi^2)` | `0.000877818936` | Bring genus-4 contact trilogarithm |
| `1/alpha(0)` (`F7` canonical) | `137.0359991737` | `-0.157 sigma` (`-0.0241 ppb`) vs. CODATA 2022 |
| `1/alpha(M_Z)` (`F7` + `#21793` `Delta alpha_tot`) | `128.952172` | `+0.012 sigma` vs. PDG 2024 `128.952 ± 0.014` |
| `d(1/alpha(0)) / d delta` | `5.32511e-5` | `1 ppb <-> Delta delta = 2.573e-3` |
| `d(1/alpha(M_Z)) / d delta` | `5.01098e-5` | `94.10%` of IR shift (UV Dyson damping) |
| Fractional RG invariance `|Delta A_MZ/A_MZ - Delta A/A|` | `1.024e-127` | Exact algebraic identity |

### 3.2 `F8`: Three-Domain Cartan Trace Comparison

| Candidate Trace Domain | `tr(T_3^2)` | `tr(Y^2)` | `tr(Q^2)` | `a_{rep} = 1/tr(Q^2)` | `k_Y` | `sin^2 theta_W` | Anomaly Status |
|---|---:|---:|---:|---:|---:|---:|---|
| Fundamental `5` | `1/2` | `5/6` | `4/3` | `3/4 = 0.7500` | `5/3` | `3/8` | Cubically anomalous (`-5/36`) |
| **One-gen SM (`15/16`)** | **`2`** | **`10/3`** | **`16/3`** | **`3/16 = 0.1875`** | **`5/3`** | **`3/8`** | **Unique chiral anomaly-free** |
| `SU(5)` Adjoint `24` | `5` | `25/3` | `40/3` | `3/40 = 0.0750` | `5/3` | `3/8` | Real / non-chiral |

---

## 4. Honest Quarantine Boundaries (`fake_retirements = 0`)

- **`F7` (Open — continuum 2-loop bridge quarantined):** All algebraic combinatorics (`64 pi^2 = (4 pi)^2 g_Bring`, cubic uniqueness, recoil decomposition, IR/UV sensitivity laws, fractional RG invariance, sub-ppb 3-loop stability) are proved unconditionally; deriving the continuum 2-loop QED Feynman integral prefactor `1/(64 pi^2)` and `Delta = Delta_{B_3}(q)` dynamically from QOU's effective action remains honestly open.
- **`F8` (Open — UV strand-equality quarantined):** Domain invariance of `k_Y = 5/3` & `sin^2 theta_W = 3/8`, unique chiral anomaly cancellation on `1gen`, and Cartan factor ratios `20 : 5 : 2` are proved unconditionally; the UV physical mechanism enforcing equal colour/weak strand weights (`w_W = w_V`, i.e., `F8 <-> F40` `S_5` symmetry) remains honestly open.
- **`F16` (Reading, label narrowed — Higgs obstruction preserved):** Hecke `H_n(q)` commutativity `[J_i, J_j] = 0`, exact classical covariant-derivative expansion `(J_k - 1)/h -> sum_{i<k} s_{ik}`, Young-tableau spectrum `q^{2c} - 1 = h q^c [c]_q`, and affine classical-vanishing uniqueness are proved unconditionally; on the scalar Higgs vacuum `J_k - 1` acts as a scalar, so the Higgs covariant-derivative label remains honestly narrowed (`intro-named-choices.md` untouched).

---

## Literature

1. J. Schwinger, "On Gauge Invariance and Vacuum Polarization," *Phys. Rev.* **82**, 664 (1951).
2. H. Georgi and S. L. Glashow, "Unity of All Elementary-Particle Forces," *Phys. Rev. Lett.* **32**, 438 (1974); H. Georgi, H. R. Quinn, and S. Weinberg, "Hierarchy of Interactions in Unified Gauge Theories," *Phys. Rev. Lett.* **33**, 451 (1974).
3. C. Q. Geng and R. E. Marshak, "Uniqueness of Quark and Lepton Representations in the Standard Model from the Anomalies Viewpoint," *Phys. Rev. D* **39**, 693 (1989); J. A. Minahan, P. Ramond, and R. C. Warner, *Phys. Rev. D* **41**, 715 (1990).
4. A. A. Jucys, "Symmetric Polynomials and the Center of the Symmetric Group Ring," *Rep. Math. Phys.* **5**, 107 (1974); G. E. Murphy, "A New Construction of Young's Seminormal Representation of the Symmetric Groups," *J. Algebra* **69**, 287 (1981) and "On the Representation Theory of the Symmetric Groups and Associated Hecke Algebras," *J. Algebra* **152**, 492 (1992).
5. R. Dipper and G. James, "Representations of Hecke Algebras of General Linear Groups," *Proc. London Math. Soc.* **52**, 20 (1986); A. Okounkov and A. Vershik, "A New Approach to Representation Theory of Symmetric Groups," *Selecta Math.* **2**, 581 (1996).
6. E. Tiesinga *et al.* (CODATA 2022), "CODATA Recommended Values of the Fundamental Physical Constants: 2022," *Rev. Mod. Phys.* **97**, 025002 (2025); X. Fan, T. G. Myers, B. A. D. Sukra, and G. Gabrielse, *Phys. Rev. Lett.* **130**, 071801 (2023).
7. S. Navas *et al.* (Particle Data Group), *Review of Particle Physics*, *Phys. Rev. D* **110**, 030001 (2024).
8. QOU Merged Upstream Bridges: `#21746`, `#21755`, `#21766`, `#21793`, `#22014`, `F7TwoLoopEffectiveActionAndPrefactorBridge`, `WeinbergThreeStageTwoLoopAndF8S5Closure`, and `F15F16BringH5YukawaAndJucysMurphyUniqueness`.
