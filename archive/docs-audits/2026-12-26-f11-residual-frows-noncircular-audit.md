# Wave 3 Audit: Non-Circular `F11` (Yukawa–CKM–`N64` Cross-Sector Closure) & Complete Residual Active F-Row Sweep (`F18`, `F19` ↔ `F2` ↔ `N70`, `F21`)

**Date:** 2026-12-26  
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/F11YukawaCkmCrossSectorBridge.lean` (`QOU.StandardModel.F11YukawaCkmCrossSectorBridge`, 12 Stage-`T2` theorems, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 grind`, `0` global instances, `lean-best-practices-lint`: `0/0/0`)  
**Witness Probe:** `computations/standard_model/f11_yukawa_ckm_cross_sector_probe.py`  
**Witness Artifact:** `computations/standard_model/f11-yukawa-ckm-cross-sector.witness.json` (`105`-dps `python-flint` `arb` vs `95`-dps `mpmath` inside `with mp.workdps(95):`, `85`-dps serialized output, `27/27` exact `SymPy` Stage-`T2` checks, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `0` measurement-based pass/fail gates)

---

## 1. Executive Summary & Honest Discipline (`fake_retirements = 0`)

This Wave 3 bridge delivers a **non-circular** algebraic closure for `F11` (the `q`-deformed Georgi–Jarlskog bilinear factor `c_{10} = [3]_q^2`) and completes a systematic sweep of **every active/residual F-table row (`F1–F21`)** from `intro-named-choices.md`, certifying both exact uniqueness theorems and honest algebraic no-go obstructions without altering `scripts/named-choices-baseline.json` or `intro-named-choices.md`.

Key results:
1. **`F11` Non-Circular Bilinear Uniqueness (`Theorem 1`):** Over any strict ordered ring `K` with `p q = 1` and `1 < q`, among ALL normalized bilinear Georgi–Jarlskog combinations `B(a1, a2, a3) = a1 g^2 + a2 ḡ^2 + a3 g ḡ` (`a1 + a2 + a3 = 1`, `g = -q^4 [3]_q`, `ḡ = -p^4 [3]_q`):
   - `N32` deck-involution invariance (`q ↔ p`) has exact defect `(a1 - a2) c_{10} (q^8 - p^8)`, forcing `a1 = a2`;
   - Unit chiral framing-twist invariance (`g ↦ q g`, `ḡ ↦ p ḡ`) has exact defect `a1 c_{10} (q - p)(q^9 - p^9)`, forcing `a1 = 0`;
   - Together they **uniquely force `(a1, a2, a3) = (0, 0, 1)`** → `c_{10} = g ḡ = [3]_q^2` with **zero free parameters and zero mass-fit input**.
2. **All-6-Branch Strict Separation (`Theorem 2`):** Strictly separates `c_{10} = [3]_q^2` from `[2]_q^2` (`[3]_q - [2]_q = 1 + |Q|(|Q| + 3) > 1`), classical `SU(5)` `9` (`c_{10} - 9 = |Q|(|Q| + 4)([3]_q + 3) > 0`), linear `[3]_q`, mirror `ḡ^2`, arithmetic mean `(g^2 + ḡ^2)/2` (exact gap `c_{10}(q^4 - p^4)^2 > 0`), and raw bar-odd `g^2`:
   `0 < 2 ḡ^2 < 2 c_{10} < g^2 + ḡ^2 < 2 g^2`.
3. **Eight-Row Cross-Sector Unification (`Theorems 3–6`):** Proves the cleared `[CommRing]` locks tying `F11` simultaneously to `N5`, `F15`, `F16`, `F9`, `N64`, `N34`, and `F4`:
   - `F11 ↔ F15 ↔ N5`: `g^2 - ḡ^2 = [2]_q [3]_q Y_8 = c_{10} W_FG(8)`;
   - `F15 ↔ F11 ↔ F16 ↔ N64`: `Y_8^2 = c_{10}(q^2 + p^2)^2 (q^4 + p^4)^2 tr_{(2,1)}(J_2 - 1)` with `tr_{(2,1)}(J_2 - 1) = |Q|(|Q| + 4)`;
   - `F11 ↔ F4 ↔ N12`: `36(m_H^2 - m_Z^2) = v^2 (c_{10} - 9 g_EW^2) > 0` for `v ≠ 0, g_EW^2 ≤ 1`;
   - `F11 ↔ F9 ↔ N5`: Cabibbo–GST reciprocity lock `N_μ s_{d4} = [3]_q^4 N_e` (`81 < [3]_q^4` strictly above classical `SU(5)`), plus charm–lepton lock `N_τ y_c = N_μ y_t`;
   - `F16 ↔ N64 ↔ F9`: all four `H_5(q)` Jucys–Murphy axial increments `[k+1]_q - [k]_q` (`k = 1..4`) are exact positive polynomials in `|Q|` (`1 < inc_1 < inc_2 < inc_3 < inc_4`), coupled to `F9`'s Bring skew-Cayley step-determinant asymmetry `(a_d c_u)^2 > (a_u c_d)^2 ↔ a_d c_u > a_u c_d` (equal-step no-go: zero asymmetry when `a_d = a_u ∧ c_d = c_u`);
   - Sharp proton-pin enclosure (`Theorem 6`): `3.0437 < [3]_q < 3.0438` and `9.2641 < c_{10} < 9.2643`.
