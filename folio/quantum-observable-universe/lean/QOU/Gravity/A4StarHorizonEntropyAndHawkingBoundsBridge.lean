/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Discrete `A_4^*` Horizon Entropy, Bekenstein–Hawking Matching, Kerr–Newman Smarr / First Law, & Hawking Merger / Graybody Bounds

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`;
zero placeholders, zero custom axioms, field-free, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`,
zero `Classical`, zero global instances, zero measured numerical literals) algebraic formalization
extending the 4D `A_4^*` Voronoi permutohedron `Π_4` 2-face geometry (`#21872`) and generic
gravity pullback (`#21825`) to discrete black-hole horizon thermodynamics:

1. **Section 1 — Exact `A_4^*` Voronoi 2-Face Horizon Patch Areas, Microstate Entropy Matching,
   & Logarithmic-Correction Rank Split:**
   - Uses the exact two-orbit Voronoi 2-face areas (`25 A_I^* = 3 √3 a^2` on regular hexagons,
     `25 A_II^* = 2 a^2` on squares; `2 : 3` bulk orbit ratio) to prove exact patch area
     `25 (2 A_I^* + 3 A_II^*) = 6 (1 + √3) a^2`, squared area ratio `4 (A_I^*)^2 = 27 (A_II^*)^2`,
     exact cleared Bekenstein–Hawking matching `100 l_Pl^2 (2 s_I + 3 s_II) = 6 (1 + √3) a^2`,
     cleared Barbero–Immirzi matching `s_j = π γ root_cas`, and the exact `SU(2)` vs `U(1)`
     logarithmic area-correction rank split (`-3/2` vs `-1/2`, difference `-1`).
2. **Section 2 — Full Kerr–Newman Christodoulou–Ruffini Formula, Cleared Smarr Identity, &
   Exact Variational First Law:**
   - Proves `(4 M_irr^2 + Q_e^2)^2 + 4 J^2 = 16 M_irr^2 M^2` directly from the outer-horizon
     quadratic `r_+^2 - 2 M r_+ + a^2 + Q_e^2 = 0` over any `[CommRing R]`.
   - Proves the exact cleared Kerr–Newman Smarr law `R_s2 (κ R_s2 + 2 Ω_H J + Φ_H Q_e) = R_s2 M`
     and the exact cleared variational First Law `2 M R_s2 (δM - Ω_H δJ - Φ_H δQ_e) = M R_s2 κ δR_s2`
     from the linearized Christodoulou–Ruffini constraint without calculus.
3. **Section 3 — Hawking Area-Theorem Binary Merger Efficiency Ceiling (`η_GW ≤ 1 - 1/√2`) &
   Spinning Kerr Merger Generalization:**
   - Proves over any `[LinearOrder R] [IsStrictOrderedRing R]` that `M_1^2 + M_2^2 ≤ M_f^2`
     forces `1 ≤ 2 (1 - η_GW)^2` (and strictly `10 η_GW < 3`) for ALL unequal-mass Schwarzschild
     mergers (`M_1, M_2 > 0`), with exact saturation `2 (1 - η_GW)^2 = 1` at equal mass, plus
     the exact Kerr-spin merger area equivalence.
4. **Section 4 — Kerr Hawking Temperature Suppression & Photon-Sphere Geometric-Optics Graybody
   Cross-Section:**
   - Proves `0 ≤ T_K ≤ T_H`, extremal vanishing `T_K = 0 ↔ s = 0`, Schwarzschild saturation
     `T_K = T_H ↔ s = 1`, and exact photon-sphere graybody ratios `16 σ_geo = 27 A_H` and
     `4 A_eff = 27 A_H`.
5. **Section 5 — `SU_q(2)` Quantum-Dimension Area-Eigenvalue Lift (`[2]_q, [3]_q`):**
   - Proves `3 < [2]_q^2 - 1`, `8 < [3]_q^2 - 1`, and `8 ([2]_q^2 - 1) < 3 ([3]_q^2 - 1)` for all
     `1 < q` (`q * qi = 1`).
6. **Section 6 — Bundled `A4StarHorizonThermoBridge` Structure & Non-Vacuous `ℤ` Witness.**
-/

namespace QOU.Gravity.A4StarHorizonEntropyAndHawkingBoundsBridge

