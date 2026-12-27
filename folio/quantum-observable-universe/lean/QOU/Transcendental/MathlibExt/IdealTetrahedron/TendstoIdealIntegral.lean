import QOU.Transcendental.MathlibExt.IdealTetrahedron.AreaSymm

/-!
# The volume integral of an ideal tetrahedron, step 6 of 14: `tendsto_idealIntegral`

The overview is in `QOU.Transcendental.MathlibExt.IdealTetrahedron`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tendsto_idealIntegral`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The integrals converge to the integral at the four lines, for the standard approach to the corners. -/
theorem tendsto_idealIntegral {a b c e : Fin 2 → ℂ} (h₁ : area a b ≠ 0) (h₂ : area a c ≠ 0)
    (h₃ : area a e ≠ 0) (h₄ : area b c ≠ 0) (h₅ : area b e ≠ 0) (h₆ : area c e ≠ 0) :
    Tendsto (fun n => tetraIntegral (rankOne a + cornerScale n ^ 2 • rankOne (perpVec a)) (rankOne b + cornerScale n ^ 2 • rankOne (perpVec b)) (rankOne c + cornerScale n ^ 2 • rankOne (perpVec c))
      (rankOne e + cornerScale n ^ 2 • rankOne (perpVec e))) atTop (𝓝 (idealIntegral a b c e)) :=
  tendsto_tetraIntegral _ _ _ _ h₁ h₂ h₃ h₄ h₅ h₆

end MathlibExt.GeneralLinear
