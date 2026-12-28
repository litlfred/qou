/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.MidTSelf

/-!
# Two neighbouring triangles agree on their common side

Archimedean step: T2 `nb_eq`
-/

set_option autoImplicit false

open unitInterval

open scoped Manifold

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.TriangleSides

open QOU.Core.AngledGluing MathlibExt.FormPrimitive

namespace RiemannSurfaceField

/-- The segment between two points of the triangle. -/
noncomputable def segT (a b : Tri) : Path a b where
  toFun t := ⟨AffineMap.lineMap a.1 b.1 (t : ℝ),
    (convex_stdSimplex ℝ (Fin 3)).lineMap_mem a.2 b.2 t.2⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact AffineMap.lineMap_continuous.comp continuous_subtype_val
  source' := Subtype.ext (by simp)
  target' := Subtype.ext (by simp)

namespace ChamberTriangulation

variable {X : Type*} [TopologicalSpace X] (K : ChamberTriangulation X) (o : Bool)

theorem nb_eq (i : Fin 240) {e : Fin 3} {t : Tri} (h : t.1 e = 0) : K.T (nb e i) t = K.T i t :=
  (K.eq_iff _ _ _ _).2 ⟨rfl, fun k hk => wt_nb e k (fun h1 => by
      rw [h1, h] at hk; exact lt_irrefl _ hk) i⟩

end ChamberTriangulation

end RiemannSurfaceField
