/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.NbEq
import QOU.BringsSurface.CurveTriangulation.ChamberCurves
import QOU.BringsSurface.CurveTriangulation.TriangleSides
import QOU.Transcendental.BringsSurface.CurveTriangulation.FormsZero
import QOU.Transcendental.MathlibExt.FormPrimitive.PathIntegral

/-!
# Paths through the chambers of a surface

`ChamberTriangulation X` is a triangulation of a space `X` by the 240 chambers. A closed curve of
the combinatorial surface `sides o` gives a closed path in `X` (`ChamberTriangulation.path`): in
each chamber it is the segment from the midpoint of the side of entry to the midpoint of the side of
exit.

If `v i` is a primitive of a form along the chamber `i`, then the integral of the form along this
path is the value on the curve of the cochain `diff V`, with `V` the values of `v` at the midpoints
(`hasIntegral_path`).

Archimedean step: T2 `hasIntegral_path`
-/

set_option autoImplicit false

open unitInterval

open scoped Manifold

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.TriangleSides

open QOU.Core.AngledGluing MathlibExt.FormPrimitive

namespace RiemannSurfaceField

namespace ChamberTriangulation

variable {X : Type*} [TopologicalSpace X] (K : ChamberTriangulation X) (o : Bool)

/-- The midpoint of a side of a chamber. -/
noncomputable def point (d : Fin 240 × Fin 3) : X := K.T d.1 (midT d.2)

/-- The segment in the chamber of `d` from the side `d` to the side of exit. -/
noncomputable def seg (b : Bool) (d : Fin 240 × Fin 3) :
    Path (K.point d) (K.point ((sides o).move b d)) :=
  ((segT (midT d.2) (midT ((sides o).exit b d).2)).map (K.T d.1).continuous).cast rfl (by
    have h : ((sides o).exit b d).1 = d.1 := by cases b <;> rfl
    exact (K.nb_eq _ (midT_self _)).trans (by rw [h]))

/-- The path that enters through `d` and has `N` segments with the turns `b`. -/
noncomputable def walkPath (d : Fin 240 × Fin 3) (b : ℕ → Bool) :
    (N : ℕ) → Path (K.point d) (K.point (walk (sides o).move d b N))
  | 0 => Path.refl _
  | N + 1 => (walkPath d b N).trans (K.seg o (b N) _)

/-- **The closed path of a closed curve.** -/
noncomputable def path {o : Bool} (C : (sides o).Curve) :
    Path (K.point C.start) (K.point C.start) :=
  (K.walkPath o C.start C.turns C.length).cast rfl (by rw [C.closed])

variable [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X] {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}
  {v : Fin 240 → Tri → ℂ}

theorem hasIntegral_path (h0 : ∀ x, ∃ W, IsPrim ω W x) (hv : ∀ i, IsPrimAlong ω (K.T i) (v i))
    {o : Bool} (C : (sides o).Curve) :
    HasIntegral ω (K.path C) (C.eval ((sides o).diff fun d => v d.1 (midT d.2))) := by
  have h1 : ∀ b d, HasIntegral ω (K.seg o b d)
      ((sides o).arc ((sides o).diff fun d => v d.1 (midT d.2)) b d) := fun b d => by
    have h : ((sides o).exit b d).1 = d.1 := by cases b <;> rfl
    rw [Sides.arc_diff]
    refine ⟨v d.1 ∘ segT (midT d.2) (midT ((sides o).exit b d).2),
      (hv d.1).comp (segT _ _).continuous, ?_⟩
    simp only [Function.comp_apply, Path.target, Path.source, h]
  have h2 : ∀ N, HasIntegral ω (K.walkPath o C.start C.turns N)
      ((sides o).period ((sides o).diff fun d => v d.1 (midT d.2)) C.start C.turns N) := fun N => by
    induction N with
    | zero => exact HasIntegral.refl (h0 _)
    | succ N ih =>
      rw [Sides.period, Finset.sum_range_succ]
      exact ih.trans (h1 _ _)
  exact h2 C.length

end ChamberTriangulation

end RiemannSurfaceField
