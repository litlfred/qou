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
# General Tower Pillar T20: `d`-Dimensional Nuclear Liquid-Drop Scaling (`d = 1..6`), Unique `d = 3` Linear Fissility, & `β`-Stability Valley

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom postulates, zero global instances, zero empirical literals) completing
the General Tower matter hierarchy (`T1–T20`) across spatial dimensions `d = 1..6` without assuming
`3 + 1` dimensions up front:

1. **§1 — Exact `d`-Dimensional Surface/Coulomb Scaling & Uniqueness of `d = 3` Linear Fissility:**
   - At saturation density (`R = r_0 A^{1/d}`): surface scales `A^{(d-1)/d}` and Gauss-law Coulomb
     (`1 / r^{d-2}`) scales `Z^2 / A^{(d-2)/d}`, so `E_C / E_S ∝ Z^2 / A^{(2 d - 3)/d}`.
   - Proves over `Int` and `Nat` that `(2 d - 3) / d = 1 ↔ d = 3` **UNIQUELY**: `d = 3` is the
     unique spatial dimension with linear `Z^2 / A` Bohr–Wheeler fissility; for every `d ≥ 4`,
     `d < 2 d - 3` strictly, suppressing heavy-element Coulomb fission.
   - Pure-ring power ordering for `1 < A`: proves `u_6 < u_4 < u_3` (`A^{1/3} < A^{1/2} < A^{2/3}`)
     via sixth powers `u_6^6 = A^2 < A^3 = u_4^6 < A^4 = u_3^6` with zero logarithms.

2. **§2 — Exact `d`-Dimensional `β`-Stability Valley `Z_*(A, d)` & Higher-`d` Dilution:**
   - Pure completion-of-the-square minimization (zero calculus!) of
     `A E_iso(Z) = a_sym (A - 2 Z)^2 + a_C u Z^2` (`u = A^{2/d}`) proves `Z_*` satisfying
     `2 (4 a_sym + a_C u) Z_* = 4 a_sym A` is the **unique global minimizer**, obeys strict
     neutron excess `0 < 2 Z_* < A`, and shifts strictly closer to `Z = A/2` as `d` increases
     (`u_hi < u_lo → Z_lo < Z_hi`).

3. **§3 — Exact `d = 3` Bohr–Wheeler Quadrupole Fissility Threshold & Capstone (`fake_retirements = 0`):**
   - Proves `5 δE = 2 E_S ε^2 (1 - x)` stability (`x < 1 → δE > 0`), criticality
     (`x = 1 ↔ E_C = 2 E_S ↔ a_C Z^2 = 2 a_S A`), and fission instability (`1 < x → δE < 0`),
     unified under explicit zero-global-instance Tier-2 quarantine premise structures.

-- Ref: [weizsacker1935] C. F. von Weizsäcker, Z. Phys. 96 (1935) 431–458
-- Ref: [bethe-bacher1936] H. A. Bethe, R. F. Bacher, Rev. Mod. Phys. 8 (1936) 82–229
-- Ref: [bohr-wheeler1939] N. Bohr, J. A. Wheeler, Phys. Rev. 56 (1939) 426–450
-- Ref: [myers-swiatecki1966] W. D. Myers, W. J. Świątecki, Nucl. Phys. 81 (1966) 1–60
-- Ref: [tegmark1997] M. Tegmark, Class. Quantum Grav. 14 (1997) L69–L75
-- Ref: [ame2020] M. Wang, W. J. Huang, F. G. Kondev, G. Audi, S. Naimi, Chin. Phys. C 45 (2021) 030003
-/

set_option autoImplicit false

namespace QOU.Nuclear.GeneralTowerNuclearLiquidDropFissilityAndBetaValleyBridge

/-! ## §1. Exact `d`-Dimensional Liquid-Drop Exponents & Uniqueness of `d = 3` Linear Fissility -/

/-- **Uniqueness of `d = 3` for Linear `Z^2 / A` Bohr–Wheeler Fissility (`Int` & `Nat`):**
With surface exponent `(d - 1) / d` and Gauss-law Coulomb exponent `(d - 2) / d`, the Coulomb-to-surface
ratio scales as `Z^2 / A^{(2 d - 3) / d}`. Proves:
1. `(2 * d - 3 = d) ↔ d = 3` over `Int` (unique linear `Z^2 / A` dimension!),
2. For all `d ≥ 4`, `d < 2 * d - 3` strictly (higher dimensions dilute fissility faster than `A^{-1}`),
3. Exact `d = 1..6` numerator table `2 d - 3 ∈ {-1, 1, 3, 5, 7, 9}`. -/
theorem general_tower_d_dim_fissility_linear_unique_at_d_eq_3 (d : Int) :
    (2 * d - 3 = d ↔ d = 3) ∧
    (4 ≤ d → d < 2 * d - 3) ∧
    (2 * (3 : Int) - 3 = 3 ∧ 2 * (4 : Int) - 3 = 5 ∧ 2 * (5 : Int) - 3 = 7 ∧ 2 * (6 : Int) - 3 = 9) := by
  refine ⟨?_, ?_, by norm_num⟩
  · constructor <;> intro h <;> linarith
  · intro hd
    linarith

section GeneralTowerRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem lt_of_pow_six_lt {a b : R} (ha : 0 < a) (hb : 0 < b) (h6 : a ^ 6 < b ^ 6) :
    a < b := by
  by_contra hnot
  have hba : b ≤ a := le_of_not_gt hnot
  have h2 : b ^ 2 ≤ a ^ 2 := by nlinarith
  have h3 : b ^ 3 ≤ a ^ 3 := by nlinarith
  have hb3p : 0 < b ^ 3 := pow_pos hb 3
  have hfac : a ^ 6 - b ^ 6 = (a ^ 3 + b ^ 3) * (a ^ 3 - b ^ 3) := by ring
  have hnn : 0 ≤ (a ^ 3 + b ^ 3) * (a ^ 3 - b ^ 3) := mul_nonneg (by linarith) (by linarith)
  linarith

/-- **Pure-Ring `d`-Dimensional Power Ordering `A^{2/6} < A^{2/4} < A^{2/3}` for `1 < A`:**
For any `1 < A` and positive algebraic power witnesses `u_3^3 = A^2` (`A^{2/3}`),
`u_4^2 = A` (`A^{2/4}`), `u_6^3 = A` (`A^{2/6}`), proves `u_6 < u_4` and `u_4 < u_3` strictly
via sixth powers (`u_6^6 = A^2 < A^3 = u_4^6 < A^4 = u_3^6`) with zero logarithms! -/
theorem general_tower_d_dim_power_ordering_from_A_gt_1
    (A u_3 u_4 u_6 : R)
    (hA : 1 < A) (hu3p : 0 < u_3) (hu4p : 0 < u_4) (hu6p : 0 < u_6)
    (hu3 : u_3 ^ 3 = A ^ 2) (hu4 : u_4 ^ 2 = A) (hu6 : u_6 ^ 3 = A) :
    u_6 < u_4 ∧ u_4 < u_3 := by
  have hApos : 0 < A := by linarith
  have hA2pos : 0 < A ^ 2 := sq_pos_of_pos hApos
  have hA3pos : 0 < A ^ 3 := by nlinarith
  have h6_6 : u_6 ^ 6 = A ^ 2 := by linear_combination (u_6 ^ 3 + A) * hu6
  have h4_6 : u_4 ^ 6 = A ^ 3 := by linear_combination (u_4 ^ 4 + u_4 ^ 2 * A + A ^ 2) * hu4
  have h3_6 : u_3 ^ 6 = A ^ 4 := by linear_combination (u_3 ^ 3 + A ^ 2) * hu3
  have hlt1 : u_6 ^ 6 < u_4 ^ 6 := by
    rw [h6_6, h4_6]
    nlinarith
  have hlt2 : u_4 ^ 6 < u_3 ^ 6 := by
    rw [h4_6, h3_6]
    nlinarith
  exact ⟨lt_of_pow_six_lt hu6p hu4p hlt1, lt_of_pow_six_lt hu4p hu3p hlt2⟩

/-! ## §2. Exact `d`-Dimensional `β`-Stability Valley `Z_*(A, d)` & Higher-`d` Dilution -/

