/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Convex.Hull
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

/-!
# Separated tetrahedra have disjoint interiors

If a plane weakly separates the vertices of two tetrahedra in `ℝ³`, the tetrahedra lie in the two
closed half-spaces, and a common interior point could be moved both ways along the normal without
leaving either one, which is impossible.

Archimedean step: T3 disjoint_interior_of_separated
-/

set_option autoImplicit false

namespace QOU.MassTheory.TetrahedronDimerPacking

/-- Dot product on `ℝ³`. -/
def dotR (w x : Fin 3 → ℝ) : ℝ := w 0 * x 0 + w 1 * x 1 + w 2 * x 2

theorem isLinearMap_dotR (w : Fin 3 → ℝ) : IsLinearMap ℝ (dotR w) :=
  ⟨fun x y => by simp only [dotR, Pi.add_apply]; ring,
    fun c x => by simp only [dotR, Pi.smul_apply, smul_eq_mul]; ring⟩

/-- If a plane weakly separates the vertices of two tetrahedra, their interiors are disjoint. -/
theorem disjoint_interior_of_separated (A B : Fin 4 → Fin 3 → ℝ) (w : Fin 3 → ℝ)
    (hw : 0 < dotR w w) (h : ∀ j j', dotR w (A j) ≤ dotR w (B j')) :
    Disjoint (interior (convexHull ℝ (Set.range A))) (interior (convexHull ℝ (Set.range B))) := by
  obtain ⟨m, hm⟩ := Finite.exists_max fun j => dotR w (A j)
  have hA : convexHull ℝ (Set.range A) ⊆ {x | dotR w x ≤ dotR w (A m)} :=
    convexHull_min (by rintro _ ⟨j, rfl⟩; exact hm j)
      (convex_halfSpace_le (isLinearMap_dotR w) _)
  have hB : convexHull ℝ (Set.range B) ⊆ {x | dotR w (A m) ≤ dotR w x} :=
    convexHull_min (by rintro _ ⟨j, rfl⟩; exact h m j)
      (convex_halfSpace_ge (isLinearMap_dotR w) _)
  rw [Set.disjoint_left]
  intro x hxA hxB
  have line : ∀ (e : ℝ) (S : Set (Fin 3 → ℝ)), x ∈ interior S →
      ∀ᶠ t : ℝ in nhds 0, x + (t * e) • w ∈ S := fun e S hx => by
    have hc : Continuous fun t : ℝ => x + (t * e) • w := by fun_prop
    exact hc.continuousAt.eventually_mem (by simpa using mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨t, ⟨h1, h2⟩, ht⟩ := (((line 1 _ hxA).and (line (-1) _ hxB)).filter_mono
    (nhdsWithin_le_nhds (s := Set.Ioi 0))).and self_mem_nhdsWithin |>.exists
  have ht : 0 < t := ht
  have h1 := hA h1
  have h2 := hB h2
  have e : ∀ u : ℝ, dotR w (x + u • w) = dotR w x + u * dotR w w := fun u => by
    simp only [dotR, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  simp only [Set.mem_setOf_eq, e] at h1 h2
  nlinarith [mul_pos ht hw]

end QOU.MassTheory.TetrahedronDimerPacking
