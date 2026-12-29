/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# What a rule for the unit of the muon law must look like

The derivation gives `m_μ = s · V / ħ²` with a free mass `s`, and the muon law is `s = m_e`. This file tests rules that could fix `s`.

* `ring_rule_trivial`: let `V` satisfy no linear relation over the ring `C` of coefficients. A linear relation between `s · V` and `m_e` with
  coefficients in `C` that holds for `s = m_e` has both coefficients zero. So no such rule gives the muon law.
* `odd_readout_eq_zero`: a readout that changes sign when phases are conjugated vanishes on a state with a real phase.
* `phase_sq`: a state with phase `x`, inverse `y` and `x + y = t` has imaginary part `r` with `4 r² = 4 − t²`.
* `single_state_unit`: if the electron is one state of trace zero, read with the unit `s`, then `m_e² = s²`.

No measured value enters.
-/

namespace QOU.MassTheory.MuonUnitRule

variable {R : Type*} [CommRing R]

/-- A linear rule with coefficients in `C` that is compatible with `s = u` is empty. -/
theorem ring_rule_trivial {C : Type*} [CommRing C] (φ : C →+* R) {V u s : R} (hV : ∀ a b : C, φ a * V + φ b = 0 → a = 0 ∧ b = 0)
    (hu : ∀ x : R, u * x = 0 → x = 0) {a b : C} (hrule : φ a * (s * V) + φ b * u = 0) (hlaw : s = u) : a = 0 ∧ b = 0 := by
  apply hV
  apply hu
  rw [hlaw] at hrule
  linear_combination hrule

/-- A readout that is odd under conjugation of phases vanishes where conjugation does nothing. -/
theorem odd_readout_eq_zero {X : Type*} (conj : X → X) (f : X → R) (hodd : ∀ x, f (conj x) = -f x) (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    {x : X} (hx : conj x = x) : f x = 0 := by
  have h := hodd x
  rw [hx] at h
  apply h2
  linear_combination h

/-- With `i² = −1`, the imaginary part `r` of a phase `x` with inverse `y` is given by `2 i r = x − y`. It depends on the trace `t = x + y` alone, up
to sign. -/
theorem phase_sq {i x y t r : R} (hi : i ^ 2 = -1) (hxy : x * y = 1) (ht : x + y = t) (hr : 2 * i * r = x - y) :
    4 * r ^ 2 = 4 - t ^ 2 := by
  linear_combination (4 * r ^ 2) * hi - (2 * i * r + x - y) * hr + 4 * hxy - (x + y + t) * ht

/-- A single state of trace zero has the mass of one unit, up to sign. -/
theorem single_state_unit (h4 : ∀ r : R, 4 * r = 0 → r = 0) {i x y r s m : R} (hi : i ^ 2 = -1) (hxy : x * y = 1) (ht : x + y = 0)
    (hr : 2 * i * r = x - y) (hm : m = s * r) : m ^ 2 = s ^ 2 := by
  have h := phase_sq hi hxy ht hr
  have h1 : r ^ 2 - 1 = 0 := h4 _ (by linear_combination h)
  rw [hm]
  linear_combination s ^ 2 * h1

end QOU.MassTheory.MuonUnitRule
