/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Wave-13: Orbital `M1` Scissors Mode, Lo Iudice–Palumbo / Enders Sum Rule & Exact Quadratic-Deformation Scaling

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`m1_scissors_mode_and_enders_sum_rule_probe.py`:

1. **§1 — Exact Spherical Vanishing & Pure Isovector Character:**
   - Exact vanishing in doubly-magic spherical nuclei (`δ = 0 -> E_sc = 0 ∧ B(M1)_sc = 0`).
   - Exact pure-isoscalar vanishing (`g_p = g_n -> B(M1)_sc = 0`), charge-exchange symmetry,
     unit free-nucleon orbital factor `(1 - 0)² = 1`, and strict positivity for deformed nuclei.

2. **§2 — Exact Quadratic-Deformation Law (`B(M1)_sc ∝ δ²`) & Deformation-Independent `B(M1)_sc / B(E2)` Ratio:**
   - Proves exact `δ²` scaling of `B(M1)_sc` (`I_sc ∝ δ`, `E_sc ∝ δ`) and cubic `δ³` scaling
     of the energy-weighted scissors sum rule `m_1(sc) = E_sc B(M1)_sc`.
   - Proves the famous deformation-independent proportionality `B(M1)_sc / B(E2; 0⁺ -> 2⁺) = const`
     across an entire isotopic chain (`bm1_1 * be2_2 = bm1_2 * be2_1`).

3. **§3 — Exact Isospin `4 N Z ≤ A²` Bound & BCS Superfluid / Vortical Inertia Reduction:**
   - Proves `4 N Z ≤ A²` (equality iff `N = Z`) and exact cleared two-rotor relative inertia.
   - Proves BCS superfluid reduction `I_MB < I_rig -> B(M1)_MB < B(M1)_rig` and exact vortical
     Migdal–Belyaev sandwich `0 < I_MB - I_irrot < I_MB < I_rig`.

4. **§4 — Exact 2-Mode RPA Isovector Enhancement, Fragmentation Bound & Enders Collective `g`-Factor:**
   - Proves the exact 2-mode RPA frequency factor satisfies `1 < (2 + 2 b) / (2 + b) < 2` for `b > 0`
     (cleared: `2 + b < 2 + 2 b < 2 (2 + b)`).
   - Proves the exact RPA fragmentation factor satisfies `0 < (1 + b) / (2 + b) < 1` (cleared: `0 < 1 + b < 2 + b`)
     and `E_ISGQR² < E_IVGQR²`.
   - Proves for neutron-rich rotors (`Z < N`), the Enders collective `g`-factor satisfies `(2 Z)² < A²`,
     combining with superfluidity and RPA fragmentation to strictly reduce `B(M1)_sc` below the rigid rotor.

-- Ref: [loiudice1978] N. Lo Iudice, F. Palumbo, Phys. Rev. Lett. 41 (1978) 1532–1534
-- Ref: [bohle1984] D. Bohle, A. Richter, W. Steffen, A. E. L. Dieperink, N. Lo Iudice,
--   F. Palumbo, O. Scholten, Phys. Lett. B 137 (1984) 27–31
-- Ref: [lipparini1989] E. Lipparini, S. Stringari, Phys. Rep. 175 (1989) 103–261
-- Ref: [ziegler1990] W. Ziegler, C. Rangacharyulu, A. Richter, C. Spieler,
--   Phys. Rev. Lett. 65 (1990) 2515–2518
-- Ref: [loiudice1993] N. Lo Iudice, A. Richter, Phys. Lett. B 304 (1993) 193–197
-- Ref: [enders1999] J. Enders, H. Kaiser, P. von Neumann-Cosel, C. Rangacharyulu, A. Richter,
--   Phys. Rev. C 59 (1999) R1851–R1854
-- Ref: [enders2005] J. Enders, P. von Neumann-Cosel, C. Rangacharyulu, A. Richter,
--   Phys. Rev. C 71 (2005) 014306
-- Ref: [heyde2010] K. Heyde, P. von Neumann-Cosel, A. Richter, Rev. Mod. Phys. 82 (2010) 2365–2419
-/

set_option autoImplicit false

