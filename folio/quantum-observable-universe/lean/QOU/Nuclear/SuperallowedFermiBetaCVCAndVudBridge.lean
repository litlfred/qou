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
# Nuclear Wave-19: Superallowed `0+ -> 0+` Pure-Fermi Nuclear Beta Decay,
Exact CVC `Ft` Universality, Isospin-Breaking Sign, and Neutron Axial-Ratio Bridge

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`,
zero `[Field]`, zero `Matrix`, zero classical choice, zero transcendental boundary calls)
algebraic kernel certifying:

1. **Exact `T = 1` Isospin-Ladder Fermi Matrix Element (`isospin_ladder_fermi_matrix_element_T1`):**
   Both `T_z = -1 -> 0` and `T_z = 0 -> +1` superallowed `0+ -> 0+` transitions satisfy
   `|M_F|^2 = T * (T + 1) - T_z * (T_z + 1) = 2` exactly (zero Gamow-Teller contamination).
2. **Exact CVC `Ft` Universality & `|V_ud|^2 <-> Ft` Antitonicity
   (`cvc_master_universality`, `cvc_master_vud_ft_strict_antitone`):**
   From `2 * G_F^2 * V_ud2 * R_V * Ft = K`, all `0+ -> 0+` transitions share the exact
   same `Ft` independent of `(A, Z)`, and `V_1 < V_2 <-> Ft_2 < Ft_1` strictly.
3. **Exact Isospin-Symmetry-Breaking Suppression & Opposing QED/ISB Signs
   (`isospin_breaking_strictly_reduces_fermi_strength`,
   `radiative_and_isb_opposing_sign_structure`):**
   Any `delta_C > 0` strictly reduces `|M_F^eff|^2 = 2 * (1 - delta_C) < 2`, while
   outer radiative enhancement `delta_R' > 0` raises `ft` and ISB `delta_C > 0` lowers it.
4. **Exact Neutron-vs-Superallowed Axial-Ratio Bridge
   (`neutron_to_superallowed_ratio_cleared`, `neutron_superallowed_axial_inversion`,
   `neutron_ft_strictly_below_half_superallowed_Ft`):**
   Exact cancellation of `G_F^2 * |V_ud|^2 * (1 + Delta_R^V)` between free-neutron beta
   decay (`#18932`, `#19010`) and superallowed `0+ -> 0+` decay yields
   `(1 + 3 * g_A^2) * ft_n = 2 * Ft_0`, exact inversion `3 * g_A^2 * ft_n = 2 * Ft_0 - ft_n`,
   and the strict bound `2 * ft_n < Ft_0` whenever `1 < g_A^2`.
5. **Exact Damgaard Radial-Node Doubling Identity (`damgaard_radial_node_doubling`):**
   Entering a `n = 1` radial-node shell (`1p` in `62Ga`, `74Rb`) doubles the cleared
   Damgaard oscillator factor `(n + 1) * (2 * n + 2 * l + 3)` relative to `n = 0`.

Zero `sorry`, zero `Classical`, zero custom axioms.
-/

namespace QOU.Nuclear.SuperallowedFermiBetaCVCAndVudBridge

section RingIdentities

variable {R : Type*} [CommRing R]

/-- Exact `T = 1` isospin-ladder Fermi matrix element:
for `T = 1`, both `T_z = -1 -> 0` and `T_z = 0 -> +1` give `|M_F|^2 = 2`. -/
theorem isospin_ladder_fermi_matrix_element_T1 :
    ((1 : R) * (1 + 1) - (-1 : R) * (-1 + 1) = 2) ∧
    ((1 : R) * (1 + 1) - (0 : R) * (0 + 1) = 2) := by
  constructor <;> ring

/-- Exact cleared `G_F^2 * V_ud2 * R_V` cancellation between superallowed `0+ -> 0+`
decay (`2 * G_F^2 * V_ud2 * R_V * Ft_0 = K`) and free-neutron beta decay
(`(1 + 3 * gA2) * G_F^2 * V_ud2 * R_V * ft_n = K`). -/
theorem neutron_superallowed_factor_cancellation
    (G_F V_ud2 R_V Ft_0 ft_n gA2 K : R)
    (h0 : 2 * G_F ^ 2 * V_ud2 * R_V * Ft_0 = K)
    (hn : (1 + 3 * gA2) * G_F ^ 2 * V_ud2 * R_V * ft_n = K) :
    (G_F ^ 2 * V_ud2 * R_V) * ((1 + 3 * gA2) * ft_n - 2 * Ft_0) = 0 := by
  calc
    (G_F ^ 2 * V_ud2 * R_V) * ((1 + 3 * gA2) * ft_n - 2 * Ft_0)
      = (1 + 3 * gA2) * G_F ^ 2 * V_ud2 * R_V * ft_n
        - 2 * G_F ^ 2 * V_ud2 * R_V * Ft_0 := by ring
    _ = K - K := by rw [hn, h0]
    _ = 0 := by ring