/-! ## Section 1: Exact `A_4^*` Voronoi 2-Face Horizon Patch & Bekenstein–Hawking Matching -/

section A4StarHorizonRing

variable {R : Type*} [CommRing R]

/-- **Theorem 1.1 (Exact `A_4^*` Voronoi 2-Face Patch Area, `4 (A_I^*)^2 = 27 (A_II^*)^2`, &
Cleared Bekenstein–Hawking Matching):**
Over any `[CommRing R]` with `s3^2 = 3`, given the two Voronoi 2-face areas
(`25 * A_I_star = 3 * s3 * a^2` on hexagons, `25 * A_II_star = 2 * a^2` on squares):
1. Exact `2 : 3` bulk-orbit patch area: `25 * (2 * A_I_star + 3 * A_II_star) = 6 * (1 + s3) * a^2`;
2. Exact squared area ratio: `625 * (4 * A_I_star^2) = 625 * (27 * A_II_star^2)`;
3. Under Bekenstein–Hawking matching `4 * l_Pl^2 * (2 * s_I + 3 * s_II) = 2 * A_I_star + 3 * A_II_star`,
   the cleared lattice-to-Planck length lock `100 * l_Pl^2 * (2 * s_I + 3 * s_II) = 6 * (1 + s3) * a^2`
   holds identically;
4. Exact logarithmic-correction gauge-rank split (`2 * c_SU2 = -3`, `2 * c_U1 = -1`):
   `2 * (c_SU2 - c_U1) = -2`. -/
theorem a4star_voronoi_horizon_patch_and_bh_matching
    (a s3 A_I_star A_II_star l_Pl s_I s_II c_SU2 c_U1 : R)
    (hs3 : s3 ^ 2 = 3)
    (h_AIs : 25 * A_I_star = 3 * s3 * a ^ 2)
    (h_AIIs : 25 * A_II_star = 2 * a ^ 2)
    (h_bh : 4 * l_Pl ^ 2 * (2 * s_I + 3 * s_II) = 2 * A_I_star + 3 * A_II_star)
    (h_su2 : 2 * c_SU2 = -3)
    (h_u1 : 2 * c_U1 = -1) :
    25 * (2 * A_I_star + 3 * A_II_star) = 6 * (1 + s3) * a ^ 2 ∧
    625 * (4 * A_I_star ^ 2) = 625 * (27 * A_II_star ^ 2) ∧
    100 * l_Pl ^ 2 * (2 * s_I + 3 * s_II) = 6 * (1 + s3) * a ^ 2 ∧
    2 * (c_SU2 - c_U1) = -2 := by
  have h_patch : 25 * (2 * A_I_star + 3 * A_II_star) = 6 * (1 + s3) * a ^ 2 := by
    linear_combination 2 * h_AIs + 3 * h_AIIs
  refine ⟨h_patch, ?_, ?_, ?_⟩
  · linear_combination 4 * (25 * A_I_star + 3 * s3 * a ^ 2) * h_AIs +
      36 * a ^ 4 * hs3 - 27 * (25 * A_II_star + 2 * a ^ 2) * h_AIIs
  · linear_combination 25 * h_bh + h_patch
  · linear_combination h_su2 - h_u1

end A4StarHorizonRing

section BarberoImmirziOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1.2 (Cleared Barbero–Immirzi `γ` Cancellation & Positive-Area Uniqueness):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, when `0 < l_Pl`, matching
a single puncture area `A_j = 4 * π * γ * l_Pl^2 * root_cas` to Bekenstein–Hawking
`4 * l_Pl^2 * s_j = A_j` cancels `4 * l_Pl^2` identically to `s_j = π * γ * root_cas`, and
if `0 < π * root_cas` then `γ` is uniquely fixed by `s_j`. -/
theorem barbero_immirzi_matching_cancel_and_unique
    (l_Pl A_j s_j piVal γ1 γ2 root_cas : R)
    (hl : 0 < l_Pl)
    (hpr : 0 < piVal * root_cas)
    (h_bh : 4 * l_Pl ^ 2 * s_j = A_j)
    (h_area1 : A_j = 4 * piVal * γ1 * l_Pl ^ 2 * root_cas)
    (h_area2 : A_j = 4 * piVal * γ2 * l_Pl ^ 2 * root_cas) :
    s_j = piVal * γ1 * root_cas ∧ γ1 = γ2 := by
  have h4l2 : 0 < 4 * l_Pl ^ 2 := by positivity
  have h1 : s_j = piVal * γ1 * root_cas := by
    have hmul : (4 * l_Pl ^ 2) * s_j = (4 * l_Pl ^ 2) * (piVal * γ1 * root_cas) := by
      linear_combination h_bh + h_area1
    exact mul_left_cancel₀ (ne_of_gt h4l2) hmul
  have h2 : s_j = piVal * γ2 * root_cas := by
    have hmul : (4 * l_Pl ^ 2) * s_j = (4 * l_Pl ^ 2) * (piVal * γ2 * root_cas) := by
      linear_combination h_bh + h_area2
    exact mul_left_cancel₀ (ne_of_gt h4l2) hmul
  refine ⟨h1, ?_⟩
  have hmul : (piVal * root_cas) * γ1 = (piVal * root_cas) * γ2 := by
    linear_combination -h1 + h2
  exact mul_left_cancel₀ (ne_of_gt hpr) hmul

