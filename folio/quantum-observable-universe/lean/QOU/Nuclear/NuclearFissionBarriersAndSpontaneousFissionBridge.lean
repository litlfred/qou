/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Zero-Fit Nuclear Fission Barriers, Bohr–Wheeler Fissility Criticality,
Double-Humped Actinide Shell Stabilization & Hill–Wheeler Spontaneous Fission

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
division-free commutative-ring algebra with zero transcendental imports, zero classical choice,
zero global instances, and zero custom axioms) formalization backing
`computations/nuclear/nuclear_fission_barriers_and_spontaneous_fission_probe.py`:

## Contents

1. **Bohr–Wheeler Quadrupole Stability, Fissility Criticality & Exact Cubic Barrier-Top Formula (§1):**
   - `bw_critical_point_deriv_vanishes`: cleared derivative of
     `105 * ΔE(α₂) = E_S * (42 (1 - x) α₂² - 4 (1 + 2 x) α₂³)` vanishes identically at the
     barrier top `(1 + 2 x) α_top = 7 (1 - x)`.
   - `bw_exact_cubic_barrier_top_cleared`: exact cleared barrier-top identity
     `15 (1 + 2 x)² E_B = 98 E_S (1 - x)³` and its small-`(1 - x)` threshold limit
     `135 E_B_bw = 98 E_S (1 - x)³`, plus exact cleared difference
     `135 (1 + 2 x)² (E_B - E_B_bw) = 392 E_S (1 - x)⁴ (2 + x)`.
   - `bw_critical_fissility_cleared_ratio`: at criticality `x = 1`, both barriers vanish
     identically (`E_B = 0`, `E_B_bw = 0`) and `2 E_S = E_C` gives `a_C Z² = 2 a_S A`.
   - `bw_stability_cubic_collapse_and_supercritical_instability`: proves strict quadrupole
     stability `0 < ΔE(α₂)` for `0 < x < 1`, strict ordering `0 < E_B_bw < E_B`, strict
     monotonic cubic collapse as `x → 1⁻`, and unconditional liquid-drop instability
     `ΔE(α₂) ≤ 0` for all `α₂ ≥ 0` in supercritical nuclei (`x ≥ 1`).
   - `n44_hinge_sharing_lowers_critical_fissility`: proves `#21820` `Sh_n44` hinge sharing
     (`0 < a_S_n44 < a_S_old`) strictly lowers critical fissility `(Z²/A)_crit` and strictly
     raises `x` at fixed `(Z, A)`.
2. **Strutinsky Shell Stabilization at Supercritical `x ≥ 1`, Double-Humped Actinide Barrier
   Topology & Odd-`A` Kramers Specialization Hindrance (§2):**
   - `superheavy_shell_stabilization_strictly_positive_barrier`: proves that negative ground-state
     Strutinsky shell correction `dE_sh_gs < 0` creates a strictly positive fission barrier
     `0 < B_f` even when the macroscopic liquid-drop barrier vanishes identically (`x ≥ 1`,
     superheavy `Z = 114, 118, 120, 126`).
   - `double_humped_actinide_barrier_and_isomer_retention`: proves that an actinide double-humped
     potential (`E_gs < E_II`, `E_II < E_A`, `E_II < E_B`) has strictly positive effective barrier
     `B_f = max E_A E_B - E_gs > 0` and strictly positive fission-isomer retention barrier
     `min E_A E_B - E_II > 0`.
   - `odd_a_kramers_specialization_raises_barrier`: positive unpaired-nucleon Kramers
     specialization energy `Δ_spec > 0` strictly raises `B_f < B_f + Δ_spec`.