/-- Exact cleared axial-coupling inversion from `(1 + 3 * gA2) * ft_n = 2 * Ft_0`:
`3 * gA2 * ft_n = 2 * Ft_0 - ft_n`. -/
theorem neutron_superallowed_axial_inversion
    (Ft_0 ft_n gA2 : R)
    (hratio : (1 + 3 * gA2) * ft_n = 2 * Ft_0) :
    3 * gA2 * ft_n = 2 * Ft_0 - ft_n := by
  calc
    3 * gA2 * ft_n = (1 + 3 * gA2) * ft_n - ft_n := by ring
    _ = 2 * Ft_0 - ft_n := by rw [hratio]

/-- Exact cleared Damgaard radial-node doubling identity:
for `D(n, l) = (n + 1) * (2 * n + 2 * l + 3)`, stepping from `n = 0` (`0d`/`0f`)
to `n = 1` (`1p` in `62Ga`/`74Rb`) satisfies `D(1, l) = 2 * D(0, l + 1)`. -/
theorem damgaard_radial_node_doubling (l : R) :
    ((1 : R) + 1) * (2 * (1 : R) + 2 * l + 3)
    = 2 * (((0 : R) + 1) * (2 * (0 : R) + 2 * (l + 1) + 3)) := by
  ring

/-- Exact cleared CVC difference factorization:
from `2 * G_F^2 * V_1 * R_V * Ft_1 = K` and `2 * G_F^2 * V_2 * R_V * Ft_2 = K`,
`2 * G_F^2 * R_V * (V_1 * Ft_1 - V_2 * Ft_2) = 0`. -/
theorem cvc_product_invariance_cleared
    (G_F R_V V_1 V_2 Ft_1 Ft_2 K : R)
    (h1 : 2 * G_F ^ 2 * V_1 * R_V * Ft_1 = K)
    (h2 : 2 * G_F ^ 2 * V_2 * R_V * Ft_2 = K) :
    (2 * G_F ^ 2 * R_V) * (V_1 * Ft_1 - V_2 * Ft_2) = 0 := by
  calc
    (2 * G_F ^ 2 * R_V) * (V_1 * Ft_1 - V_2 * Ft_2)
      = 2 * G_F ^ 2 * V_1 * R_V * Ft_1 - 2 * G_F ^ 2 * V_2 * R_V * Ft_2 := by ring
    _ = K - K := by rw [h1, h2]
    _ = 0 := by ring

end RingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact CVC universality theorem:
if two superallowed `0+ -> 0+` transitions satisfy `2 * G_F^2 * V_ud2 * R_V * Ft_i = K`
with `G_F != 0`, `0 < V_ud2`, `0 < R_V`, then `Ft_1 = Ft_2` identically. -/
theorem cvc_master_universality
    (G_F V_ud2 R_V Ft_1 Ft_2 K : R)
    (hGF : G_F ≠ 0) (hV : 0 < V_ud2) (hRV : 0 < R_V)
    (h1 : 2 * G_F ^ 2 * V_ud2 * R_V * Ft_1 = K)
    (h2 : 2 * G_F ^ 2 * V_ud2 * R_V * Ft_2 = K) :
    Ft_1 = Ft_2 := by
  have hGF2 : 0 < G_F ^ 2 := sq_pos_of_ne_zero hGF
  have hfac : 0 < 2 * G_F ^ 2 * V_ud2 * R_V := by positivity
  have heq : (2 * G_F ^ 2 * V_ud2 * R_V) * Ft_1 = (2 * G_F ^ 2 * V_ud2 * R_V) * Ft_2 := by
    rw [h1, h2]
  exact mul_left_cancel₀ (ne_of_gt hfac) heq

