# Audit Note: Non-Circular `F5` (Weinberg Period & Triplet Weight) + `N34/N64` (`F8` & `F14`) 5D Joint Volume & `A₄*` Bulk-Gap Structural Unification

**Date:** 2026-12-26  
**Branch:** `antigravity/fn-f5-n34-n64-noncircular-bridge`  
**Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/F5N34N64WeinbergVolumeBulkBridge.lean` (**12 pure Stage-`T2` theorems**)  
**Witness Probe:** `computations/standard_model/f5_n34_n64_weinberg_volume_bulk_probe.py`  
**Certified Witness:** `computations/standard_model/f5-n34-n64-weinberg-volume-bulk.witness.json` (`105/95/85-dps` dual `python-flint` `arb` vs independent `mpmath` + exact `SymPy`)  
**Policy Compliance:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `0` measurement-based assertions, isolated PDG 2024 / CODATA 2022 `comparison_boundary_experimental` provenance.  
**Cross-PR Conflict Guard:** Neither `scripts/named-choices-baseline.json` nor `folio/quantum-observable-universe/introduction/intro-named-choices.md` was modified in this PR.

---

## 1. Executive Summary & Crown-Jewel 5-Row Algebraic Lock

This bridge formally unifies five core electroweak/geometric N- and F-table rows — **`F5`**, **`F3`**, **`N34` (`F8`)**, and **`N64` (`F14`)** — over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` with zero `[Field]`, zero `Matrix`, zero `ℝ`/`ℂ`/`ℚ`, zero `Classical`, zero `grind`, and zero fitted parameters.

### Exact 5-Row Algebraic Lock (`Theorem 7`)

Let `q > 1` (`q * q⁻¹ = 1`), `h = q - q⁻¹`, `[2]_q = q + q⁻¹`, `[3]_q = q² + 1 + q⁻²`, `t_F = [2]_q² = 1 + [3]_q = 4 + h²`, `|Q| = q + q⁻¹ - 2`, `S_cell = q⁻³ (q - 1)²`, `a_e = h / [2]_q`, `w_0 = 1 / [2]_q²`, `w_1 = [3]_q / [2]_q²`, `r_inv = 16 h² / [2]_q²`, and `a_5 = 3/4 = 2 sin²θ_W^bare`:

$$4 (w_1 - a_5) = a_e^2 = w_1 - 3 w_0 = \frac{h^2}{[2]_q^2} = \frac{|Q|(|Q| + 4)}{[2]_q^2} = \frac{q^2 S_{\text{cell}} (q^2 S_{\text{cell}} + 4)}{[2]_q^2}$$

and simultaneously:

$$r_{\text{inv}} = 16 (w_1 - 3 w_0) = 16 a_e^2 = 64 (w_1 - a_5).$$

**Physical & structural meaning:**
- At the classical point `q = 1`, `F5`'s custodial Higgs Goldstone triplet weight `w_1(1) = 3/4` **coalesces identically** with `N34/F8`'s 5D joint-volume Cartan factor `a_5 = 2 sin²θ_W^bare = 3/4`.
- For every `q > 1`, the strict positive excess `w_1 - a_5 = a_e² / 4 > 0` is driven **purely** by `N64`'s bulk gap `|Q|` (equivalently `F14`'s gravity cell via one thermal step `q² S_cell = |Q|`) and locks directly to `F3`'s normalized doublet-mean ratio `r_inv = 64 (w_1 - a_5)`.
- Under `N34/F8` (`sin²θ_W^bare = 3/8`) + `F5` (`L = t_F`), the exact 1-loop bare-to-`M_Z` Weinberg shift decomposes without any circularity into:
  $$9 u_{\text{EM}} - 24 u_2 = 436 + 436 [2]_q^2 (w_1 - a_5) = 436 + 109 |Q|(|Q| + 4), \qquad w_0 (9 u_{\text{EM}} - 24 u_2) = 109.$$

---

## 2. Theorem-by-Theorem Certification Map