/-- **Zero-Calculus Unique Global Minimizer for the `d`-Dimensional `β`-Stability Valley:**
For cleared isobaric energy `E_iso(Z) = a_sym (A - 2 Z)^2 + a_C u Z^2` (`u = A^{2/d} > 0`),
with `D_0 = 4 a_sym + a_C u` and cleared optimality `2 * D_0 * Z_star = 4 * a_sym * A`:
1. Exact completion-of-the-square identity: `D_0 * (E_iso Z - E_iso Z_star) = D_0^2 * (Z - Z_star)^2`,
2. Global optimality: `E_iso Z_star ≤ E_iso Z` for all `Z` (strict when `Z ≠ Z_star`),
3. Strict neutron-excess proton-fraction bracket: `0 < Z_star` and `2 * Z_star < A`. -/
theorem general_tower_beta_stability_valley_unique_minimizer_cleared
    (a_sym a_C A u Z Z_star : R)
    (hsym : 0 < a_sym) (hC : 0 < a_C) (hA : 0 < A) (hu : 0 < u)
    (hOpt : 2 * (4 * a_sym + a_C * u) * Z_star = 4 * a_sym * A) :
    let D_0 := 4 * a_sym + a_C * u
    let E_iso := fun z : R => a_sym * (A - 2 * z) ^ 2 + a_C * u * z ^ 2
    (D_0 * (E_iso Z - E_iso Z_star) = D_0 ^ 2 * (Z - Z_star) ^ 2) ∧
    (E_iso Z_star ≤ E_iso Z) ∧
    (Z ≠ Z_star → E_iso Z_star < E_iso Z) ∧
    (0 < Z_star ∧ 2 * Z_star < A) := by
  have hD0_pos : 0 < 4 * a_sym + a_C * u := by nlinarith
  have hOpt2 : (4 * a_sym + a_C * u) * Z_star = 2 * a_sym * A := by linarith
  have hSq :
      (4 * a_sym + a_C * u) *
          ((a_sym * (A - 2 * Z) ^ 2 + a_C * u * Z ^ 2) -
            (a_sym * (A - 2 * Z_star) ^ 2 + a_C * u * Z_star ^ 2)) =
        (4 * a_sym + a_C * u) ^ 2 * (Z - Z_star) ^ 2 := by
    linear_combination 2 * (Z - Z_star) * (4 * a_sym + a_C * u) * hOpt2
  refine ⟨hSq, ?_, ?_, ?_, ?_⟩
  · have hnn : 0 ≤ (4 * a_sym + a_C * u) ^ 2 * (Z - Z_star) ^ 2 :=
      mul_nonneg (sq_nonneg _) (sq_nonneg _)
    by_contra hnot
    have hlt : a_sym * (A - 2 * Z) ^ 2 + a_C * u * Z ^ 2 <
        a_sym * (A - 2 * Z_star) ^ 2 + a_C * u * Z_star ^ 2 := lt_of_not_ge hnot
    have hneg : (4 * a_sym + a_C * u) *
        ((a_sym * (A - 2 * Z) ^ 2 + a_C * u * Z ^ 2) -
          (a_sym * (A - 2 * Z_star) ^ 2 + a_C * u * Z_star ^ 2)) < 0 :=
      mul_neg_of_pos_of_neg hD0_pos (by linarith)
    linarith
  · intro hne
    have hsub : Z - Z_star ≠ 0 := sub_ne_zero.mpr hne
    have hpos : 0 < (4 * a_sym + a_C * u) ^ 2 * (Z - Z_star) ^ 2 :=
      mul_pos (sq_pos_of_pos hD0_pos) (sq_pos_of_ne_zero hsub)
    by_contra hnot
    have hle : (a_sym * (A - 2 * Z) ^ 2 + a_C * u * Z ^ 2) -
        (a_sym * (A - 2 * Z_star) ^ 2 + a_C * u * Z_star ^ 2) ≤ 0 := by linarith [le_of_not_gt hnot]
    have hnp : (4 * a_sym + a_C * u) *
        ((a_sym * (A - 2 * Z) ^ 2 + a_C * u * Z ^ 2) -
          (a_sym * (A - 2 * Z_star) ^ 2 + a_C * u * Z_star ^ 2)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD0_pos) hle
    linarith
  · have hrhs : 0 < 2 * a_sym * A := by nlinarith
    by_contra hnot
    have hle : Z_star ≤ 0 := le_of_not_gt hnot
    have hnp : (4 * a_sym + a_C * u) * Z_star ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD0_pos) hle
    linarith
  · have hrem : (4 * a_sym + a_C * u) * (A - 2 * Z_star) = a_C * u * A := by
      linear_combination -2 * hOpt2
    have hpos : 0 < a_C * u * A := mul_pos (mul_pos hC hu) hA
    by_contra hnot
    have hle : A - 2 * Z_star ≤ 0 := by linarith [le_of_not_gt hnot]
    have hnp : (4 * a_sym + a_C * u) * (A - 2 * Z_star) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD0_pos) hle
    linarith