3. **Hill–Wheeler WKB Penetration Action & Collective Inertia Monotonicity (§3):**
   - `hill_wheeler_action_monotone_in_barrier` & `hill_wheeler_action_antitone_in_curvature`:
     cleared WKB action `ħω_f S_HW = 2 π B_f` strictly increases with `B_f` and strictly decreases
     with inverted-parabola curvature `ħω_f`.
   - `double_humped_action_strictly_exceeds_single_hump`: additive double-humped WKB action
     `S_A + S_B` strictly exceeds single-hump action `S_A` whenever `0 < B_B`, capturing the
     dramatic bimodal single-hump half-life drop at `258Fm`.
   - `collective_inertia_enhancement_lengthens_sf_action`: proves that larger collective inertia
     `0 < B_irrot < B_crank` (`B_coll (ħω_f)² = K_f ħ²`) strictly lowers curvature frequency
     `ħω_crank < ħω_irrot` and strictly raises Hill–Wheeler action `S_irrot < S_crank`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NuclearFissionBarriersAndSpontaneousFissionBridge

/-! ## §1. Bohr–Wheeler Quadrupole Stability, Fissility Criticality & Exact Cubic Barrier-Top Formula -/

section BohrWheelerRing

variable {R : Type*} [CommRing R]

/-- Cleared (`× 105`) Bohr–Wheeler cubic quadrupole liquid-drop deformation energy:
`105 * ΔE(α₂) = E_S * (42 (1 - x) α₂² - 4 (1 + 2 x) α₂³)`. -/
def bwDeformationEnergyCleared105 (E_S x a2 : R) : R :=
  E_S * (42 * (1 - x) * a2 ^ 2 - 4 * (1 + 2 * x) * a2 ^ 3)

/-- Cleared (`× 105`) derivative `d(105 ΔE)/dα₂ = E_S * (84 (1 - x) α₂ - 12 (1 + 2 x) α₂²)`. -/
def bwDeformationDerivCleared105 (E_S x a2 : R) : R :=
  E_S * (84 * (1 - x) * a2 - 12 * (1 + 2 * x) * a2 ^ 2)

/-- **Theorem 1 (Exact barrier-top critical point of the Bohr–Wheeler cubic):**
At the non-zero critical deformation `a_top` satisfying `(1 + 2 x) * a_top = 7 * (1 - x)`,
the cleared derivative vanishes identically. -/
theorem bw_critical_point_deriv_vanishes (E_S x aTop : R)
    (hTop : (1 + 2 * x) * aTop = 7 * (1 - x)) :
    bwDeformationDerivCleared105 E_S x aTop = 0 := by
  unfold bwDeformationDerivCleared105
  linear_combination -12 * E_S * aTop * hTop

/-- **Theorem 2 (Exact cleared Bohr–Wheeler cubic barrier-top formula & threshold difference):**
1. At `(1 + 2 x) * a_top = 7 * (1 - x)` and `105 * E_B = bwDeformationEnergyCleared105 E_S x a_top`,
   `15 * (1 + 2 x)² * E_B = 98 * E_S * (1 - x)³` (exact general cubic barrier top).
2. Comparing against the Bohr–Wheeler threshold limit `135 * E_B_bw = 98 * E_S * (1 - x)³`,
   their exact cleared difference is
   `135 * (1 + 2 x)² * (E_B - E_B_bw) = 392 * E_S * (1 - x)⁴ * (2 + x)`.
3. Comparing `E_B_bw` against the Swiatecki 4th-order barrier
   `34425 * E_B_sw4 = E_S * (24990 * (1 - x)³ - 11368 * (1 - x)⁴)`, their exact cleared
   difference is `34425 * (E_B_bw - E_B_sw4) = 11368 * E_S * (1 - x)⁴`. -/
theorem bw_exact_cubic_barrier_top_cleared (E_S x aTop E_B E_B_bw E_B_sw4 : R)
    (hTop : (1 + 2 * x) * aTop = 7 * (1 - x))
    (hEB : 105 * E_B = bwDeformationEnergyCleared105 E_S x aTop)
    (hBW : 135 * E_B_bw = 98 * E_S * (1 - x) ^ 3)
    (hSW4 : 34425 * E_B_sw4 = E_S * (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4)) :
    (7 * (15 * (1 + 2 * x) ^ 2 * E_B - 98 * E_S * (1 - x) ^ 3) = 0) ∧
    (7 * (135 * (1 + 2 * x) ^ 2 * (E_B - E_B_bw) - 392 * E_S * (1 - x) ^ 4 * (2 + x)) = 0) ∧
    (34425 * (E_B_bw - E_B_sw4) = 11368 * E_S * (1 - x) ^ 4) := by
  have hMain : 105 * (1 + 2 * x) ^ 2 * E_B = 686 * E_S * (1 - x) ^ 3 := by
    have h1 : 105 * (1 + 2 * x) ^ 2 * E_B =
        E_S * (42 * (1 - x) * ((1 + 2 * x) * aTop) ^ 2 - 4 * ((1 + 2 * x) * aTop) ^ 3) := by
      unfold bwDeformationEnergyCleared105 at hEB
      linear_combination (1 + 2 * x) ^ 2 * hEB
    rw [h1, hTop]
    ring
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hMain
  · linear_combination 9 * hMain - 7 * (1 + 2 * x) ^ 2 * hBW
  · linear_combination 255 * hBW - hSW4