| # | Lean 4 Theorem (`F5N34N64WeinbergVolumeBulkBridge`) | Algebraic / Structural Result |
|---|---|---|
| 1 | `f5_f3_triplet_weight_and_ae_exact_unification` | Cleared `[CommRing R]` unification of `F5` (`t_F, a_e, w_0, w_1`), `F3` (`r_inv`), `N64` (`|Q|`), and `N32` deck parity (`q ↔ q⁻¹` fixes `t_F, |Q|, h²`, flips `h ↦ -h`). |
| 2 | `f5_f3_ordered_exact_cancellation_and_bounds` | Exact denominator-free cancellation (`w_0 + w_1 = 1`, `w_1 - 3 w_0 = a_e²`, `1 - 4 w_0 = a_e²`, `4 w_1 - 3 = a_e²`, `r_inv = 16 a_e²`) + strict bounds (`0 < 4 w_0 < 1`, `3 < 4 w_1 < 4`, `0 < a_e < 1`, `0 < r_inv < 16`). |
| 3 | `f5_bare_to_mz_weinberg_algebraic_structure` | Non-circular 1-loop bare-to-`M_Z` identities (`24 u_2 = 9 u_EM - 109 L`, `8 u_3 = 3 u_EM - 67 L`, `F18` triangle `115 u_1 - 333 u_2 + 218 u_3 = 0`, `L = t_F` decomposition, and two-stage LR `(1,1,0)` `571`-cleared inversion `571 L_UV = -(115 u_1 - 333 u_2 + 218 u_3)`). |
| 4 | `f5_four_d_partition_uniqueness_and_nogo_catalog` | Strict total order on all 5 four-dimensional `Rep(U_q(sl_2))` partitions (`4 < 2 + [2]_q < 2[2]_q < [2]_q² < [4]_q`), **non-circular uniqueness** of `(3,1)` under custodial `SO(3)_V` bosonic parity + non-trivial `q`-deformation, plus **3 explicit honest no-gos** (continuous `c`-family, Bring/Hecke/chiral/Hoefsmit exclusions, RG scale-law `κ ≠ 1` shift). |
| 5 | `n34_f8_5d_volume_cartan_and_branch2_equivalence` | Complete `N34/F8` 5D volume unification: `Λ⁵(V ⊕ W*) ≅ 1` forces `qd18 = 6`, `tr_5(Q²) = 4/3`, `4 a_5 = 3`, `8 sin²θ_W^bare = 3`, `a_5 = 2 sin²θ_W^bare`, exact `F8` equivalence `4 a = 3 ↔ s = 1`, Split-Levi Branch-2 ribbon lock `α⁵ q = 1 ∧ μ = α² ∧ θ_L⁵ = q⁶ ∧ 1 < θ_L`, and Fermi mixed quark-crossing degeneracy `λ_{+-} = λ_{-+} = -1 ↔ q_W = q_V`. |
| 6 | `n64_f14_bulk_gap_thermal_step_and_a4star_isotropy` | Complete `N64/F14` unification: `|Q| = (s - s⁻¹)²`, `q |Q| = (q - 1)²`, `h² = |Q|(|Q|+4)`, one-thermal-step `q² S_cell = |Q|` absorbing `F14`, `0 < S_cell < |Q| < h²`, deck asymmetry `S_cell(q⁻¹) - S_cell(q) = (q² - q⁻²)|Q| > 0`, and exact `A₄*` minimal-shell 2nd-moment `S₅` isotropy `∑ (5 v_a · k)² = 25 ‖k‖²` on `∑ k_a = 0`. |
| 7 | `f5_n34_n64_cross_sector_exact_master_lock` | Crown-jewel 5-row lock `4(w_1 - a_5) = a_e² = |Q|(|Q|+4)/[2]_q² = q² S_cell (q² S_cell + 4)/[2]_q²`, `r_inv = 64(w_1 - a_5)`, `a_5 < w_1`, and exact `9 u_EM - 24 u_2` decomposition. |
| 8 | `n34_n64_f5_three_independence_countermodels` | Explicit 3-way structural independence proof (`fake_retirements = 0`): `N34 ⊬ N64`, `N34 + N64 ⊬ F5`, and `N64 + F5 ⊬ N34` (`A_2 ⊕ A_2` Cartan countermodels break `4(w_1 - a) = a_e²` by exact `O(1)` defects `1` and `3/2`). |
| 9 | `f5_n34_n64_proton_pin_constructive_brackets` | Constructive rational brackets over `[IsStrictOrderedRing R]` at proton anchor `1109978 ≤ 10⁶ q_0 ≤ 1109979` for all 6 observables (`|Q|, S_cell, t_F, a_e, w_1 - a_5, r_inv`). |
| 10 | `f5_n34_n64_conditional_capstone` | `§3b-cond` master capstone over zero-instance premise carrier `F5N34N64UnifiedBridgePremise R`. |
| 11 | `nonvacuous_f5_n34_n64_int_classical` | Constructive `Int` non-vacuity at `q = 1` (`w_1(1) = a_5 = 3/4`). |
| 12 | `nonvacuous_f5_n34_n64_int_cleared_q2` | Constructive `Int` non-vacuity at deformed `q = 2` (`4 t_F = 25`, `25 w_1 = 21`, `25 w_0 = 4`, `100(w_1 - 3/4) = 9 = 25 a_e²`, `25 r_inv = 144`). |