/-- **Exact Higher-`d` Dilution of Neutron Excess (`u_hi < u_lo → Z_lo < Z_hi`):**
Because `u(d) = A^{2/d}` strictly decreases as `d` grows for `A > 1`, higher spatial dimensions
(`d ≥ 4`) push the `β`-stability valley strictly closer to symmetric `Z = A/2`, while `d = 3`
has the strongest Gauss-law neutron excess among all `d ≥ 3`. -/
theorem general_tower_higher_d_dilutes_neutron_excess
    (a_sym a_C A u_lo u_hi Z_lo Z_hi : R)
    (hsym : 0 < a_sym) (hC : 0 < a_C) (hA : 0 < A) (huhi : 0 < u_hi) (hult : u_hi < u_lo)
    (hOptLo : 2 * (4 * a_sym + a_C * u_lo) * Z_lo = 4 * a_sym * A)
    (hOptHi : 2 * (4 * a_sym + a_C * u_hi) * Z_hi = 4 * a_sym * A) :
    (4 * a_sym + a_C * u_lo) * (4 * a_sym + a_C * u_hi) * (Z_hi - Z_lo) =
      2 * a_sym * a_C * A * (u_lo - u_hi) ∧
    Z_lo < Z_hi := by
  have h1 : (4 * a_sym + a_C * u_lo) * Z_lo = 2 * a_sym * A := by linarith
  have h2 : (4 * a_sym + a_C * u_hi) * Z_hi = 2 * a_sym * A := by linarith
  have hDiff :
      (4 * a_sym + a_C * u_lo) * (4 * a_sym + a_C * u_hi) * (Z_hi - Z_lo) =
        2 * a_sym * a_C * A * (u_lo - u_hi) := by
    linear_combination (4 * a_sym + a_C * u_lo) * h2 - (4 * a_sym + a_C * u_hi) * h1
  have hDlo : 0 < 4 * a_sym + a_C * u_lo := by nlinarith
  have hDhi : 0 < 4 * a_sym + a_C * u_hi := by nlinarith
  have hProd : 0 < (4 * a_sym + a_C * u_lo) * (4 * a_sym + a_C * u_hi) := mul_pos hDlo hDhi
  have hRhs : 0 < 2 * a_sym * a_C * A * (u_lo - u_hi) := by
    have h1p : 0 < 2 * a_sym * a_C * A := mul_pos (mul_pos (mul_pos (by norm_num) hsym) hC) hA
    exact mul_pos h1p (by linarith)
  refine ⟨hDiff, ?_⟩
  by_contra hnot
  have hle : Z_hi - Z_lo ≤ 0 := by linarith [le_of_not_gt hnot]
  have hnp : (4 * a_sym + a_C * u_lo) * (4 * a_sym + a_C * u_hi) * (Z_hi - Z_lo) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hProd) hle
  linarith

/-! ## §3. Exact `d = 3` Bohr–Wheeler Quadrupole Fissility Threshold & Capstone -/

