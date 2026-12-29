import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Removing sites, and the shift of the inverse strength

The algebraic part of the bound on the higher corrections to the electric strength. The bound itself is in
`QOU.Transcendental.StandardModel.ChargedLoopBound`.

* `site_elimination`: removing sites that do not touch each other leaves the factor `δ ^ m`, which does not
  see the photon field. Everything the field does passes to the links between the sites that stay.
* `inverse_strength`, `shift_le`: a response between zero and `X` gives a shift of the inverse strength
  between zero and `X / (1 - t X)`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ChargedLoopBound

section Elimination

variable {R m n : Type*} [CommRing R] [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- **Removing sites that do not touch each other.** The removed block is `δ` times the identity whatever
the phases on the links are, so it leaves `δ ^ m`. The phases sit in `B` and `C` and pass to the new links
`δ⁻¹ C B` between the sites that stay. -/
theorem site_elimination (δ : Rˣ) (B : Matrix m n R) (C : Matrix n m R) (D : Matrix n n R) :
    (Matrix.fromBlocks ((δ : R) • (1 : Matrix m m R)) B C D).det
      = (δ : R) ^ Fintype.card m * (D - ((δ⁻¹ : Rˣ) : R) • (C * B)).det := by
  have h1 : ((δ : R) • (1 : Matrix m m R)) * (((δ⁻¹ : Rˣ) : R) • 1) = 1 := by
    simp [smul_smul]
  have h2 : (((δ⁻¹ : Rˣ) : R) • (1 : Matrix m m R)) * ((δ : R) • 1) = 1 := by
    simp [smul_smul]
  let _ : Invertible ((δ : R) • (1 : Matrix m m R)) := ⟨((δ⁻¹ : Rˣ) : R) • 1, h2, h1⟩
  rw [Matrix.det_fromBlocks₁₁]
  have h3 : ⅟((δ : R) • (1 : Matrix m m R)) = ((δ⁻¹ : Rˣ) : R) • 1 := rfl
  rw [h3]
  simp

end Elimination

section Shift

variable {K : Type*} [Field K]

/-- **The shift of the inverse strength.** With bare strength `t` and response `P` per unit of field
energy, the strength seen from far away is `t (1 - t P)`, so its inverse is `1/t` plus `P / (1 - t P)`. -/
theorem inverse_strength {t P : K} (ht : t ≠ 0) (h : 1 - t * P ≠ 0) :
    1 / (t * (1 - t * P)) = 1 / t + P / (1 - t * P) := by
  field_simp
  ring

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- If the response lies between zero and the one-loop value `X`, so does the shift, up to the factor
`1 / (1 - t X)`. -/
theorem shift_le {t P X : K} (ht : 0 ≤ t) (hP : 0 ≤ P) (hPX : P ≤ X) (h : t * X < 1) :
    0 ≤ P / (1 - t * P) ∧ P / (1 - t * P) ≤ X / (1 - t * X) := by
  have h1 : t * P ≤ t * X := mul_le_mul_of_nonneg_left hPX ht
  exact ⟨div_nonneg hP (by linarith), div_le_div₀ (hP.trans hPX) hPX (by linarith) (by linarith)⟩

end Shift

end QOU.StandardModel.ChargedLoopBound