---

## 3. Honest Closure vs. Remaining `§3b-cond` Premises (`fake_retirements = 0`)

### What IS Non-Circularly Derived & Unified
1. **Within `F5` (`c = 1` selection):** Across all 5 four-dimensional `Rep(U_q(sl_2))` representations, custodial `SO(3)_V` bosonic parity `(-1)^{2j} = +1` + non-trivial `q`-deformation (`4 < dim_q`) **uniquely forces** `(3,1) = V_0 ⊕ V_1 = V_{1/2} ⊗ V_{1/2}`, hence `t_F = [2]_q² = 4 + h²`, `w_1 = [3]_q / [2]_q²`, `w_0 = 1 / [2]_q²`, `a_e = h / [2]_q`, and `r_inv = 16 a_e² = 16 (w_1 - 3 w_0)`.
2. **Absorption of `F8` into `N34`:** `Λ⁵(V ⊕ W*) ≅ 1` forces `a_5 = 3/4 = 2 sin²θ_W^bare`, which is algebraically equivalent to `s = +1`, Split-Levi Branch-2 `θ_L⁵ = q⁶`, and Fermi mixed quark-crossing degeneracy `λ_{+-} = λ_{-+} = -1`.
3. **Absorption of `F14` into `N64`:** `S_cell = q⁻³ (q - 1)²` is locked to `|Q| = q + q⁻¹ - 2` by one thermal step `q² S_cell = |Q|`, while `A₄*` minimal-shell 2nd-moment isotropy holds identically on `∑ k_a = 0`.
4. **Exact 5-row algebraic lock (`F5 ↔ F3 ↔ N34/F8 ↔ N64/F14`):** `4(w_1 - a_5) = a_e² = |Q|(|Q|+4)/[2]_q²` and `r_inv = 64(w_1 - a_5)`.

### What Remains Honestly Open (3 Independent `§3b-cond` Operational Premises)
Theorem 8 proves via explicit algebraic countermodels that **no purely algebraic identity** can collapse the remaining three operational premises into one:
1. **`N34` operational premise:** Physical realization of Bring's 5D joint volume form `Λ⁵(V ⊕ W*) ≅ 1` (selecting `A_4` Cartan `a_5 = 3/4` over `A_2 ⊕ A_2` alternatives `a' = 1/2` or `a'' = 3/8`).
2. **`N64` operational premise:** Continuum bulk-gap realization `|Q| = q + q⁻¹ - 2` at `q > 1` on `A₄*` (excluding classical `q = 1` and rescaled `c |Q|` with `c ≠ 1`).
3. **`F5` operational premise:** Representation quantization of the 4D Higgs bidoublet (excluding arbitrary continuous `t_c = 4 + c h²`) together with the RG scale-identification law `L = t_F` (excluding `L = κ t_F` with `κ ≠ 1`).

Consequently, `F5N34N64UnifiedBridgePremise R` is declared with **zero global instances** (`§3b-cond`, `fake_retirements = 0`), preserving complete mathematical honesty while locking all five rows together with machine-checked precision.