end BarberoImmirziOrdered

/-! ## Section 2: Kerr–Newman Christodoulou–Ruffini Formula, Smarr Identity & First Law -/

section KerrNewmanRing

variable {R : Type*} [CommRing R]

/-- **Theorem 2.1 (Exact Cleared Kerr–Newman Christodoulou–Ruffini Irreducible-Mass Formula):**
Over any `[CommRing R]`, from the Kerr–Newman outer-horizon quadratic
`r_+^2 - 2 * M * r_+ + a^2 + Q_e^2 = 0`, `R_s2 = r_+^2 + a^2`, `4 * M_irr^2 = R_s2`, and
`J = M * a`:
1. `R_s2 + Q_e^2 = 2 * M * r_+`;
2. Full Kerr–Newman Christodoulou–Ruffini identity:
   `(4 * M_irr^2 + Q_e^2)^2 + 4 * J^2 = 16 * M_irr^2 * M^2`;
3. Neutral Kerr specialization (`Q_e = 0`): `16 * M_irr^2 * (M^2 - M_irr^2) = 4 * J^2`. -/
theorem kerr_newman_christodoulou_ruffini_cleared
    (M r_plus a Q_e J R_s2 M_irr : R)
    (h_hor : r_plus ^ 2 - 2 * M * r_plus + a ^ 2 + Q_e ^ 2 = 0)
    (h_Rs2 : R_s2 = r_plus ^ 2 + a ^ 2)
    (h_irr : 4 * M_irr ^ 2 = R_s2)
    (h_J : J = M * a) :
    R_s2 + Q_e ^ 2 = 2 * M * r_plus ∧
    (4 * M_irr ^ 2 + Q_e ^ 2) ^ 2 + 4 * J ^ 2 = 16 * M_irr ^ 2 * M ^ 2 ∧
    (Q_e = 0 → 16 * M_irr ^ 2 * (M ^ 2 - M_irr ^ 2) = 4 * J ^ 2) := by
  have h_sum : R_s2 + Q_e ^ 2 = 2 * M * r_plus := by
    linear_combination h_Rs2 + h_hor
  have h_cr : (4 * M_irr ^ 2 + Q_e ^ 2) ^ 2 + 4 * J ^ 2 = 16 * M_irr ^ 2 * M ^ 2 := by
    have h_rs_cr : (R_s2 + Q_e ^ 2) ^ 2 + 4 * J ^ 2 = 4 * M ^ 2 * R_s2 := by
      linear_combination (R_s2 + Q_e ^ 2 + 2 * M * r_plus) * h_sum +
        4 * (J + M * a) * h_J - 4 * M ^ 2 * h_Rs2
    linear_combination h_rs_cr +
      (4 * M_irr ^ 2 + R_s2 + 2 * Q_e ^ 2) * h_irr - 4 * M ^ 2 * h_irr
  refine ⟨h_sum, h_cr, ?_⟩
  intro hq0
  linear_combination -h_cr + (8 * M_irr ^ 2 + Q_e ^ 2) * Q_e * hq0