namespace QOU.Nuclear.M1ScissorsModeAndEndersSumRuleBridge

/-! ## §1. Exact Spherical Vanishing & Pure Isovector Character -/

section ScissorsAlgebra

variable {R : Type*} [CommRing R]

/-- Exact spherical vanishing of the scissors energy centroid (`δ = 0 -> E_sc = 0`). -/
theorem scissors_energy_vanishes_spherical (omegaBase delta : R) (hSph : delta = 0) :
    omegaBase * delta = 0 := by
  rw [hSph]
  ring

/-- Exact spherical vanishing of the scissors `B(M1)` strength (`δ = 0 -> B(M1)_sc = 0`). -/
theorem scissors_bm1_vanishes_spherical (cPref fNZ iSlope omegaBase delta gp gn : R)
    (hSph : delta = 0) :
    cPref * fNZ * (iSlope * delta) * (omegaBase * delta) * (gp - gn) ^ 2 = 0 := by
  rw [hSph]
  ring

/-- **Exact Pure-Isoscalar Vanishing Theorem (`g_p = g_n -> B(M1)_sc = 0`):**
When protons and neutrons share identical orbital `g`-factors, the scissors `M1` strength
vanishes identically, proving the mode is purely isovector proton-against-neutron counter-rotation. -/
theorem scissors_bm1_vanishes_isoscalar (cPref fNZ iSc eSc gp gn : R) (hIso : gp = gn) :
    cPref * fNZ * iSc * eSc * (gp - gn) ^ 2 = 0 := by
  rw [hIso]
  ring

/-- Free-nucleon orbital factor `(g_p^orb - g_n^orb)² = (1 - 0)² = 1` and charge-exchange invariance. -/
theorem scissors_orbital_g_unit_and_symm (gp gn : R) :
    ((1 : R) - 0) ^ 2 = 1 ∧ (gn - gp) ^ 2 = (gp - gn) ^ 2 := by
  constructor <;> ring

end ScissorsAlgebra

section ScissorsOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict positivity of `B(M1)_sc` for any deformed rotor with distinct proton/neutron orbital `g`-factors. -/
theorem scissors_bm1_strict_pos_deformed (cPref fNZ iSc eSc gp gn : R)
    (hC : 0 < cPref) (hF : 0 < fNZ) (hI : 0 < iSc) (hE : 0 < eSc) (hG : gp ≠ gn) :
    0 < cPref * fNZ * iSc * eSc * (gp - gn) ^ 2 := by
  have hsub : gp - gn ≠ 0 := sub_ne_zero.mpr hG
  have hsq : (0 : R) < (gp - gn) ^ 2 := by
    rcases lt_or_gt_of_ne hsub with hlt | hgt
    · rw [sq]
      exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]
      exact mul_pos hgt hgt
  exact mul_pos (mul_pos (mul_pos (mul_pos hC hF) hI) hE) hsq

end ScissorsOrder

/-! ## §2. Exact Quadratic-Deformation Scaling (`B(M1)_sc ∝ δ²`) & `B(M1) / B(E2)` Ratio -/

section QuadraticScalingAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Quadratic-Deformation Law (`B(M1)_sc ∝ δ²`):**
With `I_sc = iSlope * δ` and `E_sc = omegaBase * δ`, the scissors strength scales strictly
quadratically in the quadrupole deformation `δ`. -/
theorem scissors_bm1_quadratic_in_delta (cPref fNZ iSlope omegaBase gSq delta : R) :
    cPref * fNZ * (iSlope * delta) * (omegaBase * delta) * gSq =
      (cPref * fNZ * iSlope * omegaBase * gSq) * delta ^ 2 := by
  ring

/-- Exact cubic-deformation scaling of the energy-weighted scissors sum rule `m_1(sc) = E_sc B(M1)_sc`. -/
theorem scissors_m1_ewsr_cubic_in_delta (kM1 omegaBase delta : R) :
    (omegaBase * delta) * (kM1 * delta ^ 2) = (kM1 * omegaBase) * delta ^ 3 := by
  ring

