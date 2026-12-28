/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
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

Archimedean step: T2 `ChamberTriangulation.hasIntegral_path`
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
