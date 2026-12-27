import QOU.Transcendental.MathlibExt.StraightVolumeForm.ConeOpApplyApply

/-!
# The standard three-form on the plane is the hyperbolic volume form, step 2 of 5: `detForm_eq`

The overview is in `QOU.Transcendental.MathlibExt.StraightVolumeForm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.detForm_eq`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex

/-- The imaginary part of the trace. -/
noncomputable def imTr : traces Plane :=
  ⟨Complex.imLm ∘ₗ (opTrace : Plane →ₗ[ℂ] ℂ).restrictScalars ℝ, fun a b => congrArg Complex.im (opTrace_mul_comm a b)⟩

/-- The invariant volume form on the positive definite `2 × 2` matrices. -/
noncomputable def volForm : smoothForms ℝ (cone Plane) 3 := invForm (traceInvariants 3 imTr)

/-- The quadratic form of the coordinates is the determinant. -/
theorem detForm_eq (a : Herm Plane) : ((detForm (hermCoords a) : ℝ) : ℂ) = matEntry a 0 0 * matEntry a 1 1 - matEntry a 0 1 * matEntry a 1 0 := by
  obtain ⟨a0, a1, a2, a3⟩ := matEntry_herm a
  rw [a0, a1, a2, a3, detForm]
  push_cast
  linear_combination -(hermCoords a 3 : ℂ) ^ 2 * Complex.I_sq

end MathlibExt.GeneralLinear