/-- **Theorem 2.2 (Exact Cleared Kerr–Newman Smarr Law & Variational First Law):**
Over any `[CommRing R]`, given `r_+^2 - 2 * M * r_+ + a^2 + Q_e^2 = 0`, `R_s2 = r_+^2 + a^2`,
`J = M * a`, surface gravity `R_s2 * κ = r_+ - M`, angular velocity `R_s2 * Ω_H = a`, and
electric potential `R_s2 * Φ_H = Q_e * r_+`:
1. **Cleared Smarr Identity** (`2 T_H S + 2 Ω_H J + Φ_H Q_e = M` since `2 T_H S = κ R_s2`):
   `R_s2 * (κ * R_s2 + 2 * Ω_H * J + Φ_H * Q_e) = R_s2 * M`;
2. **Cleared First Law** (`δM = T_H δS + Ω_H δJ + Φ_H δQ_e`): for any tangent variation
   `(δM, δR_s2, δJ, δQ_e)` satisfying the linearized Christodoulou–Ruffini constraint
   `8 * M * R_s2 * δM + 2 * (2 * M^2 - R_s2 - Q_e^2) * δR_s2 - 4 * Q_e * (R_s2 + Q_e^2) * δQ_e - 8 * J * δJ = 0`,
   the cleared identity `8 * M * R_s2 * (δM - Ω_H * δJ - Φ_H * δQ_e) = 4 * M * R_s2 * κ * δR_s2` holds. -/
theorem kerr_newman_smarr_and_first_law_cleared
    (M r_plus a Q_e J R_s2 κ Ω_H Φ_H δM δR_s2 δJ δQ_e : R)
    (h_hor : r_plus ^ 2 - 2 * M * r_plus + a ^ 2 + Q_e ^ 2 = 0)
    (h_Rs2 : R_s2 = r_plus ^ 2 + a ^ 2)
    (h_J : J = M * a)
    (h_kap : R_s2 * κ = r_plus - M)
    (h_om : R_s2 * Ω_H = a)
    (h_phi : R_s2 * Φ_H = Q_e * r_plus)
    (h_var : 8 * M * R_s2 * δM + 2 * (2 * M ^ 2 - R_s2 - Q_e ^ 2) * δR_s2 -
      4 * Q_e * (R_s2 + Q_e ^ 2) * δQ_e - 8 * J * δJ = 0) :
    R_s2 * (κ * R_s2 + 2 * Ω_H * J + Φ_H * Q_e) = R_s2 * M ∧
    8 * M * R_s2 * (δM - Ω_H * δJ - Φ_H * δQ_e) = 4 * M * R_s2 * κ * δR_s2 := by
  have h_sum : R_s2 + Q_e ^ 2 = 2 * M * r_plus := by
    linear_combination h_Rs2 + h_hor
  constructor
  · linear_combination R_s2 * h_kap + 2 * J * h_om + 2 * a * h_J + Q_e * h_phi +
      r_plus * h_sum - 2 * M * h_Rs2
  · linear_combination h_var + 2 * δR_s2 * h_sum - 4 * M * δR_s2 * h_kap -
      8 * M * δJ * h_om + 8 * δJ * h_J + 4 * Q_e * δQ_e * h_sum - 8 * M * δQ_e * h_phi

end KerrNewmanRing

/-! ## Section 3: Hawking Area-Theorem Binary Merger Efficiency Ceiling (`η_GW ≤ 1 - 1/√2`) -/

section HawkingMergerOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3.1 (Universal Hawking Area-Theorem Merger Efficiency Ceiling `η_GW ≤ 1 - 1/√2`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for ANY two Schwarzschild
black holes `0 < M_1`, `0 < M_2` merging to `0 < M_f` with `M_f = (1 - η_GW) * (M_1 + M_2)`
satisfying Hawking's area theorem `M_1^2 + M_2^2 ≤ M_f^2`:
1. Universal cleared Hawking bound: **`1 ≤ 2 * (1 - η_GW)^2`** (i.e. `η_GW ≤ 1 - 1/√2 ≈ 29.29%`);
2. Strict rational ceiling: **`10 * η_GW < 3`** (`η_GW < 30%`, since `2 * (7/10)^2 = 98/100 < 1`);
3. Equal-mass area-theorem saturation (`M_1 = M_2` and `M_f^2 = M_1^2 + M_2^2`):
   **`2 * (1 - η_GW)^2 = 1`** identically! -/
theorem hawking_merger_area_theorem_efficiency_ceiling
    (M_1 M_2 M_f η_GW : R)
    (h1 : 0 < M_1)
    (h2 : 0 < M_2)
    (hf : 0 < M_f)
    (h_eta : M_f = (1 - η_GW) * (M_1 + M_2))
    (h_area : M_1 ^ 2 + M_2 ^ 2 ≤ M_f ^ 2) :
    1 ≤ 2 * (1 - η_GW) ^ 2 ∧
    10 * η_GW < 3 ∧
    (M_1 = M_2 → M_f ^ 2 = M_1 ^ 2 + M_2 ^ 2 → 2 * (1 - η_GW) ^ 2 = 1) := by
  have hsum_pos : 0 < M_1 + M_2 := by linarith
  have hsum2_pos : 0 < (M_1 + M_2) ^ 2 := sq_pos_of_pos hsum_pos
  have h_1meta_pos : 0 < 1 - η_GW := by
    by_contra h
    push Not at h
    have : (1 - η_GW) * (M_1 + M_2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg h (le_of_lt hsum_pos)
    linarith
  have h_ineq_mul : (M_1 + M_2) ^ 2 ≤ 2 * (1 - η_GW) ^ 2 * (M_1 + M_2) ^ 2 := by
    have h_cs : (M_1 + M_2) ^ 2 ≤ 2 * (M_1 ^ 2 + M_2 ^ 2) := by
      have : 0 ≤ (M_1 - M_2) ^ 2 := sq_nonneg (M_1 - M_2)
      linarith
    have h_mf2 : M_f ^ 2 = (1 - η_GW) ^ 2 * (M_1 + M_2) ^ 2 := by
      linear_combination (M_f + (1 - η_GW) * (M_1 + M_2)) * h_eta
    linarith
  have h_bound : 1 ≤ 2 * (1 - η_GW) ^ 2 := by
    by_contra h
    push Not at h
    have : 2 * (1 - η_GW) ^ 2 * (M_1 + M_2) ^ 2 < 1 * (M_1 + M_2) ^ 2 :=
      mul_lt_mul_of_pos_right h hsum2_pos
    linarith
  have h_lt30 : 10 * η_GW < 3 := by
    by_contra h
    push Not at h
    have h7 : 10 * (1 - η_GW) ≤ 7 := by linarith
    have h7_pos : 0 < 10 * (1 - η_GW) := by linarith
    have h_sq : (10 * (1 - η_GW)) ^ 2 ≤ 49 := by nlinarith
    have h_sq2 : 100 ≤ 2 * (10 * (1 - η_GW)) ^ 2 := by linarith
    linarith
  refine ⟨h_bound, h_lt30, ?_⟩
  intro h_eqm h_sat
  have h_mul : (2 * (1 - η_GW) ^ 2) * (M_1 + M_2) ^ 2 = 1 * (M_1 + M_2) ^ 2 := by
    linear_combination -2 * (M_f + (1 - η_GW) * (M_1 + M_2)) * h_eta + 2 * h_sat +
      (M_1 - M_2) * h_eqm
  exact mul_right_cancel₀ (ne_of_gt hsum2_pos) h_mul

/-- **Theorem 3.2 (Spinning Kerr Binary Merger Area-Theorem Equivalence):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for positive area normalization
`0 < c_A` (`c_A = 8 π G_N^2`), the Hawking area inequality `A_1 + A_2 ≤ A_f` for spinning Kerr
black holes (`s_i = √(1 - χ_i^2)`) holds if and only if
`M_1^2 * (1 + s_1) + M_2^2 * (1 + s_2) ≤ M_f^2 * (1 + s_f)`. -/
theorem hawking_kerr_merger_area_iff
    (c_A M_1 M_2 M_f s_1 s_2 s_f A_1 A_2 A_f : R)
    (hc : 0 < c_A)
    (h1 : A_1 = c_A * M_1 ^ 2 * (1 + s_1))
    (h2 : A_2 = c_A * M_2 ^ 2 * (1 + s_2))
    (hf : A_f = c_A * M_f ^ 2 * (1 + s_f)) :
    A_1 + A_2 ≤ A_f ↔ M_1 ^ 2 * (1 + s_1) + M_2 ^ 2 * (1 + s_2) ≤ M_f ^ 2 * (1 + s_f) := by
  have h_lhs : A_1 + A_2 = c_A * (M_1 ^ 2 * (1 + s_1) + M_2 ^ 2 * (1 + s_2)) := by
    linear_combination h1 + h2
  have h_rhs : A_f = c_A * (M_f ^ 2 * (1 + s_f)) := by
    linear_combination hf
  rw [h_lhs, h_rhs]
  exact mul_le_mul_iff_right₀ hc

end HawkingMergerOrdered

/-! ## Section 4: Kerr Hawking Temperature Suppression & Photon-Sphere Graybody Ratios -/

section HawkingTempGraybodyOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4.1 (Kerr Hawking Temperature Bounds & Photon-Sphere Geometric-Optics Graybody Ratios):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Given `(1 + s) * T_K = 2 * s * T_H` with `0 ≤ s ≤ 1` (`s = √(1 - χ^2)`) and `0 < T_H`,
   proves `0 ≤ T_K`, `T_K ≤ T_H`, extremal zero temperature `T_K = 0 ↔ s = 0`, and
   Schwarzschild saturation `T_K = T_H ↔ s = 1`;
2. Photon-sphere geometric-optics absorption cross-section (`4 * b_c^2 = 27 * R_s^2`,
   `σ_geo = π * b_c^2`, `A_H = 4 * π * R_s^2`, `A_eff = 4 * σ_geo`): proves exact ratios
   `16 * σ_geo = 27 * A_H` and `4 * A_eff = 27 * A_H`. -/
theorem kerr_hawking_temp_and_graybody_ratios
    (s T_H T_K b_c R_s σ_geo A_H A_eff piVal : R)
    (hs0 : 0 ≤ s)
    (hs1 : s ≤ 1)
    (hTH : 0 < T_H)
    (hTK : (1 + s) * T_K = 2 * s * T_H)
    (hbc : 4 * b_c ^ 2 = 27 * R_s ^ 2)
    (hsig : σ_geo = piVal * b_c ^ 2)
    (hAH : A_H = 4 * piVal * R_s ^ 2)
    (hAeff : A_eff = 4 * σ_geo) :
    0 ≤ T_K ∧ T_K ≤ T_H ∧ (T_K = 0 ↔ s = 0) ∧ (T_K = T_H ↔ s = 1) ∧
    16 * σ_geo = 27 * A_H ∧ 4 * A_eff = 27 * A_H := by
  have h1s_pos : 0 < 1 + s := by linarith
  have hTK_ge0 : 0 ≤ T_K := by
    by_contra h
    push Not at h
    have h_l : (1 + s) * T_K < 0 := mul_neg_of_pos_of_neg h1s_pos h
    have h_r : 0 ≤ 2 * s * T_H := by positivity
    linarith
  have hTK_le : T_K ≤ T_H := by
    by_contra h
    push Not at h
    have h_l : (1 + s) * T_H < (1 + s) * T_K := mul_lt_mul_of_pos_left h h1s_pos
    have h_r : 2 * s * T_H ≤ (1 + s) * T_H := by nlinarith
    linarith
  have h_zero : T_K = 0 ↔ s = 0 := by
    constructor
    · intro h0
      have hmul : 2 * T_H * s = 0 := by linear_combination -hTK + (1 + s) * h0
      exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt (by linarith))
    · intro hs_eq
      have hmul : (1 + s) * T_K = 0 := by linear_combination hTK + 2 * T_H * hs_eq
      exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt h1s_pos)
  have h_sat : T_K = T_H ↔ s = 1 := by
    constructor
    · intro h_eq
      have hmul : T_H * (1 - s) = 0 := by linear_combination -(1 + s) * h_eq + hTK
      have h1ms : 1 - s = 0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hTH)
      linarith
    · intro hs_eq
      have hmul : (1 + s) * (T_K - T_H) = 0 := by linear_combination hTK + T_H * hs_eq
      have hdiff : T_K - T_H = 0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt h1s_pos)
      linarith
  have h_sig_rat : 16 * σ_geo = 27 * A_H := by
    linear_combination 16 * hsig + 4 * piVal * hbc - 27 * hAH
  have h_eff_rat : 4 * A_eff = 27 * A_H := by
    linear_combination 4 * hAeff + h_sig_rat
  exact ⟨hTK_ge0, hTK_le, h_zero, h_sat, h_sig_rat, h_eff_rat⟩