/-- **Deformation-Independent `B(M1)_sc / B(E2; 0⁺ -> 2⁺)` Proportionality Theorem:**
Since both `B(M1)_sc = kM1 * δ²` and `B(E2; 0⁺ -> 2⁺) = kE2 * δ²` are quadratic in `δ`,
their ratio is strictly independent of deformation across an entire isotopic chain:
`B(M1)_1 * B(E2)_2 = B(M1)_2 * B(E2)_1` and `B(E2) * kM1 = B(M1) * kE2`. -/
theorem scissors_be2_ratio_deformation_independent (kM1 kE2 d1 d2 bm1_1 bm1_2 be2_1 be2_2 : R)
    (hM1 : bm1_1 = kM1 * d1 ^ 2) (hM2 : bm1_2 = kM1 * d2 ^ 2)
    (hE1 : be2_1 = kE2 * d1 ^ 2) (hE2 : be2_2 = kE2 * d2 ^ 2) :
    bm1_1 * be2_2 = bm1_2 * be2_1 ∧ be2_1 * kM1 = bm1_1 * kE2 := by
  rw [hM1, hM2, hE1, hE2]
  constructor <;> ring

end QuadraticScalingAlgebra

section QuadraticScalingOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict monotonicity of `B(M1)_sc = K δ²` with increasing quadrupole deformation `0 < δ_1 < δ_2`. -/
theorem scissors_bm1_strict_monotone_in_delta (kPref d1 d2 : R)
    (hK : 0 < kPref) (h1 : 0 < d1) (hLt : d1 < d2) :
    kPref * d1 ^ 2 < kPref * d2 ^ 2 := by
  have h2 : (0 : R) < d2 := lt_trans h1 hLt
  have hdiff : d2 ^ 2 - d1 ^ 2 = (d2 - d1) * (d2 + d1) := by ring
  have hsq : d1 ^ 2 < d2 ^ 2 := by
    have hp : (0 : R) < (d2 - d1) * (d2 + d1) := mul_pos (sub_pos.mpr hLt) (by linarith)
    linarith
  exact mul_lt_mul_of_pos_left hsq hK

end QuadraticScalingOrder

/-! ## §3. Isospin `4 N Z ≤ A²` Bound & Superfluid BCS / Vortical Inertia Reduction -/

section InertiaAlgebra

variable {R : Type*} [CommRing R]

/-- Exact cleared two-rotor relative inertia identity:
for `I_p = Z I_unit`, `I_n = N I_unit`, `A = N + Z`, and `(I_p + I_n) I_rel = I_p I_n`,
we have `4 A I_rel = (4 N Z) I_unit` (times `I_unit` cleared). -/
theorem scissors_relative_inertia_cleared (n z a iUnit iRel : R)
    (hA : a = n + z)
    (hRel : (z * iUnit + n * iUnit) * iRel = (z * iUnit) * (n * iUnit)) :
    iUnit * (4 * a * iRel) = iUnit * ((4 * n * z) * iUnit) := by
  rw [hA]
  linear_combination 4 * hRel

/-- Exact vortical-superfluid factorization of the Migdal–Belyaev scissors inertia:
for `I_MB = (1 - g) I_rig + g I_irr`, subtracting the irrotational flow leaves
`I_MB - I_irr = (1 - g) (I_rig - I_irr)`. -/
theorem scissors_vortical_inertia_factorization (g iRig iIrr : R) :
    ((1 - g) * iRig + g * iIrr) - iIrr = (1 - g) * (iRig - iIrr) := by
  ring

end InertiaAlgebra

section InertiaOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact isospin factor bound `4 N Z ≤ A²` with unique maximum at `N = Z`. -/
theorem scissors_isospin_factor_le_sq_and_eq_iff (n z a : R) (hA : a = n + z) :
    4 * n * z ≤ a ^ 2 ∧ (4 * n * z = a ^ 2 ↔ n = z) := by
  have hid : a ^ 2 - 4 * n * z = (n - z) ^ 2 := by
    rw [hA]
    ring
  have hsq : (0 : R) ≤ (n - z) ^ 2 := sq_nonneg (n - z)
  constructor
  · linarith
  · constructor <;> intro h
    · have hz : (n - z) ^ 2 = 0 := by linarith
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp hz)
    · rw [h, hA, h]
      ring

