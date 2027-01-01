import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring

/-!
# The photon element on named strands: on a line, and against the electric charge

`def:photon` is the class of `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` in `H₃`, on three strands it does not
name. Two facts bear on which strands they can be.

* `crossings_equal_on_line`, `photon_on_line`: on a line every crossing is a number, the braid
  relation makes the two numbers equal, and the photon is the number `1 + (φ₀ + φ₁) c + φ₀₁`.
* `charge_function_constant`: if an operator commutes with raising and multiplies each state by a
  number, then it has the same number before and after raising. So an operator that commutes with
  isospin, as every combination of crossings of doublet strands does, can depend on the electric
  charge of the state only if it is constant along raising.

-- Ref: [leitner2026] def:photon
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonOnNamedStrands

variable {R : Type*} [CommRing R]

/-- On a line the braid relation makes the two crossings the same number. -/
theorem crossings_equal_on_line (c₀ c₁ : Rˣ) (h : c₀ * c₁ * c₀ = c₁ * c₀ * c₁) : c₀ = c₁ := by
  have h' : c₀ * c₁ * c₀ = c₀ * c₁ * c₁ := by rw [h, mul_comm c₁ c₀]
  exact mul_left_cancel h'

/-- **The photon on three copies of a line is a number.** -/
theorem photon_on_line (c₀ c₁ : Rˣ) (h : c₀ * c₁ * c₀ = c₁ * c₀ * c₁) (φ₀ φ₁ φ₀₁ : R) :
    1 + φ₀ * c₀ + φ₁ * c₁ + φ₀₁ * (c₀ * (c₁⁻¹ : Rˣ)) = 1 + (φ₀ + φ₁) * c₀ + φ₀₁ := by
  obtain rfl := crossings_equal_on_line c₀ c₁ h
  rw [Units.mul_inv]
  ring

/-- **An operator that commutes with raising cannot tell the charge.** Let `D` commute with `E`.
Let `p` be the projector to a state, on which `D` is the number `a`, and let `D` be `b` on the
raised state `E p`. If multiples of `E p` determine the multiple, then `a = b`. -/
theorem charge_function_constant {A : Type*} [Ring A] [Algebra R A] (D E p : A)
    (hDE : D * E = E * D) (a b : R) (ha : D * p = a • p) (hb : D * (E * p) = b • (E * p))
    (hp : ∀ r s : R, r • (E * p) = s • (E * p) → r = s) : a = b := by
  apply hp
  rw [← hb, ← mul_assoc, hDE, mul_assoc, ha, mul_smul_comm]

end QOU.StandardModel.PhotonOnNamedStrands
