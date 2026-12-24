import Mathlib.Tactic

/-!
# Provisional exchange current in the magnetic channel only

Provisional definition (owner request 2026-12-03, pre-registration H in
`computations/probes/magnetic_moment_definition/`). The isovector magnetic element is
`G_M = G + κ e`, where `e = ⟨p|E|p⟩` is the proton expectation of an exchange operator `E`;
the axial element stays `G · d`. The strength `κ` is a **free parameter**: nothing here derives
it. These lemmas only state what `κ` must be for a given channel ratio, and that the axial
channel does not move.

No measured value enters. The target ratio `c` is a variable.
-/

namespace QOU.StandardModel.NucleonExchangeCurrent

variable {R : Type*} [CommRing R]

/-- Isovector magnetic element with an exchange term of strength `κ`. -/
def magneticElement (G κ e : R) : R := G + κ * e

/-- Axial element: the exchange term is in the magnetic channel only. -/
def axialElement (G d : R) : R := G * d

/-- The exchange strength that gives channel ratio `c` (magnetic over shared `G`). The
exchange expectation `e` is a unit, and `(c − 1) G / e` is `(c − 1) G · e⁻¹`. -/
theorem magneticElement_eq_iff (G κ e c : R) (he : IsUnit e) :
    magneticElement G κ e = c * G ↔ κ = (c - 1) * G * Ring.inverse e := by
  unfold magneticElement
  have h1 : e * Ring.inverse e = 1 := Ring.mul_inverse_cancel e he
  constructor
  · intro h
    linear_combination Ring.inverse e * h - κ * h1
  · intro h
    rw [h]
    linear_combination (c - 1) * G * h1

/-- With `κ = 0` the two channels read the same `G` (the shared-element case). -/
theorem magneticElement_zero (G e : R) : magneticElement G 0 e = G := by
  simp [magneticElement]

/-- Changing the exchange term moves only the magnetic element, by `κ₁ e₁ − κ₂ e₂`. -/
theorem magneticElement_sub (G κ₁ κ₂ e₁ e₂ : R) :
    magneticElement G κ₁ e₁ - magneticElement G κ₂ e₂ = κ₁ * e₁ - κ₂ * e₂ := by
  simp only [magneticElement]; ring

end QOU.StandardModel.NucleonExchangeCurrent