/-- **BCS Superfluid Reduction Theorem (`I_MB < I_rig -> B(M1)_MB < B(M1)_rig`):**
Pairing suppression of the moment of inertia strictly lowers `B(M1)_sc` below the rigid-rotor limit. -/
theorem scissors_superfluid_strict_reduction (kPref iMB iRig : R)
    (hK : 0 < kPref) (hLt : iMB < iRig) :
    kPref * iMB < kPref * iRig :=
  mul_lt_mul_of_pos_left hLt hK

/-- **Vortical-Superfluid Sandwich Theorem (`0 < I_vort < I_MB < I_rig`):**
For `0 < g < 1` and `0 < I_irr < I_rig`, the vortical scissors inertia `I_vort = I_MB - I_irr`
is strictly positive and strictly below `I_MB`, which in turn is strictly below `I_rig`. -/
theorem scissors_vortical_inertia_strict_sandwich (g iRig iIrr : R)
    (hg0 : 0 < g) (hg1 : g < 1) (hIrr0 : 0 < iIrr) (hLt : iIrr < iRig) :
    0 < ((1 - g) * iRig + g * iIrr) - iIrr ∧
    ((1 - g) * iRig + g * iIrr) - iIrr < (1 - g) * iRig + g * iIrr ∧
    (1 - g) * iRig + g * iIrr < iRig := by
  have h1 : (0 : R) < (1 - g) * (iRig - iIrr) := mul_pos (sub_pos.mpr hg1) (sub_pos.mpr hLt)
  have h2 : (0 : R) < g * (iRig - iIrr) := mul_pos hg0 (sub_pos.mpr hLt)
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith

/-- Consequent strict 3-tier hierarchy `B(M1)_vort < B(M1)_MB < B(M1)_rig`. -/
theorem scissors_three_tier_bm1_hierarchy (kPref g iRig iIrr : R)
    (hK : 0 < kPref) (hg0 : 0 < g) (hg1 : g < 1) (hIrr0 : 0 < iIrr) (hLt : iIrr < iRig) :
    kPref * (((1 - g) * iRig + g * iIrr) - iIrr) < kPref * ((1 - g) * iRig + g * iIrr) ∧
    kPref * ((1 - g) * iRig + g * iIrr) < kPref * iRig := by
  rcases scissors_vortical_inertia_strict_sandwich g iRig iIrr hg0 hg1 hIrr0 hLt with ⟨_, h12, h23⟩
  exact ⟨mul_lt_mul_of_pos_left h12 hK, mul_lt_mul_of_pos_left h23 hK⟩

end InertiaOrder

/-! ## §4. Exact 2-Mode RPA Enhancement, Fragmentation Bound & Enders Collective `g`-Factor -/

section RpaAndEndersOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact 2-Mode RPA Scissors Frequency Bounds (`1 < (2 + 2b) / (2 + b) < 2`):**
For any repulsive isovector quadrupole coupling `b > 0`, the exact RPA frequency ratio
`(2 + 2 b) / (2 + b)` strictly exceeds `1` and stays strictly below `2`. -/
theorem rpa_scissors_frequency_ratio_bounds (b : R) (hb : 0 < b) :
    2 + b < 2 + 2 * b ∧ 2 + 2 * b < 2 * (2 + b) := by
  constructor <;> linarith

/-- **Exact 2-Mode RPA Fragmentation Bound (`0 < ξ_frag² = (1 + b) / (2 + b) < 1`):**
For `b > 0`, the high-lying `IVGQR` always siphons a strictly positive fraction `1 / (2 + b)`
of the quadrupole-coupled strength, leaving `0 < 1 + b < 2 + b`. -/
theorem rpa_fragmentation_factor_bounds (b : R) (hb : 0 < b) :
    0 < 1 + b ∧ 1 + b < 2 + b := by
  constructor <;> linarith