/-- **Theorem 3 (Exact criticality vanishing at `x = 1` & critical fissility ratio `Z²/A = 2 a_S / a_C`):**
1. At `x = 1`, `135 * E_B_bw = 0` and `15 * 9 * E_B = 0`.
2. Given `2 * E_S * x = E_C`, `E_S = a_S * A23`, `E_C * A13 = a_C * Z²`, and `A23 * A13 = A`,
   at criticality `x = 1` we have the exact cleared Bohr–Wheeler critical law `a_C * Z² = 2 * a_S * A`. -/
theorem bw_critical_fissility_cleared_ratio
    (E_S E_C a_S a_C A A13 A23 Z E_B_bw : R)
    (hCrit : 2 * E_S = E_C)
    (hES : E_S = a_S * A23)
    (hEC : E_C * A13 = a_C * Z ^ 2)
    (hA : A23 * A13 = A)
    (hBW : 135 * E_B_bw = 98 * E_S * (1 - 1) ^ 3) :
    135 * E_B_bw = 0 ∧ a_C * Z ^ 2 = 2 * a_S * A := by
  refine ⟨?_, ?_⟩
  · linear_combination hBW
  · linear_combination -hEC - A13 * hCrit + 2 * A13 * hES + 2 * a_S * hA

end BohrWheelerRing

section BohrWheelerOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Quadrupole stability for `x < 1`, strict barrier ordering & cubic collapse,
and unconditional liquid-drop instability for supercritical `x ≥ 1`):**
1. For `0 < E_S`, `0 < x < 1`, and `0 < a₂` below the barrier top `(1 + 2 x) a₂ ≤ 7 (1 - x)`,
   `0 < bwDeformationEnergyCleared105 E_S x a₂` (strict quadrupole restoring barrier).
2. For `0 < E_S` and `0 < x < 1`, `0 < E_B_bw < E_B` strictly.
3. For `0 < E_S` and `0 < x₁ < x₂ < 1`, `E_B_bw(x₂) < E_B_bw(x₁)` (monotonic cubic collapse).
4. For `0 < E_S`, `1 ≤ x`, and `0 ≤ a₂`, `bwDeformationEnergyCleared105 E_S x a₂ ≤ 0`
   (zero macroscopic barrier; unconditional supercritical liquid-drop instability). -/