4. **Honest Residual F-Row Sweep (`Theorems 7–10`):**
   - **`F18` Circularity No-Go (`Theorem 7`):** For **every** target `N_H^*`, `v(N_H^*) = (-5 N_H^* - 110, 3 N_H^* + 330, 2 N_H^* - 220)` annihilates `(1,1,1)` and evaluates to `1320(N_H - N_H^*)` on `B(N_g, N_H)`, proving the old `T(B) = -1320(N_H - 1)` proof was circular by construction, while the non-circular Weinberg ratio `(220 - 2 N_H)/(110 + 5 N_H)` strictly separates every `N_H < N_H'`.
   - **`F19` ↔ `F2` ↔ `N70` Sweedler Geometric-Mean, Odd-`k_R` Parity No-Go & Maximal Even Pole-Safe Rung (`Theorems 8–9`):** `s^2 = q^2 |Q|(|Q| + 4)`, `M_{4C}^2 = M_Z M_R ↔ 2 k_{4C} = k_R` (no odd `k_R` solution), `256 s^4 < 1` on `1 < q ≤ 1110/1000` (`> 256×` `K_L → μ e` suppression excluding `k_{4C} = 6`), and `0 < D_{14}(q)` vs `D_{16}(q) < 0` on `1109 ≤ 1000 q ≤ 1110` (locking `k_R = 14`, `k_{4C} = 7`).
   - **`F21` Hyperbolic & Nakayama Exclusion (`Theorem 10`):** `(q - p)^2 = |Q|(|Q| + 4) > 0` (excluding elliptic `A^2 = -1`) and `q^2 ≠ p^2` on real `q > 1`.

---

## 2. Complete Residual Active F-Row Sweep (`F1–F21`)

| Row | Status in `intro-named-choices.md` | Wave 1 / 2 / 3 Non-Circular Lean Bridge | Honest Remaining `§3b-cond` Premise (`fake_retirements = 0`) |
|---|---|---|---|
| **F1** | Open / Selected | Covered via electroweak / `F4`–`N12` bridges | Gauge-mixing / radiative matching |
| **F2** | Narrowed (`k_R = 14`) | `F2F6SeesawCeilingAndMultipletUniquenessBridge` (W2) + **Theorems 8–9** (W3) | Pati–Salam geometric-mean `M_{4C}^2 = M_Z M_R` + pole-safe rung premise |
| **F3** | Open / Narrowed | `F3F9F10FlavorMixingAndOctantObstructionBridge` (W2) | Non-circular octant & Majorana phase selection |
| **F4** | Narrowed (`72 λ_Pl = c_{10}`) | `NTableCrossRowEquivalences` + **Theorem 3** (W3) | Custodial Plancherel quartic normalization |
| **F5** | Retired (Derived) | Custodial bidoublet & exterior count (`F18` W2) | None (retired cleanly) |
| **F6** | Narrowed | `F2F6SeesawCeilingAndMultipletUniquenessBridge` (W2) | Multiplet / neutrino ceiling operational premise |
| **F7** | Narrowed | `F7N70TwoLoopDeltaAndSelbergContactBridge` (W2) | Two-loop `Δ` / Selberg contact finite matching |
| **F8** | Retired (Merged into `N34`) | `N34` colour dimension `[3]_q` + **Theorem 2** (W3) | Merged into `N34` |
| **F9** | Open / Narrowed (CKM) | `F3F9F10FlavorMixingAndOctantObstructionBridge` (W2) + **Theorems 4–5** (W3) | Bring skew-Cayley step-ratio derivation (`a_d c_u > a_u c_d`) |
| **F10** | Open / Narrowed (PMNS) | `F3F9F10FlavorMixingAndOctantObstructionBridge` (W2) | PMNS atmospheric octant & CP phase derivation |
| **F11** | Retired (Derived, cond. Premise B) | `F11PremiseBBarEvenYukawaBridge` + **Theorems 1–6, 12** (W3) | **Honest `§3b-cond`:** Premise B (`M†M = (g ḡ) I_2`) + Premise A (`y_e > 0`) |
| **F12** | Retired (Merged into `N26`+`N23`) | Merged into `N26` + `N23` | None (merged cleanly) |
| **F13** | Retired (Derived from `N64`/`N26`/`N34`) | Derived from `N64`/`N26`/`N34` | None (derived cleanly) |
| **F14** | Retired (Merged into `N64`) | Merged into `N64` | None (merged cleanly) |
| **F15** | Reading (Algebra complete) | `NTableCrossRowEquivalences` + **Theorem 3** (W3) | Chirality-sandwich amplitude `Y_8` is not a direct mass term under Premise B |
| **F16** | Reading (Algebra complete) | **Theorems 3 & 5** (W3) | `H_5(q)` Jucys–Murphy algebra acts as scalar on Higgs vacuum; axial increments proved in `|Q|` |
| **F17** | Unused | N/A | Unused row |
| **F18** | Open (Old triangle refuted `#19344`) | `F18NonCircularFlatEftSelectionBridge` (W2) + **Theorem 7** (W3) | **Honest OPEN:** dynamical `H_2` decoupling & curved `ξ R |H|^2` matching |
| **F19** | Narrowed (`k_{4C} = 7`) | **Theorems 8–9, 12** (W3) | **Honest `§3b-cond`:** Pati–Salam geometric-mean `M_{4C}^2 = M_Z M_R` |
| **F20** | Narrowed | `F20BorromeanNucleonMomentsAndNeutronLifetimeBridge` (W2) | Non-perturbative hadronic matrix elements |
| **F21** | Retired (Excluded on real `q > 1`) | **Theorem 10** (W3) | None (excluded algebraically on real `q > 1`) |

