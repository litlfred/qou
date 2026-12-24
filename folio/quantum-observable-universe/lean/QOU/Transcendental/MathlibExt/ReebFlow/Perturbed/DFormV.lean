import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.DFormAlpha

/-!
# Perturbed, step 3 of 9: `dForm_V`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 dForm_V
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter

open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

namespace Perturbation

variable (K : Perturbation)

section Sphere

variable {e Z : ℂ} {s : ℝ}

/-- Away from the circle `w = 0`, the Reeb direction is `V`. -/
theorem dForm_V (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) {v : E}
    (hv : Tangent (Z * e, s * e) v) : dForm K.α (Z * e, s * e) (K.V (Z * e, s * e)) v = 0 := by
  obtain ⟨b, τ', σ', rfl⟩ := exists_coords he Z hs.ne' v
  rw [tangent_coords he] at hv
  rw [K.V_apply he hs h, K.dForm_α he hs h (K.tangent_V hs) hv]
  simp

end Sphere

end Perturbation

end MathlibExt.ReebSphere

end
