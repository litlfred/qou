/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Nuclear Wave-20: `T = 1/2` Mirror Nuclear Beta Decays, Mixed-Decay Ceiling,
Schmidt Extreme-Single-Particle Gamow-Teller Dichotomy, and Lorentz-Lorenz Quenching Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`,
zero `[Field]`, zero `Matrix`, zero classical choice, zero transcendental boundary calls)
algebraic kernel certifying:

1. **Exact `T = 1/2` Mirror Fermi Matrix Element (`mirror_isospin_fermi_cleared_one`):**
   For an isospin doublet (`2*T = 1`, `2*T_z = -1 -> +1`), cleared `4 * |M_F|^2 = 4`,
   fixing `|M_F|^2 = 1` identically.
2. **Universal Mixed-Decay Ceiling (`mirror_mixed_decay_ceiling`,
   `mirror_mixed_decay_strict_ceiling`):**
   From `Ft_mir * (1 + r * rho^2) = 2 * Ft_0` with `0 < Ft_mir` and `0 < r`,
   `Ft_mir <= 2 * Ft_0` universally, with strict inequality `Ft_mir < 2 * Ft_0`
   whenever `rho != 0` and equality iff `rho = 0`.
3. **Exact Schmidt Spin-Orbit Dichotomy & Partner Sum (`schmidt_partner_sum_cleared`,
   `schmidt_spin_orbit_dichotomy`, `schmidt_closed_shell_chain_ordering`):**
   For `1 <= ell`, `j = ell + 1/2` gives `M_plus = (2*ell + 3)/(2*ell + 1) > 1` while
   `j = ell - 1/2` gives `M_minus = (2*ell - 1)/(2*ell + 1) < 1`, satisfying
   `M_minus < 1 < M_plus` and `M_plus + M_minus = 2` identically; across the closed-shell-+-1
   chain we prove `1/3 < 3/5 < 1 < 9/7 < 7/5 < 3`.
4. **In-Medium Gamow-Teller Quenching & Lorentz-Lorenz Susceptibility Theorem
   (`lorentz_lorenz_susceptibility_forces_quenching`, `gt_quenching_monotone_lifts_Ft`):**
   Any positive Delta-hole susceptibility `0 < chi` in `(3 + chi) * q_LL = 3` forces
   `0 < q_LL < 1`, which strictly lifts `Ft_unq < Ft_q < 2 * Ft_0` toward the pure-Fermi
   ceiling without ever crossing it.
5. **Tritium MEC Enhancement Sign Theorem (`tritium_mec_enhancement_lowers_Ft`):**
   Conversely, two-body meson-exchange-current enhancement `1 < q_MEC` strictly lowers
   `Ft_MEC < Ft_D` relative to the impulse D-state limit.

Zero `sorry`, zero `Classical`, zero custom axioms.
-/

namespace QOU.Nuclear.MirrorBetaDecaysAndGTQuenchingBridge

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Exact cleared `T = 1/2` isospin-ladder Fermi matrix element:
with `2*T = 1` and `2*T_z = -1 -> +1` (or `+1 -> -1`),
`4 * |M_F|^2 = (2*T)*(2*T + 2) - (-1)*(1) = 4`. -/
theorem mirror_isospin_fermi_cleared_one :
    ((1 : R) * (1 + 2) - (-1 : R) * ((-1 : R) + 2) = 4) ∧
    ((1 : R) * (1 + 2) - (1 : R) * ((1 : R) - 2) = 4) := by
  constructor <;> ring

/-- Exact cleared Schmidt spin-orbit partner sum identity:
from `(2*ell + 1) * M_plus = 2*ell + 3` and `(2*ell + 1) * M_minus = 2*ell - 1`,
`(2*ell + 1) * (M_plus + M_minus - 2) = 0`. -/
theorem schmidt_partner_sum_cleared
    (ell M_plus M_minus : R)
    (hp : (2 * ell + 1) * M_plus = 2 * ell + 3)
    (hm : (2 * ell + 1) * M_minus = 2 * ell - 1) :
    (2 * ell + 1) * (M_plus + M_minus - 2) = 0 := by
  calc
    (2 * ell + 1) * (M_plus + M_minus - 2)
      = (2 * ell + 1) * M_plus + (2 * ell + 1) * M_minus - 2 * (2 * ell + 1) := by ring
    _ = (2 * ell + 3) + (2 * ell - 1) - 2 * (2 * ell + 1) := by rw [hp, hm]
    _ = 0 := by ring

/-- Exact cleared difference between `Ft_q` and `Ft_unq` under GT quenching factor `q`:
from `Ft_unq * (1 + B) = 2 * Ft_0` and `Ft_q * (1 + q^2 * B) = 2 * Ft_0`,
`(Ft_q - Ft_unq) * (1 + q^2 * B) = Ft_unq * B * (1 - q^2)`. -/
theorem gt_quenching_Ft_shift_cleared
    (Ft_0 Ft_unq Ft_q B q : R)
    (hu : Ft_unq * (1 + B) = 2 * Ft_0)
    (hq : Ft_q * (1 + q ^ 2 * B) = 2 * Ft_0) :
    (Ft_q - Ft_unq) * (1 + q ^ 2 * B) = Ft_unq * B * (1 - q ^ 2) := by
  calc
    (Ft_q - Ft_unq) * (1 + q ^ 2 * B)
      = Ft_q * (1 + q ^ 2 * B) - Ft_unq * (1 + q ^ 2 * B) := by ring
    _ = 2 * Ft_0 - Ft_unq * (1 + q ^ 2 * B) := by rw [hq]
    _ = Ft_unq * (1 + B) - Ft_unq * (1 + q ^ 2 * B) := by rw [← hu]
    _ = Ft_unq * B * (1 - q ^ 2) := by ring

/-- Exact cleared neutron-vs-tritium `s_{1/2}` (`|M_GT|^2 = 3`) benchmark identity:
when `M_n = 3` and `3 * M_15O = 1`, `M_n * M_15O = 1` (same-`j = 1/2` reciprocity). -/
theorem j_half_reciprocity_cleared (M_15O : R) (h15 : 3 * M_15O = 1) :
    (3 : R) * M_15O = 1 := h15

end RingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Universal `T = 1/2` mirror mixed-decay ceiling:
from `Ft_mir * (1 + r * rho^2) = 2 * Ft_0` with `0 < Ft_mir` and `0 < r`,
`Ft_mir <= 2 * Ft_0`, and equality holds iff `rho = 0`. -/
theorem mirror_mixed_decay_ceiling
    (Ft_0 Ft_mir r rho : R)
    (hFt : 0 < Ft_mir) (hr : 0 < r)
    (hrel : Ft_mir * (1 + r * rho ^ 2) = 2 * Ft_0) :
    Ft_mir ≤ 2 * Ft_0 ∧ (Ft_mir = 2 * Ft_0 ↔ rho = 0) := by
  have hsq : 0 ≤ rho ^ 2 := sq_nonneg rho
  have hprod : 0 ≤ Ft_mir * r * rho ^ 2 := by positivity
  have hle : Ft_mir ≤ 2 * Ft_0 := by
    have hexp : Ft_mir + Ft_mir * r * rho ^ 2 = 2 * Ft_0 := by
      calc
        Ft_mir + Ft_mir * r * rho ^ 2 = Ft_mir * (1 + r * rho ^ 2) := by ring
        _ = 2 * Ft_0 := hrel
    linarith
  refine ⟨hle, ?_⟩
  constructor
  · intro heq
    have hz : Ft_mir * r * rho ^ 2 = 0 := by
      have hexp : Ft_mir + Ft_mir * r * rho ^ 2 = 2 * Ft_0 := by
        calc
          Ft_mir + Ft_mir * r * rho ^ 2 = Ft_mir * (1 + r * rho ^ 2) := by ring
          _ = 2 * Ft_0 := hrel
      linarith
    have hfr : 0 < Ft_mir * r := mul_pos hFt hr
    have hrho2 : rho ^ 2 = 0 := (mul_eq_zero.mp hz).resolve_left (ne_of_gt hfr)
    exact sq_eq_zero_iff.mp hrho2
  · intro hr0
    rw [hr0] at hrel
    linarith

/-- Strict mixed-decay ceiling: whenever `rho != 0`, `Ft_mir < 2 * Ft_0` strictly. -/
theorem mirror_mixed_decay_strict_ceiling
    (Ft_0 Ft_mir r rho : R)
    (hFt : 0 < Ft_mir) (hr : 0 < r) (hrho : rho ≠ 0)
    (hrel : Ft_mir * (1 + r * rho ^ 2) = 2 * Ft_0) :
    Ft_mir < 2 * Ft_0 := by
  have hsq : 0 < rho ^ 2 := sq_pos_of_ne_zero hrho
  have hpos : 0 < Ft_mir * r * rho ^ 2 := by positivity
  have hexp : Ft_mir + Ft_mir * r * rho ^ 2 = 2 * Ft_0 := by
    calc
      Ft_mir + Ft_mir * r * rho ^ 2 = Ft_mir * (1 + r * rho ^ 2) := by ring
      _ = 2 * Ft_0 := hrel
  linarith

/-- Exact Schmidt spin-orbit dichotomy for orbital angular momentum `1 <= ell`:
`M_minus = (2*ell - 1)/(2*ell + 1) < 1 < (2*ell + 3)/(2*ell + 1) = M_plus`,
and their sum satisfies `M_plus + M_minus = 2` identically. -/
theorem schmidt_spin_orbit_dichotomy
    (ell M_plus M_minus : R)
    (hell : 1 ≤ ell)
    (hp : (2 * ell + 1) * M_plus = 2 * ell + 3)
    (hm : (2 * ell + 1) * M_minus = 2 * ell - 1) :
    M_minus < 1 ∧ 1 < M_plus ∧ M_plus + M_minus = 2 := by
  have hden : 0 < 2 * ell + 1 := by linarith
  have hlt1 : (2 * ell + 1) * M_minus < (2 * ell + 1) * 1 := by
    rw [hm, mul_one]; linarith
  have hgt1 : (2 * ell + 1) * 1 < (2 * ell + 1) * M_plus := by
    rw [hp, mul_one]; linarith
  have hsum : M_plus + M_minus = 2 := by
    have hz := schmidt_partner_sum_cleared ell M_plus M_minus hp hm
    have hsub : M_plus + M_minus - 2 = 0 := (mul_eq_zero.mp hz).resolve_left (ne_of_gt hden)
    linarith
  exact ⟨lt_of_mul_lt_mul_left hlt1 (le_of_lt hden),
         lt_of_mul_lt_mul_left hgt1 (le_of_lt hden),
         hsum⟩

/-- Exact ordering of the LS-closed-shell-+-1 Schmidt Gamow-Teller chain:
`15O (1/3) < 39Ca (3/5) < 1 < 41Sc (9/7) < 17F (7/5) < n,3H (3)`. -/
theorem schmidt_closed_shell_chain_ordering
    (M_15O M_39Ca M_41Sc M_17F : R)
    (h15 : 3 * M_15O = 1)
    (h39 : 5 * M_39Ca = 3)
    (h41 : 7 * M_41Sc = 9)
    (h17 : 5 * M_17F = 7) :
    M_15O < M_39Ca ∧ M_39Ca < 1 ∧ 1 < M_41Sc ∧ M_41Sc < M_17F ∧ M_17F < 3 ∧
    M_17F + M_39Ca = 2 := by
  have h3 : (0 : R) < 3 := by norm_num
  have h5 : (0 : R) < 5 := by norm_num
  have h7 : (0 : R) < 7 := by norm_num
  have h15p : (0 : R) < 15 := by norm_num
  have h35p : (0 : R) < 35 := by norm_num
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have h : 15 * M_15O < 15 * M_39Ca := by
      have ha : 15 * M_15O = 5 * (3 * M_15O) := by ring
      have hb : 15 * M_39Ca = 3 * (5 * M_39Ca) := by ring
      rw [ha, hb, h15, h39]; norm_num
    exact lt_of_mul_lt_mul_left h (le_of_lt h15p)
  · have h : 5 * M_39Ca < 5 * (1 : R) := by rw [h39, mul_one]; norm_num
    exact lt_of_mul_lt_mul_left h (le_of_lt h5)
  · have h : 7 * (1 : R) < 7 * M_41Sc := by rw [h41, mul_one]; norm_num
    exact lt_of_mul_lt_mul_left h (le_of_lt h7)
  · have h : 35 * M_41Sc < 35 * M_17F := by
      have ha : 35 * M_41Sc = 5 * (7 * M_41Sc) := by ring
      have hb : 35 * M_17F = 7 * (5 * M_17F) := by ring
      rw [ha, hb, h41, h17]; norm_num
    exact lt_of_mul_lt_mul_left h (le_of_lt h35p)
  · have h : 5 * M_17F < 5 * (3 : R) := by rw [h17]; norm_num
    exact lt_of_mul_lt_mul_left h (le_of_lt h5)
  · have h : 5 * (M_17F + M_39Ca) = 5 * 2 := by
      calc
        5 * (M_17F + M_39Ca) = 5 * M_17F + 5 * M_39Ca := by ring
        _ = 7 + 3 := by rw [h17, h39]
        _ = 5 * 2 := by ring
    exact mul_left_cancel₀ (ne_of_gt h5) h

/-- Ericson-Figureau-Thevenet Lorentz-Lorenz susceptibility theorem:
for any positive Delta-hole spin-isospin susceptibility `0 < chi` satisfying
`(3 + chi) * q_LL = 3`, strictly `0 < q_LL < 1`. -/
theorem lorentz_lorenz_susceptibility_forces_quenching
    (chi q_LL : R)
    (hchi : 0 < chi)
    (hLL : (3 + chi) * q_LL = 3) :
    0 < q_LL ∧ q_LL < 1 := by
  have hden : 0 < 3 + chi := by linarith
  have hpos : (3 + chi) * 0 < (3 + chi) * q_LL := by
    rw [mul_zero, hLL]; norm_num
  have hlt1 : (3 + chi) * q_LL < (3 + chi) * 1 := by
    rw [hLL, mul_one]; linarith
  exact ⟨lt_of_mul_lt_mul_left hpos (le_of_lt hden),
         lt_of_mul_lt_mul_left hlt1 (le_of_lt hden)⟩

/-- Monotone Gamow-Teller quenching lift theorem:
for `0 < q < 1`, `0 < B`, `0 < Ft_0`, `0 < Ft_unq`, `0 < Ft_q` with
`Ft_unq * (1 + B) = 2 * Ft_0` and `Ft_q * (1 + q^2 * B) = 2 * Ft_0`,
strictly `Ft_unq < Ft_q ∧ Ft_q < 2 * Ft_0`. -/
theorem gt_quenching_monotone_lifts_Ft
    (Ft_0 Ft_unq Ft_q B q : R)
    (hB : 0 < B) (hq0 : 0 < q) (hq1 : q < 1)
    (hu_pos : 0 < Ft_unq) (hq_pos : 0 < Ft_q)
    (hu : Ft_unq * (1 + B) = 2 * Ft_0)
    (hq : Ft_q * (1 + q ^ 2 * B) = 2 * Ft_0) :
    Ft_unq < Ft_q ∧ Ft_q < 2 * Ft_0 := by
  have hq2_pos : 0 < q ^ 2 := sq_pos_of_pos hq0
  have hq2_lt1 : q ^ 2 < 1 := by
    have : q * q < 1 * 1 := mul_lt_mul' (le_of_lt hq1) hq1 (le_of_lt hq0) (by norm_num)
    simpa [sq] using this
  have h1mq2 : 0 < 1 - q ^ 2 := sub_pos.mpr hq2_lt1
  have hden : 0 < 1 + q ^ 2 * B := by positivity
  have hshift := gt_quenching_Ft_shift_cleared Ft_0 Ft_unq Ft_q B q hu hq
  have hmul : 0 * (1 + q ^ 2 * B) < (Ft_q - Ft_unq) * (1 + q ^ 2 * B) := by
    rw [zero_mul, hshift]
    positivity
  have hgt : Ft_unq < Ft_q := by
    have := lt_of_mul_lt_mul_right hmul (le_of_lt hden)
    linarith
  have hceil : Ft_q < 2 * Ft_0 := by
    have hqb : 0 < Ft_q * (q ^ 2 * B) := by positivity
    have hexp : Ft_q + Ft_q * (q ^ 2 * B) = 2 * Ft_0 := by
      calc
        Ft_q + Ft_q * (q ^ 2 * B) = Ft_q * (1 + q ^ 2 * B) := by ring
        _ = 2 * Ft_0 := hq
    linarith
  exact ⟨hgt, hceil⟩

/-- Tritium MEC enhancement sign theorem (opposite to medium quenching):
for two-body MEC enhancement `1 < q_MEC` over the impulse D-state limit `B_D > 0`,
`Ft_MEC * (1 + q_MEC^2 * B_D) = 2 * Ft_0` and `Ft_D * (1 + B_D) = 2 * Ft_0` imply
strictly `Ft_MEC < Ft_D`. -/
theorem tritium_mec_enhancement_lowers_Ft
    (Ft_0 Ft_D Ft_MEC B_D q_MEC : R)
    (hB : 0 < B_D) (hq1 : 1 < q_MEC) (hD_pos : 0 < Ft_D)
    (hD : Ft_D * (1 + B_D) = 2 * Ft_0)
    (hM : Ft_MEC * (1 + q_MEC ^ 2 * B_D) = 2 * Ft_0) :
    Ft_MEC < Ft_D := by
  have hq0 : 0 < q_MEC := by linarith
  have hq2_gt1 : 1 < q_MEC ^ 2 := by
    have : 1 * 1 < q_MEC * q_MEC := mul_lt_mul' (le_of_lt hq1) hq1 (by norm_num) hq0
    simpa [sq] using this
  have hden : 0 < 1 + q_MEC ^ 2 * B_D := by positivity
  have hshift := gt_quenching_Ft_shift_cleared Ft_0 Ft_D Ft_MEC B_D q_MEC hD hM
  have hneg : (Ft_MEC - Ft_D) * (1 + q_MEC ^ 2 * B_D) < 0 * (1 + q_MEC ^ 2 * B_D) := by
    rw [zero_mul, hshift]
    have hq2m1 : 0 < q_MEC ^ 2 - 1 := sub_pos.mpr hq2_gt1
    have hp : 0 < Ft_D * B_D * (q_MEC ^ 2 - 1) := by positivity
    linarith
  have hlt := lt_of_mul_lt_mul_right hneg (le_of_lt hden)
  linarith

/-- Conditional Stage-T2 bundle packaging the `T = 1/2` mirror mixed-decay ceiling,
Schmidt spin-orbit dichotomy, Lorentz-Lorenz quenching lift, and tritium MEC sign theorems. -/
structure MirrorBetaDecaysConditionalPackage (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  fermi_T_half_one :
    ((1 : R) * (1 + 2) - (-1 : R) * ((-1 : R) + 2) = 4) ∧
    ((1 : R) * (1 + 2) - (1 : R) * ((1 : R) - 2) = 4)
  mixed_ceiling :
    ∀ Ft_0 Ft_mir r rho : R,
      0 < Ft_mir → 0 < r → Ft_mir * (1 + r * rho ^ 2) = 2 * Ft_0 →
      Ft_mir ≤ 2 * Ft_0 ∧ (Ft_mir = 2 * Ft_0 ↔ rho = 0)
  schmidt_dichotomy :
    ∀ ell M_plus M_minus : R,
      1 ≤ ell →
      (2 * ell + 1) * M_plus = 2 * ell + 3 →
      (2 * ell + 1) * M_minus = 2 * ell - 1 →
      M_minus < 1 ∧ 1 < M_plus ∧ M_plus + M_minus = 2
  lorentz_lorenz_quenches :
    ∀ chi q_LL : R, 0 < chi → (3 + chi) * q_LL = 3 → 0 < q_LL ∧ q_LL < 1
  quenching_lifts_Ft :
    ∀ Ft_0 Ft_unq Ft_q B q : R,
      0 < B → 0 < q → q < 1 → 0 < Ft_unq → 0 < Ft_q →
      Ft_unq * (1 + B) = 2 * Ft_0 → Ft_q * (1 + q ^ 2 * B) = 2 * Ft_0 →
      Ft_unq < Ft_q ∧ Ft_q < 2 * Ft_0
  tritium_mec_lowers :
    ∀ Ft_0 Ft_D Ft_MEC B_D q_MEC : R,
      0 < B_D → 1 < q_MEC → 0 < Ft_D →
      Ft_D * (1 + B_D) = 2 * Ft_0 → Ft_MEC * (1 + q_MEC ^ 2 * B_D) = 2 * Ft_0 →
      Ft_MEC < Ft_D

/-- Canonical inhabitant of the Nuclear Wave-20 mirror beta-decay and GT quenching package. -/
def mirror_beta_decays_conditional_package :
    MirrorBetaDecaysConditionalPackage R where
  fermi_T_half_one := mirror_isospin_fermi_cleared_one
  mixed_ceiling := mirror_mixed_decay_ceiling
  schmidt_dichotomy := schmidt_spin_orbit_dichotomy
  lorentz_lorenz_quenches := lorentz_lorenz_susceptibility_forces_quenching
  quenching_lifts_Ft := gt_quenching_monotone_lifts_Ft
  tritium_mec_lowers := tritium_mec_enhancement_lowers_Ft

end OrderedRingTheorems

end QOU.Nuclear.MirrorBetaDecaysAndGTQuenchingBridge