/-- Repulsive isovector coupling `b > 0` pushes `E_IVGQR² = 2 (2 + b) (ħ ω_0)²` strictly above
`E_ISGQR² = 2 (ħ ω_0)²`. -/
theorem rpa_ivgqr_strictly_above_isgqr (b hw0 : R) (hb : 0 < b) (hW : 0 < hw0) :
    2 * hw0 ^ 2 < 2 * (2 + b) * hw0 ^ 2 := by
  have hsq : (0 : R) < hw0 ^ 2 := by rw [sq]; exact mul_pos hW hW
  have hdiff : 2 * (2 + b) * hw0 ^ 2 - 2 * hw0 ^ 2 = 2 * (1 + b) * hw0 ^ 2 := by ring
  have hp : (0 : R) < 2 * (1 + b) * hw0 ^ 2 := mul_pos (by linarith) hsq
  linarith

/-- **Enders Collective `g`-Factor Reduction in Neutron-Rich Nuclei (`Z < N -> (2 Z)² < A²`):**
For `0 < Z < N` and `A = N + Z`, the collective orbital `g`-factor squared `(2 Z / A)²`
is strictly below the bare free-nucleon value `1`, while reaching exact equality at `N = Z`. -/
theorem enders_collective_g_sq_lt_one_neutron_rich (z n a : R)
    (hZ : 0 < z) (hLt : z < n) (hA : a = n + z) :
    (2 * z) ^ 2 < a ^ 2 := by
  have hN : (0 : R) < n := lt_trans hZ hLt
  have hdiff : a ^ 2 - (2 * z) ^ 2 = (n - z) * (n + 3 * z) := by
    rw [hA]
    ring
  have hp : (0 : R) < (n - z) * (n + 3 * z) := mul_pos (sub_pos.mpr hLt) (by linarith)
  linarith

/-- Exact equality `(2 Z)² = A²` on symmetric `N = Z` nuclei. -/
theorem enders_collective_g_sq_eq_one_symmetric (z n a : R) (hA : a = n + z) (hSym : n = z) :
    (2 * z) ^ 2 = a ^ 2 := by
  rw [hA, hSym]
  ring

/-- **Combined Enders–Superfluid–RPA Strict Reduction Theorem:**
Combining superfluid/vortical inertia (`0 < iSc < iRig`), neutron-rich collective `g`-factor
(`(2 Z)² < A²`), and RPA fragmentation (`1 + b < 2 + b`), the Enders sum rule strictly reduces
`B(M1)_sc` below the bare rigid-rotor value (cleared form). -/
theorem enders_combined_strict_reduction_below_rigid
    (iSc iRig z n a b : R)
    (hI0 : 0 < iSc) (hILt : iSc < iRig)
    (hZ : 0 < z) (hZN : z < n) (hA : a = n + z) (hb : 0 < b) :
    iSc * (2 * z) ^ 2 * (1 + b) < iRig * a ^ 2 * (2 + b) := by
  have hg : (2 * z) ^ 2 < a ^ 2 := enders_collective_g_sq_lt_one_neutron_rich z n a hZ hZN hA
  have hf : 1 + b < 2 + b := (rpa_fragmentation_factor_bounds b hb).2
  have h2z2 : (0 : R) < (2 * z) ^ 2 := by
    rw [sq]
    exact mul_pos (by linarith) (by linarith)
  have ha2 : (0 : R) < a ^ 2 := lt_trans h2z2 hg
  have h1b : (0 : R) < 1 + b := by linarith
  have hRig : (0 : R) < iRig := lt_trans hI0 hILt
  have s1 : iSc * (2 * z) ^ 2 < iRig * (2 * z) ^ 2 := mul_lt_mul_of_pos_right hILt h2z2
  have s2 : iRig * (2 * z) ^ 2 < iRig * a ^ 2 := mul_lt_mul_of_pos_left hg hRig
  have s12 : iSc * (2 * z) ^ 2 < iRig * a ^ 2 := lt_trans s1 s2
  have s3 : iSc * (2 * z) ^ 2 * (1 + b) < iRig * a ^ 2 * (1 + b) := mul_lt_mul_of_pos_right s12 h1b
  have s4 : iRig * a ^ 2 * (1 + b) < iRig * a ^ 2 * (2 + b) :=
    mul_lt_mul_of_pos_left hf (mul_pos hRig ha2)
  exact lt_trans s3 s4

end RpaAndEndersOrder

end QOU.Nuclear.M1ScissorsModeAndEndersSumRuleBridge