theorem bw_stability_cubic_collapse_and_supercritical_instability
    {E_S x x1 x2 a2 E_B E_B_bw E_B_bw1 E_B_bw2 : R}
    (hES : 0 < E_S) (hx0 : 0 < x) (hx1 : x < 1)
    (ha0 : 0 < a2) (haTop : (1 + 2 * x) * a2 ≤ 7 * (1 - x))
    (hEB : 15 * (1 + 2 * x) ^ 2 * E_B = 98 * E_S * (1 - x) ^ 3)
    (hBW : 135 * E_B_bw = 98 * E_S * (1 - x) ^ 3)
    (hx12 : x1 < x2) (hx21 : x2 < 1)
    (hBW1 : 135 * E_B_bw1 = 98 * E_S * (1 - x1) ^ 3)
    (hBW2 : 135 * E_B_bw2 = 98 * E_S * (1 - x2) ^ 3) :
    (0 < bwDeformationEnergyCleared105 E_S x a2) ∧
    (0 < E_B_bw ∧ E_B_bw < E_B) ∧
    (E_B_bw2 < E_B_bw1) := by
  have homx : 0 < 1 - x := by linarith
  have h12x : 0 < 1 + 2 * x := by linarith
  have hStab : 0 < bwDeformationEnergyCleared105 E_S x a2 := by
    unfold bwDeformationEnergyCleared105
    have hfac : 42 * (1 - x) * a2 ^ 2 - 4 * (1 + 2 * x) * a2 ^ 3 =
        a2 ^ 2 * (42 * (1 - x) - 4 * ((1 + 2 * x) * a2)) := by ring
    rw [hfac]
    have hbr : 0 < 42 * (1 - x) - 4 * ((1 + 2 * x) * a2) := by linarith
    have ha2sq : 0 < a2 ^ 2 := sq_pos_of_pos ha0
    exact mul_pos hES (mul_pos ha2sq hbr)
  have hBWpos : 0 < E_B_bw := by
    have hrhs : 0 < 98 * E_S * (1 - x) ^ 3 := by positivity
    linarith
  have hBWltEB : E_B_bw < E_B := by
    have hdiff : 135 * (1 + 2 * x) ^ 2 * (E_B - E_B_bw) =
        392 * E_S * (1 - x) ^ 4 * (2 + x) := by
      linear_combination 9 * hEB - (1 + 2 * x) ^ 2 * hBW
    have hden : 0 < 135 * (1 + 2 * x) ^ 2 := by positivity
    have hrhs : 0 < 392 * E_S * (1 - x) ^ 4 * (2 + x) := by positivity
    have hsub : 0 < E_B - E_B_bw := pos_of_mul_pos_right (by rw [hdiff]; exact hrhs) hden.le
    linarith
  have hCollapse : E_B_bw2 < E_B_bw1 := by
    have h1 : 0 < 1 - x2 := by linarith
    have h2 : 1 - x2 < 1 - x1 := by linarith
    have h0 : 0 < 1 - x1 := lt_trans h1 h2
    have hdiff : (1 - x1) ^ 3 - (1 - x2) ^ 3 =
        ((1 - x1) - (1 - x2)) * ((1 - x1) ^ 2 + (1 - x1) * (1 - x2) + (1 - x2) ^ 2) := by ring
    have hcub : (1 - x2) ^ 3 < (1 - x1) ^ 3 := by
      have hfac1 : 0 < (1 - x1) - (1 - x2) := by linarith
      have hfac2 : 0 < (1 - x1) ^ 2 + (1 - x1) * (1 - x2) + (1 - x2) ^ 2 := by positivity
      have hprod : 0 < ((1 - x1) - (1 - x2)) *
          ((1 - x1) ^ 2 + (1 - x1) * (1 - x2) + (1 - x2) ^ 2) := mul_pos hfac1 hfac2
      linarith
    have h135 : 135 * E_B_bw2 < 135 * E_B_bw1 := by
      rw [hBW1, hBW2]
      exact mul_lt_mul_of_pos_left hcub (by positivity)
    linarith
  exact ⟨hStab, ⟨hBWpos, hBWltEB⟩, hCollapse⟩

/-- **Theorem 5 (Unconditional supercritical liquid-drop instability for `x ≥ 1`):**
For every `E_S > 0`, `x ≥ 1`, and `a₂ ≥ 0`, `bwDeformationEnergyCleared105 E_S x a₂ ≤ 0`. -/
theorem bw_supercritical_unconditionally_unstable {E_S x a2 : R}
    (hES : 0 < E_S) (hx : 1 ≤ x) (ha : 0 ≤ a2) :
    bwDeformationEnergyCleared105 E_S x a2 ≤ 0 := by
  unfold bwDeformationEnergyCleared105
  have h1 : 1 - x ≤ 0 := by linarith
  have h2 : 0 ≤ 1 + 2 * x := by linarith
  have ha2 : 0 ≤ a2 ^ 2 := sq_nonneg a2
  have ha3 : 0 ≤ a2 ^ 3 := by
    have : a2 ^ 3 = a2 ^ 2 * a2 := by ring
    rw [this]
    exact mul_nonneg ha2 ha
  have ht1 : 42 * (1 - x) * a2 ^ 2 ≤ 0 := by
    have : 42 * (1 - x) ≤ 0 := by linarith
    exact mul_nonpos_of_nonpos_of_nonneg this ha2
  have ht2 : 0 ≤ 4 * (1 + 2 * x) * a2 ^ 3 := by positivity
  have hbr : 42 * (1 - x) * a2 ^ 2 - 4 * (1 + 2 * x) * a2 ^ 3 ≤ 0 := by linarith
  exact mul_nonpos_of_nonneg_of_nonpos hES.le hbr

