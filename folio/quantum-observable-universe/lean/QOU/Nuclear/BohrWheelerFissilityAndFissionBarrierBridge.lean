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
# Nuclear Wave-16: Bohr-Wheeler Liquid-Drop Fissility, Critical `(Z^2/A)_crit`,
Actinide Fission Barriers, and Superheavy Shell-Stabilization Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`,
zero `[Field]`, zero `Matrix`, zero classical choice, zero transcendental boundary calls)
algebraic kernel certifying:

1. **Exact Bohr-Wheeler Quadrupole Deformation Energy Expansion
   (`bohr_wheeler_quadrupole_energy_cleared`):**
   From cleared surface/Coulomb quadrupole shifts `5 * dE_S = 2 * E_S * a2^2`,
   `5 * dE_C = -(E_C * a2^2)` and fissility `2 * E_S * x = E_C`,
   exact elimination proves `5 * (dE_S + dE_C) = 2 * E_S * (1 - x) * a2^2`.
2. **Exact Fissility Trichotomy & Critical `(Z^2/A)_crit` Theorem
   (`bohr_wheeler_fissility_trichotomy`, `bohr_wheeler_critical_z2_over_a_cleared`,
   `surface_asymmetry_lowers_critical_z2_over_a`):**
   For `E_S > 0` and nonzero quadrupole distortion `a2 != 0`,
   `x < 1 <-> dE > 0`, `x = 1 <-> dE = 0`, and `x > 1 <-> dE < 0`, with exact
   asymmetry-corrected critical limit `a_C * Z^2 = 2 * a_S * (1 - kappa_S * I^2) * A`
   at `x = 1`.
3. **Exact Bohr-Wheeler (1939) Cubic & Cohen-Swiatecki (1963) Quartic Saddle-Point
   Barrier Theorems (`bohr_wheeler_cubic_barrier_pos_and_vanishing`,
   `bohr_wheeler_cubic_barrier_strict_antitone`,
   `cohen_swiatecki_quartic_barrier_sandwich`):**
   Near `x -> 1-`, `135 * B_BW = 98 * E_S * (1 - x)^3` is strictly positive for `x < 1`,
   strictly antitone in `x < 1`, vanishes identically at `x = 1`, and strictly bounds
   the Cohen-Swiatecki quartic saddle `34425 * B_SW4 = (24990 * (1 - x)^3 - 11368 * (1 - x)^4) * E_S`
   from above (`0 < B_SW4 < B_BW`) for all `0 < x < 1`.
4. **Exact Strutinsky Superheavy Island Existence Theorem
   (`strutinsky_superheavy_island_existence`,
   `strutinsky_saddle_bump_enhances_topographic_barrier`):**
   For total macro-micro barrier `B_tot = B_LD - E_sh_gs + E_sh_sp`, even when the
   liquid-drop barrier vanishes (`B_LD = 0`, `x >= 1`), shell closure `E_sh_gs < 0 <= E_sh_sp`
   strictly guarantees `0 < B_tot`, and any positive saddle-point shell bump `0 < E_sh_sp`
   strictly lifts `B_tot` above the Myers-Swiatecki topographic barrier `B_LD - E_sh_gs`.
5. **Exact Spontaneous Fission vs Alpha-Decay Branching Dominance Theorem
   (`sf_vs_alpha_branching_dominance`):**
   Alpha decay exceeds 50% branching (`2 * b_alpha > 1`) and dominates superheavy
   synthesis detection iff `T_alpha < T_SF` (connecting directly to Nuclear Wave-12).

Zero `sorry`, zero `Classical`, zero custom axioms.
-/

namespace QOU.Nuclear.BohrWheelerFissilityAndFissionBarrierBridge

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Exact Bohr-Wheeler (1939) quadrupole deformation energy cleared identity:
from `5 * dE_S = 2 * E_S * a2^2`, `5 * dE_C = -(E_C * a2^2)`, and fissility
`2 * E_S * x = E_C`, the total quadrupole deformation shift satisfies
`5 * (dE_S + dE_C) = 2 * E_S * (1 - x) * a2^2`. -/
theorem bohr_wheeler_quadrupole_energy_cleared
    (E_S E_C x a2 dE_S dE_C : R)
    (hx : 2 * E_S * x = E_C)
    (hS : 5 * dE_S = 2 * E_S * a2 ^ 2)
    (hC : 5 * dE_C = -(E_C * a2 ^ 2)) :
    5 * (dE_S + dE_C) = 2 * E_S * (1 - x) * a2 ^ 2 := by
  calc
    5 * (dE_S + dE_C) = 5 * dE_S + 5 * dE_C := by ring
    _ = 2 * E_S * a2 ^ 2 + -(E_C * a2 ^ 2) := by rw [hS, hC]
    _ = 2 * E_S * a2 ^ 2 - (2 * E_S * x) * a2 ^ 2 := by rw [← hx]; ring
    _ = 2 * E_S * (1 - x) * a2 ^ 2 := by ring

/-- Exact cleared critical `(Z^2 / A)_crit` fissility identity:
given surface energy `E_S = a_S * (1 - kappa_S * I2) * A23`, Coulomb energy
`E_C * A13 = a_C * Z^2`, mass-number cube-root product `A23 * A13 = A`, and fissility
`2 * E_S * x = E_C`, exact clearing gives
`a_C * Z^2 = 2 * a_S * (1 - kappa_S * I2) * A * x`. -/
theorem bohr_wheeler_critical_z2_over_a_cleared
    (E_S E_C x a_S a_C kappa_S I2 Z A A13 A23 : R)
    (hES : E_S = a_S * (1 - kappa_S * I2) * A23)
    (hEC : E_C * A13 = a_C * Z ^ 2)
    (hA : A23 * A13 = A)
    (hx : 2 * E_S * x = E_C) :
    a_C * Z ^ 2 = 2 * a_S * (1 - kappa_S * I2) * A * x := by
  calc
    a_C * Z ^ 2 = E_C * A13 := by rw [hEC]
    _ = (2 * E_S * x) * A13 := by rw [← hx]
    _ = 2 * (a_S * (1 - kappa_S * I2) * A23) * x * A13 := by rw [hES]
    _ = 2 * a_S * (1 - kappa_S * I2) * (A23 * A13) * x := by ring
    _ = 2 * a_S * (1 - kappa_S * I2) * A * x := by rw [hA]

/-- Exact cleared difference between Bohr-Wheeler (1939) cubic saddle barrier
`135 * B_BW = 98 * E_S * (1 - x)^3` and Cohen-Swiatecki (1963) quartic saddle barrier
`34425 * B_SW4 = (24990 * (1 - x)^3 - 11368 * (1 - x)^4) * E_S`:
noting `255 * 135 = 34425` and `255 * 98 = 24990`, exact clearing gives
`34425 * (B_BW - B_SW4) = 11368 * E_S * (1 - x)^4`. -/
theorem bohr_wheeler_minus_cohen_swiatecki_cleared
    (E_S x B_BW B_SW4 : R)
    (hBW : 135 * B_BW = 98 * E_S * (1 - x) ^ 3)
    (hSW : 34425 * B_SW4 = (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4) * E_S) :
    34425 * (B_BW - B_SW4) = 11368 * E_S * (1 - x) ^ 4 := by
  calc
    34425 * (B_BW - B_SW4) = 255 * (135 * B_BW) - 34425 * B_SW4 := by ring
    _ = 255 * (98 * E_S * (1 - x) ^ 3) - (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4) * E_S := by
      rw [hBW, hSW]
    _ = 11368 * E_S * (1 - x) ^ 4 := by ring

/-- Exact Strutinsky macro-micro barrier decomposition relative to Myers-Swiatecki
topographic barrier `B_topo = B_LD - E_sh_gs`:
`(B_LD - E_sh_gs + E_sh_sp) - (B_LD - E_sh_gs) = E_sh_sp`. -/
theorem strutinsky_barrier_minus_topographic
    (B_LD E_sh_gs E_sh_sp : R) :
    (B_LD - E_sh_gs + E_sh_sp) - (B_LD - E_sh_gs) = E_sh_sp := by
  ring

/-- Exact cleared branching-ratio complement identity for alpha vs spontaneous fission:
from `b_alpha * (lam_a + lam_sf) = lam_a`, clearing gives
`(2 * b_alpha - 1) * (lam_a + lam_sf) = lam_a - lam_sf`. -/
theorem branching_excess_cleared
    (b_alpha lam_a lam_sf : R)
    (hb : b_alpha * (lam_a + lam_sf) = lam_a) :
    (2 * b_alpha - 1) * (lam_a + lam_sf) = lam_a - lam_sf := by
  calc
    (2 * b_alpha - 1) * (lam_a + lam_sf)
      = 2 * (b_alpha * (lam_a + lam_sf)) - (lam_a + lam_sf) := by ring
    _ = 2 * lam_a - (lam_a + lam_sf) := by rw [hb]
    _ = lam_a - lam_sf := by ring

end RingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact Bohr-Wheeler Fissility Trichotomy Theorem:
for positive spherical surface energy `E_S > 0` and nonzero quadrupole distortion
`a2 != 0`, the total quadrupole deformation energy `dE = dE_S + dE_C` obeys:
- `x < 1 <-> 0 < dE` (metastable against prompt spherical fission),
- `x = 1 <-> dE = 0` (exact Bohr-Wheeler liquid-drop collapse point),
- `1 < x <-> dE < 0` (zero liquid-drop barrier, prompt spherical instability). -/
theorem bohr_wheeler_fissility_trichotomy
    (E_S E_C x a2 dE_S dE_C : R)
    (hES : 0 < E_S) (ha2 : a2 ≠ 0)
    (hx : 2 * E_S * x = E_C)
    (hS : 5 * dE_S = 2 * E_S * a2 ^ 2)
    (hC : 5 * dE_C = -(E_C * a2 ^ 2)) :
    (x < 1 ↔ 0 < dE_S + dE_C) ∧
    (x = 1 ↔ dE_S + dE_C = 0) ∧
    (1 < x ↔ dE_S + dE_C < 0) := by
  have h5 : (0 : R) < 5 := by norm_num
  have hsq : 0 < a2 ^ 2 := sq_pos_of_ne_zero ha2
  have hfac : 0 < 2 * E_S * a2 ^ 2 := by positivity
  have hcl := bohr_wheeler_quadrupole_energy_cleared E_S E_C x a2 dE_S dE_C hx hS hC
  have hcl' : 5 * (dE_S + dE_C) = (2 * E_S * a2 ^ 2) * (1 - x) := by linarith
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hlt
      have h1x : 0 < 1 - x := sub_pos.mpr hlt
      have hpos : 5 * 0 < 5 * (dE_S + dE_C) := by
        rw [mul_zero, hcl']
        exact mul_pos hfac h1x
      exact lt_of_mul_lt_mul_left hpos (le_of_lt h5)
    · intro hpos
      have h5pos : (2 * E_S * a2 ^ 2) * 0 < (2 * E_S * a2 ^ 2) * (1 - x) := by
        rw [mul_zero, ← hcl']
        exact mul_pos h5 hpos
      have h1x : 0 < 1 - x := lt_of_mul_lt_mul_left h5pos (le_of_lt hfac)
      linarith
  · constructor
    · intro heq
      have h5z : 5 * (dE_S + dE_C) = 0 := by rw [hcl', heq]; ring
      rcases mul_eq_zero.mp h5z with h50 | hd0
      · linarith
      · exact hd0
    · intro hd0
      have hz : (2 * E_S * a2 ^ 2) * (1 - x) = 0 := by rw [← hcl', hd0, mul_zero]
      rcases mul_eq_zero.mp hz with hf0 | h1x0
      · linarith
      · linarith
  · constructor
    · intro hgt
      have h1x : 1 - x < 0 := by linarith
      have hneg : 5 * (dE_S + dE_C) < 5 * 0 := by
        rw [mul_zero, hcl']
        exact mul_neg_of_pos_of_neg hfac h1x
      exact lt_of_mul_lt_mul_left hneg (le_of_lt h5)
    · intro hneg
      have h5neg : (2 * E_S * a2 ^ 2) * (1 - x) < (2 * E_S * a2 ^ 2) * 0 := by
        rw [mul_zero, ← hcl']
        exact mul_neg_of_pos_of_neg h5 hneg
      have h1x : 1 - x < 0 := lt_of_mul_lt_mul_left h5neg (le_of_lt hfac)
      linarith

/-- Surface isospin asymmetry strictly lowers the critical fissility limit `(Z^2/A)_crit`:
for `a_S > 0`, `a_C > 0`, `kappa_S > 0`, `I2 > 0`, if `a_C * C_sym = 2 * a_S` and
`a_C * C_asym = 2 * a_S * (1 - kappa_S * I2)`, then `C_asym < C_sym` strictly. -/
theorem surface_asymmetry_lowers_critical_z2_over_a
    (a_S a_C kappa_S I2 C_sym C_asym : R)
    (haS : 0 < a_S) (haC : 0 < a_C) (hk : 0 < kappa_S) (hI2 : 0 < I2)
    (hsym : a_C * C_sym = 2 * a_S)
    (hasym : a_C * C_asym = 2 * a_S * (1 - kappa_S * I2)) :
    C_asym < C_sym := by
  have hdrop : 0 < 2 * a_S * (kappa_S * I2) := by positivity
  have hlt : a_C * C_asym < a_C * C_sym := by
    rw [hasym, hsym]
    linarith
  exact lt_of_mul_lt_mul_left hlt (le_of_lt haC)

/-- Bohr-Wheeler (1939) cubic saddle-point barrier positivity for `x < 1` and exact
vanishing at `x = 1`: from `135 * B_BW = 98 * E_S * (1 - x)^3` with `E_S > 0`,
`x < 1 -> 0 < B_BW` and `x = 1 -> B_BW = 0`. -/
theorem bohr_wheeler_cubic_barrier_pos_and_vanishing
    (E_S x B_BW : R)
    (hES : 0 < E_S)
    (hBW : 135 * B_BW = 98 * E_S * (1 - x) ^ 3) :
    (x < 1 → 0 < B_BW) ∧ (x = 1 → B_BW = 0) := by
  have h135 : (0 : R) < 135 := by norm_num
  refine ⟨?_, ?_⟩
  · intro hxlt
    have h1x : 0 < 1 - x := sub_pos.mpr hxlt
    have hpos : 135 * 0 < 135 * B_BW := by
      rw [mul_zero, hBW]
      have hcube : 0 < (1 - x) ^ 3 := pow_pos h1x 3
      positivity
    exact lt_of_mul_lt_mul_left hpos (le_of_lt h135)
  · intro hxeq
    have hz : 135 * B_BW = 0 := by rw [hBW, hxeq]; ring
    rcases mul_eq_zero.mp hz with h1350 | hB0
    · linarith
    · exact hB0

/-- Strict monotonicity of the Bohr-Wheeler cubic barrier in fissility `x < 1`:
for `E_S > 0` and `x_1 < x_2 < 1`, the higher-fissility nucleus has strictly lower
liquid-drop barrier (`B_2 < B_1`). -/
theorem bohr_wheeler_cubic_barrier_strict_antitone
    (E_S x_1 x_2 B_1 B_2 : R)
    (hES : 0 < E_S) (hx12 : x_1 < x_2) (hx2 : x_2 < 1)
    (hB1 : 135 * B_1 = 98 * E_S * (1 - x_1) ^ 3)
    (hB2 : 135 * B_2 = 98 * E_S * (1 - x_2) ^ 3) :
    B_2 < B_1 := by
  have h135 : (0 : R) < 135 := by norm_num
  have hy2 : 0 < 1 - x_2 := sub_pos.mpr hx2
  have hy12 : 1 - x_2 < 1 - x_1 := by linarith
  have hy1 : 0 < 1 - x_1 := lt_trans hy2 hy12
  have hdiff_y : 0 < (1 - x_1) - (1 - x_2) := sub_pos.mpr hy12
  have hquad : 0 < (1 - x_1) ^ 2 + (1 - x_1) * (1 - x_2) + (1 - x_2) ^ 2 := by positivity
  have hcube_diff :
      (1 - x_1) ^ 3 - (1 - x_2) ^ 3
      = ((1 - x_1) - (1 - x_2)) * ((1 - x_1) ^ 2 + (1 - x_1) * (1 - x_2) + (1 - x_2) ^ 2) := by
    ring
  have hcpos : 0 < (1 - x_1) ^ 3 - (1 - x_2) ^ 3 := by
    rw [hcube_diff]; exact mul_pos hdiff_y hquad
  have hlt : 135 * B_2 < 135 * B_1 := by
    rw [hB1, hB2]
    have h98 : 0 < 98 * E_S := by positivity
    have := mul_pos h98 hcpos
    linarith
  exact lt_of_mul_lt_mul_left hlt (le_of_lt h135)

/-- Exact Cohen-Swiatecki (1963) quartic barrier sandwich theorem:
for `E_S > 0` and `0 < x < 1`, the quartic saddle barrier
`34425 * B_SW4 = (24990 * (1 - x)^3 - 11368 * (1 - x)^4) * E_S` strictly satisfies
`0 < B_SW4 ∧ B_SW4 < B_BW` (positive and strictly below the cubic Bohr-Wheeler saddle). -/
theorem cohen_swiatecki_quartic_barrier_sandwich
    (E_S x B_BW B_SW4 : R)
    (hES : 0 < E_S) (hxpos : 0 < x) (hxlt : x < 1)
    (hBW : 135 * B_BW = 98 * E_S * (1 - x) ^ 3)
    (hSW : 34425 * B_SW4 = (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4) * E_S) :
    0 < B_SW4 ∧ B_SW4 < B_BW := by
  have h34425 : (0 : R) < 34425 := by norm_num
  have h1x : 0 < 1 - x := sub_pos.mpr hxlt
  have h1x_lt1 : 1 - x < 1 := by linarith
  have hcube : 0 < (1 - x) ^ 3 := pow_pos h1x 3
  have hquad : 0 < (1 - x) ^ 4 := pow_pos h1x 4
  refine ⟨?_, ?_⟩
  · have hlin : 0 < 24990 - 11368 * (1 - x) := by linarith
    have hfac : (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4) * E_S
        = (24990 - 11368 * (1 - x)) * (1 - x) ^ 3 * E_S := by ring
    have hpos : 34425 * 0 < 34425 * B_SW4 := by
      rw [mul_zero, hSW, hfac]
      exact mul_pos (mul_pos hlin hcube) hES
    exact lt_of_mul_lt_mul_left hpos (le_of_lt h34425)
  · have hdiff := bohr_wheeler_minus_cohen_swiatecki_cleared E_S x B_BW B_SW4 hBW hSW
    have hpos : 34425 * 0 < 34425 * (B_BW - B_SW4) := by
      rw [mul_zero, hdiff]
      positivity
    have hsub : 0 < B_BW - B_SW4 := lt_of_mul_lt_mul_left hpos (le_of_lt h34425)
    linarith

/-- Exact Strutinsky Superheavy Island Existence Theorem:
for total macro-micro fission barrier `B_tot = B_LD - E_sh_gs + E_sh_sp`, even when the
macroscopic liquid-drop barrier vanishes identically (`B_LD = 0`, supercritical `x >= 1`),
quantum shell stabilization of the ground state (`E_sh_gs < 0`) with non-negative
saddle-point shell correction (`0 <= E_sh_sp`) strictly guarantees `0 < B_tot`. -/
theorem strutinsky_superheavy_island_existence
    (B_LD E_sh_gs E_sh_sp : R)
    (hLD : B_LD = 0)
    (hgs : E_sh_gs < 0)
    (hsp : 0 ≤ E_sh_sp) :
    0 < B_LD - E_sh_gs + E_sh_sp := by
  linarith

/-- Exact saddle-point shell-bump enhancement over the Myers-Swiatecki topographic barrier:
whenever `0 < E_sh_sp`, the full PES barrier `B_LD - E_sh_gs + E_sh_sp` strictly exceeds
the topographic barrier `B_LD - E_sh_gs`. -/
theorem strutinsky_saddle_bump_enhances_topographic_barrier
    (B_LD E_sh_gs E_sh_sp : R)
    (hsp : 0 < E_sh_sp) :
    B_LD - E_sh_gs < B_LD - E_sh_gs + E_sh_sp := by
  linarith

/-- Exact Spontaneous Fission vs Alpha-Decay Branching Dominance Theorem:
for positive half-lives `T_alpha > 0`, `T_SF > 0`, positive decay-rate constant `c2 > 0`
with cleared relations `lam_a * T_alpha = c2`, `lam_sf * T_SF = c2`, and alpha branching
ratio `b_alpha * (lam_a + lam_sf) = lam_a`:
`T_alpha < T_SF <-> lam_sf < lam_a` and `T_alpha < T_SF <-> 1 < 2 * b_alpha`. -/
theorem sf_vs_alpha_branching_dominance
    (T_alpha T_SF lam_a lam_sf b_alpha c2 : R)
    (hTa : 0 < T_alpha) (hTsf : 0 < T_SF) (hc2 : 0 < c2)
    (ha : lam_a * T_alpha = c2)
    (hsf : lam_sf * T_SF = c2)
    (hb : b_alpha * (lam_a + lam_sf) = lam_a) :
    (T_alpha < T_SF ↔ lam_sf < lam_a) ∧
    (T_alpha < T_SF ↔ 1 < 2 * b_alpha) := by
  have hlama : 0 < lam_a := by
    have h1 : 0 * T_alpha < lam_a * T_alpha := by rw [zero_mul, ha]; exact hc2
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hTa)
  have hlamsf : 0 < lam_sf := by
    have h1 : 0 * T_SF < lam_sf * T_SF := by rw [zero_mul, hsf]; exact hc2
    exact lt_of_mul_lt_mul_right h1 (le_of_lt hTsf)
  have hsum : 0 < lam_a + lam_sf := add_pos hlama hlamsf
  have h_rate_iff : T_alpha < T_SF ↔ lam_sf < lam_a := by
    constructor
    · intro hlt
      have h1 : lam_sf * T_alpha < lam_sf * T_SF := mul_lt_mul_of_pos_left hlt hlamsf
      have h2 : lam_sf * T_alpha < lam_a * T_alpha := by linarith
      exact lt_of_mul_lt_mul_right h2 (le_of_lt hTa)
    · intro hlt
      have h1 : lam_sf * T_alpha < lam_a * T_alpha := mul_lt_mul_of_pos_right hlt hTa
      have h2 : lam_sf * T_alpha < lam_sf * T_SF := by linarith
      exact lt_of_mul_lt_mul_left h2 (le_of_lt hlamsf)
  have h_br_iff : lam_sf < lam_a ↔ 1 < 2 * b_alpha := by
    have hcl := branching_excess_cleared b_alpha lam_a lam_sf hb
    constructor
    · intro hlt
      have hpos : 0 * (lam_a + lam_sf) < (2 * b_alpha - 1) * (lam_a + lam_sf) := by
        rw [zero_mul, hcl]; linarith
      have h1 : 0 < 2 * b_alpha - 1 := lt_of_mul_lt_mul_right hpos (le_of_lt hsum)
      linarith
    · intro hgt
      have hpos : 0 < (2 * b_alpha - 1) * (lam_a + lam_sf) := mul_pos (by linarith) hsum
      rw [hcl] at hpos
      linarith
  exact ⟨h_rate_iff, h_rate_iff.trans h_br_iff⟩

/-- Conditional Stage-T2 package bundling the exact Bohr-Wheeler fissility trichotomy,
cubic/quartic saddle barriers, Strutinsky superheavy island existence, and SF vs alpha
branching dominance theorems. -/
structure BohrWheelerFissilityConditionalPackage (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  quadrupole_expansion :
    ∀ E_S E_C x a2 dE_S dE_C : R,
      2 * E_S * x = E_C → 5 * dE_S = 2 * E_S * a2 ^ 2 → 5 * dE_C = -(E_C * a2 ^ 2) →
      5 * (dE_S + dE_C) = 2 * E_S * (1 - x) * a2 ^ 2
  fissility_trichotomy :
    ∀ E_S E_C x a2 dE_S dE_C : R,
      0 < E_S → a2 ≠ 0 → 2 * E_S * x = E_C →
      5 * dE_S = 2 * E_S * a2 ^ 2 → 5 * dE_C = -(E_C * a2 ^ 2) →
      (x < 1 ↔ 0 < dE_S + dE_C) ∧ (x = 1 ↔ dE_S + dE_C = 0) ∧ (1 < x ↔ dE_S + dE_C < 0)
  asymmetry_lowers_z2_over_a_crit :
    ∀ a_S a_C kappa_S I2 C_sym C_asym : R,
      0 < a_S → 0 < a_C → 0 < kappa_S → 0 < I2 →
      a_C * C_sym = 2 * a_S → a_C * C_asym = 2 * a_S * (1 - kappa_S * I2) →
      C_asym < C_sym
  cubic_barrier_antitone :
    ∀ E_S x_1 x_2 B_1 B_2 : R,
      0 < E_S → x_1 < x_2 → x_2 < 1 →
      135 * B_1 = 98 * E_S * (1 - x_1) ^ 3 → 135 * B_2 = 98 * E_S * (1 - x_2) ^ 3 →
      B_2 < B_1
  quartic_barrier_sandwich :
    ∀ E_S x B_BW B_SW4 : R,
      0 < E_S → 0 < x → x < 1 →
      135 * B_BW = 98 * E_S * (1 - x) ^ 3 →
      34425 * B_SW4 = (24990 * (1 - x) ^ 3 - 11368 * (1 - x) ^ 4) * E_S →
      0 < B_SW4 ∧ B_SW4 < B_BW
  superheavy_island_existence :
    ∀ B_LD E_sh_gs E_sh_sp : R,
      B_LD = 0 → E_sh_gs < 0 → 0 ≤ E_sh_sp → 0 < B_LD - E_sh_gs + E_sh_sp
  sf_vs_alpha_dominance :
    ∀ T_alpha T_SF lam_a lam_sf b_alpha c2 : R,
      0 < T_alpha → 0 < T_SF → 0 < c2 →
      lam_a * T_alpha = c2 → lam_sf * T_SF = c2 →
      b_alpha * (lam_a + lam_sf) = lam_a →
      (T_alpha < T_SF ↔ lam_sf < lam_a) ∧ (T_alpha < T_SF ↔ 1 < 2 * b_alpha)

/-- Canonical inhabitant of the Nuclear Wave-16 Bohr-Wheeler fissility & fission barrier package. -/
def bohr_wheeler_fissility_conditional_package :
    BohrWheelerFissilityConditionalPackage R where
  quadrupole_expansion := bohr_wheeler_quadrupole_energy_cleared
  fissility_trichotomy := bohr_wheeler_fissility_trichotomy
  asymmetry_lowers_z2_over_a_crit := surface_asymmetry_lowers_critical_z2_over_a
  cubic_barrier_antitone := bohr_wheeler_cubic_barrier_strict_antitone
  quartic_barrier_sandwich := cohen_swiatecki_quartic_barrier_sandwich
  superheavy_island_existence := strutinsky_superheavy_island_existence
  sf_vs_alpha_dominance := sf_vs_alpha_branching_dominance

end OrderedRingTheorems

end QOU.Nuclear.BohrWheelerFissilityAndFissionBarrierBridge
