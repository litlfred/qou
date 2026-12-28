/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberCurves
import QOU.BringsSurface.CurveTriangulation.TriangleSides
import QOU.Transcendental.BringsSurface.CurveTriangulation.FormsZero
import QOU.Transcendental.MathlibExt.FormPrimitive.PathIntegral

/-!
# The midpoint of a side lies on the side

Archimedean step: T2 `midT_self`
-/

set_option autoImplicit false

open unitInterval

open scoped Manifold

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.TriangleSides

open QOU.Core.AngledGluing MathlibExt.FormPrimitive

namespace RiemannSurfaceField

/-- **A triangulation of `X` by the 240 chambers.** Two points of chambers are the same point of `X`
exactly when they have the same weights and the chambers have the same vertices where the weights
are positive. -/
structure ChamberTriangulation (X : Type*) [TopologicalSpace X] where
  /-- The chambers. -/
  T : Fin 240 → C(Tri, X)
  surj : ∀ x, ∃ i t, T i t = x
  eq_iff : ∀ i j t u, T i t = T j u ↔ t = u ∧ ∀ k, 0 < t.1 k → wt k i = wt k j

/-- The midpoint of a side. -/
noncomputable def midT (e : Fin 3) : Tri := ⟨mid (1 / 2) e, (mid_mem (by norm_num) e).1⟩

theorem midT_self (e : Fin 3) : (midT e).1 e = 0 := (mid_mem (R := ℝ) (by norm_num) e).2.1

end RiemannSurfaceField
