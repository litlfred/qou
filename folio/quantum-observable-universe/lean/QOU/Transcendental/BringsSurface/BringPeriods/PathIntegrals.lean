/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ChamberPath
import QOU.Transcendental.BringsSurface.BringForms.ExistsIntegrals
import QOU.Transcendental.BringsSurface.BringForms.SideIntegrals
import QOU.Transcendental.MathlibExt.FormPrimitive.ClosedPath

/-!
# The linear forms have integrals along every path on Bring's curve

Archimedean step: T2 `BringSetup.exists_hasIntegral`
-/

set_option autoImplicit false

open unitInterval

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.TriangleSides MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

theorem BringSetup.exists_hasIntegral {Λ : AddSubgroup ℂ} (hΛ : IsDiscreteGroup Λ) {u : X.X → ℂ}
    (hu : IsTorusMap Λ (form B.F B.r coeffB) u) {x y : X.X} (γ : Path x y) (a : Fin 5 → ℂ) :
    ∃ c, HasIntegral (form B.F B.r a) γ c := by
  -- the path as a map from the triangle that depends on one weight only
  have hp : Continuous fun t : Tri => γ (Set.projIcc 0 1 zero_le_one (t.1 1)) :=
    γ.continuous.comp (continuous_projIcc.comp ((continuous_apply 1).comp continuous_subtype_val))
  obtain ⟨G, hG, -⟩ := B.exists_integrals hΛ hu hp (cor 0)
  have h1 := (IsPrimAlong.sum hG a).comp (segT (cor 0) (cor 1)).continuous
  rw [← B.form_eq_sum a] at h1
  have h2 : (fun t : Tri => γ (Set.projIcc 0 1 zero_le_one (t.1 1))) ∘ segT (cor 0) (cor 1) = γ :=
    funext fun t => by
      have h3 : (segT (cor 0) (cor 1) t).1 1 = (t : ℝ) := by
        show AffineMap.lineMap (corner ℝ 0) (corner ℝ 1) (t : ℝ) 1 = (t : ℝ)
        simp [AffineMap.lineMap_apply, corner]
      show γ (Set.projIcc 0 1 zero_le_one ((segT (cor 0) (cor 1) t).1 1)) = γ t
      rw [h3, Set.projIcc_val]
  rw [h2] at h1
  exact ⟨_, _, h1, rfl⟩

end RiemannSurfaceField