/-- Exact strict antitonicity between `|V_ud|^2` and `Ft`:
under the CVC master identity `2 * G_F^2 * V_i * R_V * Ft_i = K` with positive scales,
`V_1 < V_2 <-> Ft_2 < Ft_1`. -/
theorem cvc_master_vud_ft_strict_antitone
    (G_F R_V V_1 V_2 Ft_1 Ft_2 K : R)
    (hGF : G_F ≠ 0) (hRV : 0 < R_V)
    (hV1 : 0 < V_1) (hV2 : 0 < V_2)
    (hFt1 : 0 < Ft_1) (hFt2 : 0 < Ft_2)
    (h1 : 2 * G_F ^ 2 * V_1 * R_V * Ft_1 = K)
    (h2 : 2 * G_F ^ 2 * V_2 * R_V * Ft_2 = K) :
    V_1 < V_2 ↔ Ft_2 < Ft_1 := by
  have hGF2 : 0 < G_F ^ 2 := sq_pos_of_ne_zero hGF
  have hfac : 0 < 2 * G_F ^ 2 * R_V := by positivity
  have hprod : V_1 * Ft_1 = V_2 * Ft_2 := by
    have hz := cvc_product_invariance_cleared G_F R_V V_1 V_2 Ft_1 Ft_2 K h1 h2
    have hsub : V_1 * Ft_1 - V_2 * Ft_2 = 0 :=
      (mul_eq_zero.mp hz).resolve_left (ne_of_gt hfac)
    linarith
  constructor
  · intro hlt
    have hmul : V_1 * Ft_2 < V_2 * Ft_2 := mul_lt_mul_of_pos_right hlt hFt2
    rw [← hprod] at hmul
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hV1)
  · intro hlt
    have hmul : V_1 * Ft_2 < V_1 * Ft_1 := mul_lt_mul_of_pos_left hlt hV1
    rw [hprod] at hmul
    exact lt_of_mul_lt_mul_right hmul (le_of_lt hFt2)

/-- Exact isospin-symmetry-breaking suppression sign:
whenever `0 < delta_C`, `|M_F^eff|^2 = 2 * (1 - delta_C) < 2` strictly. -/
theorem isospin_breaking_strictly_reduces_fermi_strength
    (delta_C : R) (hdC : 0 < delta_C) :
    2 * (1 - delta_C) < 2 := by
  linarith

/-- Exact opposing sign structure of outer radiative enhancement (`delta_R' > 0`)
and Coulomb isospin-breaking suppression (`0 < delta_C < 1`):
`ft < ft * (1 + delta_R')` and `ft * (1 + delta_R') * (1 - delta_C) < ft * (1 + delta_R')`. -/
theorem radiative_and_isb_opposing_sign_structure
    (ft delta_R_p delta_C : R)
    (hft : 0 < ft) (hdR : 0 < delta_R_p) (hdC : 0 < delta_C) :
    ft < ft * (1 + delta_R_p) ∧
    ft * (1 + delta_R_p) * (1 - delta_C) < ft * (1 + delta_R_p) := by
  have h1 : 0 < ft * delta_R_p := mul_pos hft hdR
  have hrad : 0 < ft * (1 + delta_R_p) := by
    have : 0 < 1 + delta_R_p := by linarith
    exact mul_pos hft this
  have h2 : 0 < ft * (1 + delta_R_p) * delta_C := mul_pos hrad hdC
  constructor <;> linarith

/-- Exact neutron-to-superallowed cleared ratio theorem (canceling `G_F^2 * V_ud2 * R_V`):
`(1 + 3 * gA2) * ft_n = 2 * Ft_0`. -/
theorem neutron_to_superallowed_ratio_cleared
    (G_F V_ud2 R_V Ft_0 ft_n gA2 K : R)
    (hGF : G_F ≠ 0) (hV : 0 < V_ud2) (hRV : 0 < R_V)
    (h0 : 2 * G_F ^ 2 * V_ud2 * R_V * Ft_0 = K)
    (hn : (1 + 3 * gA2) * G_F ^ 2 * V_ud2 * R_V * ft_n = K) :
    (1 + 3 * gA2) * ft_n = 2 * Ft_0 := by
  have hGF2 : 0 < G_F ^ 2 := sq_pos_of_ne_zero hGF
  have hfac : 0 < G_F ^ 2 * V_ud2 * R_V := by positivity
  have hz := neutron_superallowed_factor_cancellation G_F V_ud2 R_V Ft_0 ft_n gA2 K h0 hn
  have hsub : (1 + 3 * gA2) * ft_n - 2 * Ft_0 = 0 :=
    (mul_eq_zero.mp hz).resolve_left (ne_of_gt hfac)
  linarith

