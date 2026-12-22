/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions
import Mathlib.Tactic.Ring

/-!
# SM-36 rows 30-31: two Kron-elimination contact terms

Issue #14066. Rows 30 and 31 both carry the multi-index `cumulantContact 2 _`: an arity-2 contact
obtained by eliminating one heavy internal vertex (the cleared 1-vertex Schur/Kron step
`clearedKron1Vertex` of the completeness file). Each row is wired to **one** operator here, and
that operator does not cover its class.

* **Row 30 (`dim5WeinbergLeptonicSingletJet`)** is the single `d = 5` contact `(L_L H)^2`. Its
  coefficient is `κ_W / (2 M_R)` with `M_R` the Sweedler scale at step `k = 14`. It is *not* the
  class of all `d = 5` operators; the literature count is 2 (Weinberg and its conjugate).
* **Row 31 (`dim6PatiSalamChiralThresholdFourFermion`)** is the single `d = 6` contact
  `(Q̄_L γ^μ L_L)(L̄_L γ_μ Q_L)`. Its coefficient is `g² / M_{4C}²` with `M_{4C}` the scale at step
  `k = 7`. It is *not* the class of four-fermion operators: that class has 38 independent
  operators for one generation (PR #14083).

The Sweedler scale at step `k` is the definition `scale k = M_Z · u^k`, with `u` a ring element;
no value of `u` or `M_Z` is used. Everything is over a commutative ring and fraction-free:
a coefficient is a pair (numerator, denominator) and equality is cross-multiplication.

Derived (sorry-free): `scale 7 ^ 2 = M_Z · scale 14`, i.e. `M_{4C}² = M_Z M_R`, so the row-31
denominator is `M_Z M_R`; the Kron elimination of a heavy vertex leaves exactly the contact
`-(b_L b_R)`, which for equal couplings is `-b²` (the coupling normalisation, a factor `1/2` and
the sign, is absorbed into `κ_W` and `g`, as the BCH `1/2` is in PR #14100).

Not derived: the numerical value of `κ_W`, `g`, `u`, or any mass. No instance of anything, no
measured input. This file claims no link from the contact to a physical particle.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36KronContacts

open QOU.StandardModel.StandardModelCompletenessAndObstructions

variable {R : Type*} [CommRing R]

/-- A fraction-free coefficient: numerator over denominator. -/
structure Ratio (R : Type*) where
  num : R
  den : R

/-- Equality of coefficients by cross-multiplication. -/
def Ratio.Eq (a b : Ratio R) : Prop := a.num * b.den = b.num * a.den

/-- The Sweedler scale at step `k`: `M_Z · u^k`. -/
def scale (MZ u : R) (k : ℕ) : R := MZ * u ^ k

theorem scale_zero (MZ u : R) : scale MZ u 0 = MZ := by simp [scale]

/-- The step-7 scale squared is the product of the step-0 and step-14 scales. -/
theorem scale_seven_sq (MZ u : R) :
    scale MZ u 7 ^ 2 = scale MZ u 0 * scale MZ u 14 := by
  unfold scale; ring

/-- The Kron elimination of a heavy vertex with pivot `M` leaves the contact `-(bL * bR)`. -/
theorem kron_contact (M A0 bL bR : R) :
    clearedKron1Vertex M A0 bL bR - M * A0 = -(bL * bR) := by
  unfold clearedKron1Vertex; ring

/-- With no direct term (`A0 = 0`) the cleared Kron value is the contact itself. -/
theorem kron_pure_contact (M bL bR : R) : clearedKron1Vertex M 0 bL bR = -(bL * bR) := by
  unfold clearedKron1Vertex; ring

/-- Row 30: coefficient `κ_W / (2 M_R)` with `M_R = scale 14`. -/
def weinbergCoeff (MZ u kappa : R) : Ratio R :=
  ⟨kappa, 2 * scale MZ u 14⟩

/-- Row 31: coefficient `g² / M_{4C}²` with `M_{4C} = scale 7`. -/
def patiSalamCoeff (MZ u g : R) : Ratio R :=
  ⟨g ^ 2, scale MZ u 7 ^ 2⟩

/-- The row-31 denominator is `M_Z · M_R`, the product of the two end scales. -/
theorem patiSalam_den (MZ u g : R) :
    (patiSalamCoeff MZ u g).den = MZ * scale MZ u 14 := by
  show scale MZ u 7 ^ 2 = _
  rw [scale_seven_sq, scale_zero]

/-- The coefficient of a table row, `none` outside rows 30-31. -/
def rowCoeff (MZ u kappa g : R) (c : QouOperatorClass) : Option (Ratio R) :=
  match operatorMultiIndex c with
  | .cumulantContact 2 0 => some (weinbergCoeff MZ u kappa)
  | .cumulantContact 2 32 => some (patiSalamCoeff MZ u g)
  | _ => none

theorem rowCoeff_weinberg (MZ u kappa g : R) :
    rowCoeff MZ u kappa g .dim5WeinbergLeptonicSingletJet = some (weinbergCoeff MZ u kappa) :=
  rfl

theorem rowCoeff_patiSalam (MZ u kappa g : R) :
    rowCoeff MZ u kappa g .dim6PatiSalamChiralThresholdFourFermion
      = some (patiSalamCoeff MZ u g) := rfl

/-- Row 32 is a different contact (arity 3) and gets no coefficient here. -/
theorem rowCoeff_brunnian (MZ u kappa g : R) :
    rowCoeff MZ u kappa g .brunnianThreeBodyMilnorAndMiyazawaContact = none := rfl

end QOU.StandardModel.Sm36KronContacts
