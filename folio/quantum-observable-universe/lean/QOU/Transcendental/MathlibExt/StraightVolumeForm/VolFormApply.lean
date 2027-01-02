import QOU.Transcendental.MathlibExt.StraightVolumeForm.HermCoordsPos

/-!
# The standard three-form on the plane is the hyperbolic volume form, step 4 of 5: `volForm_apply`

The overview is in `QOU.Transcendental.MathlibExt.StraightVolumeForm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.volForm_apply`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex

/-- The volume form in coordinates. -/
theorem volForm_apply {a : Herm Plane} (ha : a ∈ squares Plane) (v : Fin 3 → Herm Plane) :
    volForm.1 a v = 6 * det4 (hermCoords a) (hermCoords (v 0)) (hermCoords (v 1)) (hermCoords (v 2)) / detForm (hermCoords a) ^ 2 := by
  obtain ⟨u, hu⟩ := exists_unit_of_mem ha
  rw [volForm, invForm_traceInvariants_apply 3 imTr a ha u hu]
  change Complex.im _ = _
  have h := opTrace_standardForm_inv u (fun i => (v i : Plane))
  rw [hu, ← detForm_eq, det4_entryVec] at h
  have hq := (hermCoords_pos ha).2.2
  set T := opTrace (standardForm ℝ Plane 3 fun i => ((u⁻¹ : Planeˣ) : Plane) * v i)
  have h' : ((detForm (hermCoords a) ^ 2 : ℝ) : ℂ) * T = ((6 * det4 (hermCoords a) (hermCoords (v 0)) (hermCoords (v 1)) (hermCoords (v 2)) : ℝ) : ℂ) * Complex.I := by
    push_cast
    linear_combination h
  have h₂ := congrArg Complex.im h'
  rw [Complex.im_ofReal_mul, Complex.im_ofReal_mul, Complex.I_im, mul_one] at h₂
  rw [eq_div_iff (pow_pos hq 2).ne', ← h₂]
  exact mul_comm _ _

end MathlibExt.GeneralLinear