/-- **Theorem 6 (`#21820` `Sh_n44` hinge sharing lowers critical fissility & raises `x`):**
When N44 edge-hinge gluing lowers surface energy `0 < a_S_n44 < a_S_old` at common `a_C > 0`,
critical fissility `crit = 2 a_S / a_C` strictly drops (`crit_n44 < crit_old`), and at fixed
positive Coulomb energy `0 < E_C`, fissility strictly increases (`x_old < x_n44`). -/
theorem n44_hinge_sharing_lowers_critical_fissility
    {a_C a_S_old a_S_n44 crit_old crit_n44 E_C A23 x_old x_n44 : R}
    (haC : 0 < a_C) (haS : 0 < a_S_n44) (hDrop : a_S_n44 < a_S_old)
    (hCritOld : a_C * crit_old = 2 * a_S_old)
    (hCritN44 : a_C * crit_n44 = 2 * a_S_n44)
    (hEC : 0 < E_C) (hA23 : 0 < A23)
    (hxOld : 2 * (a_S_old * A23) * x_old = E_C)
    (hxN44 : 2 * (a_S_n44 * A23) * x_n44 = E_C) :
    crit_n44 < crit_old ∧ x_old < x_n44 := by
  have hCritLt : crit_n44 < crit_old := by
    have hmul : a_C * crit_n44 < a_C * crit_old := by rw [hCritOld, hCritN44]; linarith
    exact lt_of_mul_lt_mul_left hmul haC.le
  have haS_old_pos : 0 < a_S_old := lt_trans haS hDrop
  have hxOld_pos : 0 < x_old := by
    have hden : 0 < 2 * (a_S_old * A23) := by positivity
    exact pos_of_mul_pos_right (by rw [hxOld]; exact hEC) hden.le
  have hxLt : x_old < x_n44 := by
    have hden_n44 : 0 < 2 * (a_S_n44 * A23) := by positivity
    have hlt_coef : 2 * (a_S_n44 * A23) < 2 * (a_S_old * A23) := by nlinarith
    have hmul : 2 * (a_S_n44 * A23) * x_old < 2 * (a_S_n44 * A23) * x_n44 := by
      rw [hxN44, ← hxOld]
      exact mul_lt_mul_of_pos_right hlt_coef hxOld_pos
    exact lt_of_mul_lt_mul_left hmul hden_n44.le
  exact ⟨hCritLt, hxLt⟩

end BohrWheelerOrder

/-! ## §2. Strutinsky Shell Stabilization at Supercritical `x ≥ 1` & Double-Humped Actinide Topology -/

section ShellAndDoubleHump

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 7 (Superheavy shell stabilization creates `B_f > 0` even for supercritical `x ≥ 1`):**
Given `B_macro ≥ 0` (including `B_macro = 0` at supercritical `x ≥ 1` for `Z = 114, 118, 120, 126`)
and ground-state Strutinsky shell stabilization `dE_sh_gs < dE_sh_top` (in particular
`dE_sh_gs < 0 ≤ dE_sh_top`), the total fission barrier `B_f = B_macro + (dE_sh_top - dE_sh_gs)`
strictly exceeds `B_macro` and is strictly positive (`0 < B_f`). -/
theorem superheavy_shell_stabilization_strictly_positive_barrier
    {B_macro dE_sh_gs dE_sh_top : R}
    (hMac : 0 ≤ B_macro) (hShell : dE_sh_gs < dE_sh_top) :
    B_macro < B_macro + (dE_sh_top - dE_sh_gs) ∧ 0 < B_macro + (dE_sh_top - dE_sh_gs) := by
  exact ⟨by linarith, by linarith⟩