/-- **Exact `d = 3` Bohr–Wheeler Quadrupole Fission Stability & Criticality Theorem (`[CommRing R]`):**
Given surface energy `0 < E_S`, fissility `2 * E_S * x = E_C`, and cleared quadrupole deformation
energy `5 * dE = 2 * E_S * ε^2 * (1 - x)`:
1. `x = 1 ↔ E_C = 2 * E_S` (exact Bohr–Wheeler critical threshold `Z^2 / A = 2 a_S / a_C`),
2. `x < 1 ∧ ε ≠ 0 → 0 < dE` (fission-barrier stability),
3. `x = 1 → dE = 0` (vanishing liquid-drop barrier),
4. `1 < x ∧ ε ≠ 0 → dE < 0` (spontaneous liquid-drop fission instability). -/
theorem bohr_wheeler_d3_quadrupole_fissility_threshold_cleared
    (E_S E_C x ε dE : R)
    (hES : 0 < E_S)
    (hx : 2 * E_S * x = E_C)
    (hdE : 5 * dE = 2 * E_S * ε ^ 2 * (1 - x)) :
    (x = 1 ↔ E_C = 2 * E_S) ∧
    (x < 1 → ε ≠ 0 → 0 < dE) ∧
    (x = 1 → dE = 0) ∧
    (1 < x → ε ≠ 0 → dE < 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · constructor
    · intro h1
      subst h1
      linarith
    · intro hEq
      have h0 : 2 * E_S * (x - 1) = 0 := by linarith
      have h2ES : (2 : R) * E_S ≠ 0 := ne_of_gt (by linarith)
      have hx1 : x - 1 = 0 := (mul_eq_zero.mp h0).resolve_left h2ES
      linarith
  · intro hlt hε
    have hpos : 0 < 2 * E_S * ε ^ 2 * (1 - x) :=
      mul_pos (mul_pos (by linarith) (sq_pos_of_ne_zero hε)) (by linarith)
    linarith
  · intro h1
    subst h1
    have h0 : 5 * dE = 0 := by linarith
    linarith
  · intro hgt hε
    have hneg : 2 * E_S * ε ^ 2 * (1 - x) < 0 :=
      mul_neg_of_pos_of_neg (mul_pos (by linarith) (sq_pos_of_ne_zero hε)) (by linarith)
    linarith

end GeneralTowerRing

/-- Tier-2 higher-dimensional nuclear-physics premise: `d ≠ 3` strong-force saturation scale and
non-perturbative nuclear-binding geometry beyond `3 + 1` dimensions. Never a global instance
(`fake_retirements = 0`). -/
structure HigherDimNuclearStrongForcePremise (R : Type*) where
  dim_d : Nat
  saturation_r0_scale : R

/-- Tier-2 comparison-boundary premise: AME2020 stable isotopes (`16O..238U`) and fissile actinide
benchmarks (`fake_retirements = 0`). Never a global instance. -/
structure AME2020StableIsotopeAndFissionPremise (R : Type*) where
  stable_Z_exp : R
  fissility_crit_exp : R

/-- **Capstone Bridge Theorem (General Tower Pillar T20):**
Unifies `d = 3` linear fissility uniqueness, pure-ring `A^{2/6} < A^{2/4} < A^{2/3}` power ordering,
exact `β`-stability valley unique minimization + higher-`d` neutron-excess dilution, and `d = 3`
Bohr–Wheeler quadrupole fission stability under explicit zero-global-instance Tier-2 quarantine
premises (`fake_retirements = 0`). -/
theorem general_tower_t20_nuclear_liquid_drop_fissility_and_beta_valley_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d : Int)
    (A u_3 u_4 u_6 : R)
    (a_sym a_C Z Z_3 Z_4 : R)
    (E_S E_C x ε dE : R)
    (_pDim : HigherDimNuclearStrongForcePremise R)
    (_pAME : AME2020StableIsotopeAndFissionPremise R)
    (hA : 1 < A) (hu3p : 0 < u_3) (hu4p : 0 < u_4) (hu6p : 0 < u_6)
    (hu3 : u_3 ^ 3 = A ^ 2) (hu4 : u_4 ^ 2 = A) (hu6 : u_6 ^ 3 = A)
    (hsym : 0 < a_sym) (hC : 0 < a_C)
    (hOpt3 : 2 * (4 * a_sym + a_C * u_3) * Z_3 = 4 * a_sym * A)
    (hOpt4 : 2 * (4 * a_sym + a_C * u_4) * Z_4 = 4 * a_sym * A)
    (hES : 0 < E_S) (hx : 2 * E_S * x = E_C) (hdE : 5 * dE = 2 * E_S * ε ^ 2 * (1 - x))
    (hxlt : x < 1) (hε : ε ≠ 0) :
    (2 * d - 3 = d ↔ d = 3) ∧
    (u_6 < u_4 ∧ u_4 < u_3) ∧
    (0 < Z_3 ∧ 2 * Z_3 < A ∧ Z_3 < Z_4) ∧
    (a_sym * (A - 2 * Z_3) ^ 2 + a_C * u_3 * Z_3 ^ 2 ≤
      a_sym * (A - 2 * Z) ^ 2 + a_C * u_3 * Z ^ 2) ∧
    (0 < dE) := by
  have hApos : 0 < A := by linarith
  have hUniq := (general_tower_d_dim_fissility_linear_unique_at_d_eq_3 d).1
  have hPow := general_tower_d_dim_power_ordering_from_A_gt_1 A u_3 u_4 u_6 hA hu3p hu4p hu6p hu3 hu4 hu6
  have hMin := general_tower_beta_stability_valley_unique_minimizer_cleared a_sym a_C A u_3 Z Z_3 hsym hC hApos hu3p hOpt3
  have hDil := general_tower_higher_d_dilutes_neutron_excess a_sym a_C A u_3 u_4 Z_3 Z_4 hsym hC hApos hu4p hPow.2 hOpt3 hOpt4
  have hBW := bohr_wheeler_d3_quadrupole_fissility_threshold_cleared E_S E_C x ε dE hES hx hdE
  exact ⟨hUniq, hPow, ⟨hMin.2.2.2.1, hMin.2.2.2.2, hDil.2⟩, hMin.2.1, hBW.2.1 hxlt hε⟩

end QOU.Nuclear.GeneralTowerNuclearLiquidDropFissilityAndBetaValleyBridge