/-- Strict hierarchy between free-neutron `(f^R t)_n` and superallowed `Ft_0`:
whenever `(1 + 3 * gA2) * ft_n = 2 * Ft_0` with `0 < ft_n` and `1 < gA2`,
`2 * ft_n < Ft_0` strictly (since `1 + 3 * gA2 > 4`). -/
theorem neutron_ft_strictly_below_half_superallowed_Ft
    (Ft_0 ft_n gA2 : R)
    (hftn : 0 < ft_n) (hgA : 1 < gA2)
    (hratio : (1 + 3 * gA2) * ft_n = 2 * Ft_0) :
    2 * ft_n < Ft_0 := by
  have h4 : (4 : R) < 1 + 3 * gA2 := by linarith
  have hmul : 4 * ft_n < (1 + 3 * gA2) * ft_n := mul_lt_mul_of_pos_right h4 hftn
  rw [hratio] at hmul
  linarith

/-- Conditional Stage-T2 bundle packaging the superallowed `0+ -> 0+` CVC universality,
`|V_ud|^2 <-> Ft` antitonicity, ISB suppression, and neutron-to-superallowed ratio theorems. -/
structure SuperallowedFermiBetaCVCConditionalPackage (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  fermi_T1_exact_two :
    ((1 : R) * (1 + 1) - (-1 : R) * (-1 + 1) = 2) ∧
    ((1 : R) * (1 + 1) - (0 : R) * (0 + 1) = 2)
  cvc_universality :
    ∀ G_F V_ud2 R_V Ft_1 Ft_2 K : R,
      G_F ≠ 0 → 0 < V_ud2 → 0 < R_V →
      2 * G_F ^ 2 * V_ud2 * R_V * Ft_1 = K →
      2 * G_F ^ 2 * V_ud2 * R_V * Ft_2 = K →
      Ft_1 = Ft_2
  vud_ft_antitone :
    ∀ G_F R_V V_1 V_2 Ft_1 Ft_2 K : R,
      G_F ≠ 0 → 0 < R_V → 0 < V_1 → 0 < V_2 → 0 < Ft_1 → 0 < Ft_2 →
      2 * G_F ^ 2 * V_1 * R_V * Ft_1 = K →
      2 * G_F ^ 2 * V_2 * R_V * Ft_2 = K →
      (V_1 < V_2 ↔ Ft_2 < Ft_1)
  isb_suppression :
    ∀ delta_C : R, 0 < delta_C → 2 * (1 - delta_C) < 2
  neutron_ratio_cleared :
    ∀ G_F V_ud2 R_V Ft_0 ft_n gA2 K : R,
      G_F ≠ 0 → 0 < V_ud2 → 0 < R_V →
      2 * G_F ^ 2 * V_ud2 * R_V * Ft_0 = K →
      (1 + 3 * gA2) * G_F ^ 2 * V_ud2 * R_V * ft_n = K →
      (1 + 3 * gA2) * ft_n = 2 * Ft_0
  neutron_below_half_Ft :
    ∀ Ft_0 ft_n gA2 : R,
      0 < ft_n → 1 < gA2 → (1 + 3 * gA2) * ft_n = 2 * Ft_0 → 2 * ft_n < Ft_0

/-- Canonical inhabitant of the Nuclear Wave-19 superallowed Fermi beta decay CVC package. -/
def superallowed_fermi_beta_cvc_conditional_package :
    SuperallowedFermiBetaCVCConditionalPackage R where
  fermi_T1_exact_two := isospin_ladder_fermi_matrix_element_T1
  cvc_universality := cvc_master_universality
  vud_ft_antitone := cvc_master_vud_ft_strict_antitone
  isb_suppression := isospin_breaking_strictly_reduces_fermi_strength
  neutron_ratio_cleared := neutron_to_superallowed_ratio_cleared
  neutron_below_half_Ft := neutron_ft_strictly_below_half_superallowed_Ft

end OrderedRingTheorems

end QOU.Nuclear.SuperallowedFermiBetaCVCAndVudBridge