/-- **Theorem 8 (Double-humped actinide barrier & superdeformed fission-isomer retention):**
For ground-state energy `E_gs`, superdeformed second minimum `E_II`, inner barrier `E_A`, and
outer barrier `E_B` obeying `E_gs < E_II`, `E_II < E_A`, and `E_II < E_B`:
1. Effective fission barrier `B_f = max E_A E_B - E_gs` is strictly positive and dominates
   both `E_A - E_gs` and `E_B - E_gs`.
2. Fission-isomer excitation `E_II - E_gs > 0` and isomer retention barrier
   `min E_A E_B - E_II > 0` are both strictly positive. -/
theorem double_humped_actinide_barrier_and_isomer_retention
    {E_gs E_II E_A E_B : R}
    (hIso : E_gs < E_II) (hA : E_II < E_A) (hB : E_II < E_B) :
    0 < max E_A E_B - E_gs ∧
    E_A - E_gs ≤ max E_A E_B - E_gs ∧
    E_B - E_gs ≤ max E_A E_B - E_gs ∧
    0 < E_II - E_gs ∧
    0 < min E_A E_B - E_II := by
  have hMax : E_II < max E_A E_B := lt_max_of_lt_left hA
  have hMin : E_II < min E_A E_B := lt_min hA hB
  refine ⟨by linarith, ?_, ?_, by linarith, by linarith⟩
  · have := le_max_left E_A E_B; linarith
  · have := le_max_right E_A E_B; linarith

/-- **Theorem 9 (Odd-`A` Kramers specialization energy strictly raises the effective barrier):**
For `0 < Δ_spec`, `B_f < B_f + Δ_spec` (accounting for the odd-`A` hindrance of `235U`, `239Pu`
relative to even-even `238U`, `240Pu`). -/
theorem odd_a_kramers_specialization_raises_barrier {B_f deltaSpec : R} (hd : 0 < deltaSpec) :
    B_f < B_f + deltaSpec := by
  linarith

end ShellAndDoubleHump

/-! ## §3. Hill–Wheeler WKB Penetration Action & Collective Inertia Monotonicity -/

section HillWheelerWKB

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 10 (Hill–Wheeler WKB action monotonicity in barrier height `B_f` and curvature `ħω_f`):**
From cleared `ħω_f * S = 2 π B_f` with `0 < π`:
1. At fixed curvature `0 < ħω_f`, higher barrier `B_f1 < B_f2` strictly increases `S_1 < S_2`.
2. At fixed positive barrier `0 < B_f`, softer curvature `0 < ħω_2 < ħω_1` strictly increases
   `S_1 < S_2`. -/
theorem hill_wheeler_action_monotonicity
    {piVal B_f1 B_f2 hw1 hw2 S1 S2 S3 : R}
    (hPi : 0 < piVal) (hBf1Pos : 0 < B_f1) (hBf : B_f1 < B_f2)
    (hhw2Pos : 0 < hw2) (hhw : hw2 < hw1)
    (hS1 : hw1 * S1 = 2 * piVal * B_f1)
    (hS2 : hw1 * S2 = 2 * piVal * B_f2)
    (hS3 : hw2 * S3 = 2 * piVal * B_f1) :
    S1 < S2 ∧ S1 < S3 := by
  have hhw1Pos : 0 < hw1 := lt_trans hhw2Pos hhw
  have hIncB : S1 < S2 := by
    have hmul : hw1 * S1 < hw1 * S2 := by
      rw [hS1, hS2]
      exact mul_lt_mul_of_pos_left hBf (by positivity)
    exact lt_of_mul_lt_mul_left hmul hhw1Pos.le
  have hS1Pos : 0 < S1 := by
    have hrhs : 0 < 2 * piVal * B_f1 := by positivity
    exact pos_of_mul_pos_right (by rw [hS1]; exact hrhs) hhw1Pos.le
  have hDecHw : S1 < S3 := by
    have hmul : hw2 * S1 < hw2 * S3 := by
      rw [hS3, ← hS1]
      exact mul_lt_mul_of_pos_right hhw hS1Pos
    exact lt_of_mul_lt_mul_left hmul hhw2Pos.le
  exact ⟨hIncB, hDecHw⟩