*(Rows `F22–F30` are cosmological / gravity rows already addressed separately, including `F27` in merged PR `#19652`; zero new `F22–F30` tags are introduced here.)*

---

## 3. Theorem Inventory (`QOU.StandardModel.F11YukawaCkmCrossSectorBridge`)

1. `f11_bilinear_noncircular_uniqueness` — `N32` deck-evenness + chiral framing-twist invariance uniquely force `(a1, a2, a3) = (0, 0, 1)` → `c_{10} = [3]_q^2`.
2. `f11_candidate_branches_strict_separation` — Strict algebraic separation of `c_{10}` against all 6 competing branches (`[2]_q^2`, `9`, `[3]_q`, `ḡ^2`, `(g^2 + ḡ^2)/2`, `g^2`).
3. `f11_n5_f15_f16_n64_n34_f4_cross_sector_lock` — Cleared locks connecting `F11` to `N5` (`W_FG(8)`), `F15` (`Y_8`), `F16` (`tr_{(2,1)}(J_2 - 1)`), `N64` (`|Q|`), `N34` (`[3]_q`), and `F4` (`m_H^2 > m_Z^2`).
4. `f11_f9_n5_cabibbo_gst_and_charm_lepton_lock` — `F11`–`F9`–`N5` Cabibbo–GST reciprocity `N_μ s_{d4} = [3]_q^4 N_e` (`81 < [3]_q^4`) and charm–lepton lock `N_τ y_c = N_μ y_t`.
5. `f9_f16_n64_jucys_murphy_skew_cayley_bridge` — Four `F16` `H_5(q)` Jucys–Murphy axial increments as strictly ordered positive polynomials in `|Q|` + `F9` Bring skew-Cayley step-determinant equivalence & equal-step no-go.
6. `f11_q0_sharp_rational_enclosure` — Division-free proton-pin enclosure `3.0437 < [3]_q < 3.0438` and `9.2641 < c_{10} < 9.2643`.
7. `f18_triangle_circularity_nogo_and_noncircular_ratio` — Universal `F18` circularity no-go (`v(N_H^*) · B(N_g, N_H) = 1320(N_H - N_H^*)`) + strict monotonicity of the non-circular Weinberg ratio.
8. `f19_f2_n70_sweedler_geometric_mean_and_parity_nogo` — `s^2 = q^2 |Q|(|Q| + 4)`, `M_{4C}^2 = M_Z M_R ↔ 2 k_{4C} = k_R`, odd-`k_R` parity no-go, and `256 s^4 < 1`.
9. `f19_n70_maximal_even_pole_safe_rung` — `0 < D_{14}(q)` and `D_{16}(q) < 0` on `1109 ≤ 1000 q ≤ 1110`, locking `k_R = 14` (`k_{4C} = 7`).
10. `f21_second_higgs_hyperbolic_and_nakayama_exclusion` — `A^2 = |Q|(|Q| + 4) > 0` (excluding `A^2 = -1`) and `q^2 ≠ p^2`.
11. `nonvacuity_witnesses_int` — Concrete `ℤ` non-vacuity checks via `decide`.
12. `f11_yukawa_ckm_and_residual_frows_capstone` — Master Stage-`T2` capstone under zero-instance `§3b-cond` structure `F11AndResidualFRowsPremise`.