end HawkingTempGraybodyOrdered

/-! ## Section 5: `SU_q(2)` Quantum-Dimension Area-Eigenvalue Lift -/

section SUq2AreaLiftOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Quantum integer `[2]_q = q + q^{-1}`. -/
def qTwo (q qi : R) : R := q + qi

/-- Quantum integer `[3]_q = q^2 + 1 + q^{-2}`. -/
def qThree (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- **Theorem 5.1 (Strict `SU_q(2)` Area-Eigenvalue Lift & Spin-`1`/Spin-`1/2` Spectroscopic Ratio):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q` and `q * qi = 1`:
1. `[2]_q^2 - 1 = [3]_q > 3` and `[3]_q^2 - 1 > 8`;
2. `3 * ([3]_q^2 - 1) - 8 * ([2]_q^2 - 1) = (q - qi)^2 * (10 + 3 * (q - qi)^2) > 0`,
   lifting the spin-`1` to spin-`1/2` squared-area ratio strictly above classical `8/3`. -/
theorem suq2_area_eigenvalue_lift_over_classical
    (q qi : R)
    (hq : 1 < q)
    (hqi : q * qi = 1) :
    qTwo q qi ^ 2 - 1 = qThree q qi ∧
    3 < qTwo q qi ^ 2 - 1 ∧
    8 < qThree q qi ^ 2 - 1 ∧
    3 * (qThree q qi ^ 2 - 1) - 8 * (qTwo q qi ^ 2 - 1) =
      (q - qi) ^ 2 * (10 + 3 * (q - qi) ^ 2) ∧
    8 * (qTwo q qi ^ 2 - 1) < 3 * (qThree q qi ^ 2 - 1) := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    by_contra h
    push Not at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) h
    linarith
  have hqi_lt1 : qi < 1 := by
    have : qi * 1 < qi * q := mul_lt_mul_of_pos_left hq hqi_pos
    rw [mul_one, mul_comm, hqi] at this
    exact this
  have h_h2 : 0 < (q - qi) ^ 2 := sq_pos_of_pos (by linarith)
  have h_id1 : qTwo q qi ^ 2 - 1 = qThree q qi := by
    unfold qTwo qThree
    linear_combination 2 * hqi
  have h_q3_eq : qThree q qi = 3 + (q - qi) ^ 2 := by
    unfold qThree
    linear_combination 2 * hqi
  have h_gt3 : 3 < qTwo q qi ^ 2 - 1 := by linarith
  have h_gt8 : 8 < qThree q qi ^ 2 - 1 := by nlinarith
  have h_spec : 3 * (qThree q qi ^ 2 - 1) - 8 * (qTwo q qi ^ 2 - 1) =
      (q - qi) ^ 2 * (10 + 3 * (q - qi) ^ 2) := by
    rw [h_id1, h_q3_eq]
    ring
  have h_spec_pos : 0 < (q - qi) ^ 2 * (10 + 3 * (q - qi) ^ 2) := by positivity
  refine ⟨h_id1, h_gt3, h_gt8, h_spec, ?_⟩
  linarith

end SUq2AreaLiftOrdered

/-! ## Section 6: Bundled `A4StarHorizonThermoBridge` Structure & Non-Vacuous `ℤ` Witness -/

/-- Bundled Stage-`T2` premise structure uniting the `A_4^*` Voronoi 2-face horizon patch
matching, the Kerr–Newman Christodoulou–Ruffini horizon quadratic, and the Schwarzschild
photon-sphere graybody geometry over any `[CommRing R]`. Zero global instances are declared. -/
structure A4StarHorizonThermoBridge (R : Type*) [CommRing R] where
  /-- Lattice spacing scale `a`. -/
  a : R
  /-- Ring generator for `√3` (`s3^2 = 3`). -/
  s3 : R
  /-- Orbit-I hexagon Voronoi face area `A_I^*`. -/
  A_I_star : R
  /-- Orbit-II square Voronoi face area `A_II^*`. -/
  A_II_star : R
  /-- Black-hole mass `M`. -/
  M : R
  /-- Outer horizon radius `r_+`. -/
  r_plus : R
  /-- Spin parameter `a_K = J / M`. -/
  a_K : R
  /-- Electric charge `Q_e`. -/
  Q_e : R
  /-- Angular momentum `J = M * a_K`. -/
  J : R
  /-- Horizon area scale `R_s2 = r_+^2 + a_K^2`. -/
  R_s2 : R
  /-- Christodoulou irreducible mass `M_irr`. -/
  M_irr : R
  /-- `s3^2 = 3`. -/
  hs3 : s3 ^ 2 = 3
  /-- Cleared hexagon Voronoi face area `25 * A_I_star = 3 * s3 * a^2`. -/
  h_AIs : 25 * A_I_star = 3 * s3 * a ^ 2
  /-- Cleared square Voronoi face area `25 * A_II_star = 2 * a^2`. -/
  h_AIIs : 25 * A_II_star = 2 * a ^ 2
  /-- Kerr–Newman outer-horizon quadratic. -/
  h_hor : r_plus ^ 2 - 2 * M * r_plus + a_K ^ 2 + Q_e ^ 2 = 0
  /-- Horizon area scale definition `R_s2 = r_+^2 + a_K^2`. -/
  h_Rs2 : R_s2 = r_plus ^ 2 + a_K ^ 2
  /-- Irreducible mass relation `4 * M_irr^2 = R_s2`. -/
  h_irr : 4 * M_irr ^ 2 = R_s2
  /-- Angular momentum definition `J = M * a_K`. -/
  h_J : J = M * a_K

/-- **Theorem 6.1 (Bundled `A4StarHorizonThermoBridge` Consequences):**
Every model of `A4StarHorizonThermoBridge R` simultaneously obeys the exact `A_4^*` Voronoi
2-face horizon patch area formula, the squared face-area ratio `4 (A_I^*)^2 = 27 (A_II^*)^2`,
and the full Kerr–Newman Christodoulou–Ruffini irreducible-mass identity. -/
theorem a4StarHorizonThermoBridge_consequences
    {R : Type*} [CommRing R] (B : A4StarHorizonThermoBridge R) :
    25 * (2 * B.A_I_star + 3 * B.A_II_star) = 6 * (1 + B.s3) * B.a ^ 2 ∧
    625 * (4 * B.A_I_star ^ 2) = 625 * (27 * B.A_II_star ^ 2) ∧
    (4 * B.M_irr ^ 2 + B.Q_e ^ 2) ^ 2 + 4 * B.J ^ 2 = 16 * B.M_irr ^ 2 * B.M ^ 2 := by
  have h1 : 25 * (2 * B.A_I_star + 3 * B.A_II_star) = 6 * (1 + B.s3) * B.a ^ 2 := by
    linear_combination 2 * B.h_AIs + 3 * B.h_AIIs
  have h2 : 625 * (4 * B.A_I_star ^ 2) = 625 * (27 * B.A_II_star ^ 2) := by
    linear_combination 4 * (25 * B.A_I_star + 3 * B.s3 * B.a ^ 2) * B.h_AIs +
      36 * B.a ^ 4 * B.hs3 - 27 * (25 * B.A_II_star + 2 * B.a ^ 2) * B.h_AIIs
  have h3 := kerr_newman_christodoulou_ruffini_cleared
    B.M B.r_plus B.a_K B.Q_e B.J B.R_s2 B.M_irr B.h_hor B.h_Rs2 B.h_irr B.h_J
  exact ⟨h1, h2, h3.2.1⟩

/-- **Theorem 6.2 (Non-Vacuity of the Rotating Kerr Horizon Axioms Over `ℤ`):**
Constructs an explicit non-trivial rotating `ℤ` Kerr black hole (`M = 25, r_+ = 32,
a_K = 24, Q_e = 0, J = 600, R_s2 = 1600, M_irr = 20`) satisfying the horizon quadratic
`r_+^2 - 2 M r_+ + a_K^2 + Q_e^2 = 0` and exact Christodoulou irreducible-mass lock
`4 M_irr^2 = R_s2`. -/
theorem kerr_horizon_axioms_consistent_int :
    ∃ (M r_plus a_K Q_e J R_s2 M_irr : ℤ),
      M ≠ 0 ∧ a_K ≠ 0 ∧ M_irr ≠ 0 ∧
      r_plus ^ 2 - 2 * M * r_plus + a_K ^ 2 + Q_e ^ 2 = 0 ∧
      R_s2 = r_plus ^ 2 + a_K ^ 2 ∧
      4 * M_irr ^ 2 = R_s2 ∧
      J = M * a_K := by
  exact ⟨25, 32, 24, 0, 600, 1600, 20,
    by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num⟩

end QOU.Gravity.A4StarHorizonEntropyAndHawkingBoundsBridge