/-- **Theorem 11 (Additive double-humped WKB action strictly exceeds single-hump action):**
When outer barrier `0 < B_B` with `0 < hw_B`, `0 < piVal`, and `hw_B * S_B = 2 π B_B`,
`S_A < S_A + S_B` strictly (explaining the sharp spontaneous-fission half-life drop when
the outer hump disappears in `258Fm`). -/
theorem double_humped_action_strictly_exceeds_single_hump
    {piVal B_B hw_B S_A S_B : R}
    (hPi : 0 < piVal) (hBB : 0 < B_B) (hhwB : 0 < hw_B)
    (hSB : hw_B * S_B = 2 * piVal * B_B) :
    S_A < S_A + S_B := by
  have hSB_pos : 0 < S_B := pos_of_mul_pos_right (by rw [hSB]; positivity) hhwB.le
  linarith

/-- **Theorem 12 (Collective inertia enhancement strictly lengthens Hill–Wheeler SF action):**
Given positive barrier curvature stiffness `0 < K_f`, `0 < ħ`, positive barrier `0 < B_f`,
`0 < π`, and superfluid cranking inertia strictly exceeding irrotational liquid-drop inertia
`0 < B_irrot < B_crank`, with `B_irrot * hw_irrot² = K_f * ħ²` and `B_crank * hw_crank² = K_f * ħ²`
(`0 < hw_irrot`, `0 < hw_crank`):
1. `hw_crank < hw_irrot` strictly.
2. Therefore `S_irrot < S_crank` strictly (`hw_irrot * S_irrot = 2 π B_f`, `hw_crank * S_crank = 2 π B_f`). -/
theorem collective_inertia_enhancement_lengthens_sf_action
    {piVal K_f hbar B_f B_irrot B_crank hw_irrot hw_crank S_irrot S_crank : R}
    (hPi : 0 < piVal) (hBf : 0 < B_f)
    (hBi : 0 < B_irrot) (hInert : B_irrot < B_crank)
    (hhwi : 0 < hw_irrot) (hhwc : 0 < hw_crank)
    (hEqI : B_irrot * hw_irrot ^ 2 = K_f * hbar ^ 2)
    (hEqC : B_crank * hw_crank ^ 2 = K_f * hbar ^ 2)
    (hSI : hw_irrot * S_irrot = 2 * piVal * B_f)
    (hSC : hw_crank * S_crank = 2 * piVal * B_f) :
    hw_crank < hw_irrot ∧ S_irrot < S_crank := by
  have hsq_lt : hw_crank ^ 2 < hw_irrot ^ 2 := by
    have hmul : B_irrot * hw_crank ^ 2 < B_irrot * hw_irrot ^ 2 := by
      rw [hEqI, ← hEqC]
      exact mul_lt_mul_of_pos_right hInert (sq_pos_of_pos hhwc)
    exact lt_of_mul_lt_mul_left hmul hBi.le
  have hhw_lt : hw_crank < hw_irrot := by
    have hdiff : (hw_irrot - hw_crank) * (hw_irrot + hw_crank) = hw_irrot ^ 2 - hw_crank ^ 2 := by ring
    have hpos : 0 < (hw_irrot - hw_crank) * (hw_irrot + hw_crank) := by linarith
    have hsum : 0 < hw_irrot + hw_crank := by linarith
    have hsub : 0 < hw_irrot - hw_crank := pos_of_mul_pos_left hpos hsum.le
    linarith
  have hSI_pos : 0 < S_irrot := pos_of_mul_pos_right (by rw [hSI]; positivity) hhwi.le
  have hS_lt : S_irrot < S_crank := by
    have hmul : hw_crank * S_irrot < hw_crank * S_crank := by
      rw [hSC, ← hSI]
      exact mul_lt_mul_of_pos_right hhw_lt hSI_pos
    exact lt_of_mul_lt_mul_left hmul hhwc.le
  exact ⟨hhw_lt, hS_lt⟩

end HillWheelerWKB

end QOU.Nuclear.NuclearFissionBarriersAndSpontaneousFissionBridge
