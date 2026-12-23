/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopLip
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopWindow
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopFar
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.ExistsUniqueKnotType
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Fine inscribed polygons of a regular closed curve are simple and have its knot type

`IsRegularLoop.exists_knotType_inscribed`: a regular closed curve `γ` has a knot type `K` and a
mesh `h > 0` such that every inscribed polygon on an `h`-fine sample is simple and has type `K`.
The proof builds the `FineData` of `IsRegularLoop.existsUnique_isKnotTypeOf` (window, separation,
Lipschitz bound) and applies `FineData.isSimple_inscribed`.

Archimedean step: T3 IsRegularLoop.exists_knotType_inscribed

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace IsRegularLoop

variable {γ : ℝ → E}

/-- **Fine inscribed polygons of a regular closed curve are simple and have its knot type.** -/
theorem exists_knotType_inscribed (hγ : IsRegularLoop γ) :
    ∃ K, IsKnotTypeOf γ K ∧ ∃ h > 0, ∀ (m : ℕ) (hm : 2 ≤ m) (σ : Fin (m + 1) → ℝ),
      IsFineSample σ h → ∃ hP : (inscribed γ hm σ).IsSimple, Quotient.mk _ (knotOf _ hP) = K := by
  obtain ⟨δ, hδ, hδ1, hwin⟩ := hγ.exists_window
  obtain ⟨η, hη, hfar⟩ := hγ.exists_far hδ hδ1
  obtain ⟨M, hM, hlip⟩ := hγ.exists_lip
  set h := min (δ / 8) (η / (2 * (M + 1)))
  have hpos : 0 < h := lt_min (by positivity) (by positivity)
  have hh : h ≤ δ / 8 := min_le_left _ _
  have hMh : 2 * (M * h) < η := by
    have hb : h * (2 * (M + 1)) ≤ η := (le_div_iff₀ (by positivity)).mp (min_le_right _ _)
    nlinarith
  -- the hull of a short arc lies in a ball about its start
  have hball : ∀ s, convexHull ℝ (γ '' Icc s (s + h)) ⊆ Metric.closedBall (γ s) (M * h) :=
    fun s => convexHull_min (by
      rintro _ ⟨u, ⟨hu1, hu2⟩, rfl⟩
      rw [mem_closedBall_iff_norm]
      refine (hlip s u).trans (mul_le_mul_of_nonneg_left ?_ hM)
      rw [abs_of_nonneg (by linarith)]; linarith) (convex_closedBall _ _)
  have hD : FineData γ δ h := by
    refine ⟨hγ.periodic, hδ, by linarith, hwin, fun s t h1 h2 => ?_⟩
    rw [Set.disjoint_left]
    intro x hx hx'
    have a1 := mem_closedBall_iff_norm.mp (hball s hx)
    have a2 := mem_closedBall_iff_norm.mp (hball t hx')
    have := hfar s t (by linarith) (by linarith)
    have : ‖γ t - γ s‖ ≤ ‖x - γ s‖ + ‖x - γ t‖ := by
      calc ‖γ t - γ s‖ = ‖(x - γ s) - (x - γ t)‖ := by congr 1; abel
        _ ≤ _ := norm_sub_le _ _
    linarith
  obtain ⟨K, hK, -⟩ := hD.existsUnique_isKnotTypeOf hγ.differentiable.continuous hpos
  obtain ⟨h', hh', hK'⟩ := hK
  refine ⟨K, ⟨h', hh', hK'⟩, min h h', lt_min hpos hh', fun m hm σ hS => ?_⟩
  have hP := hD.isSimple_inscribed (hS.of_le (min_le_left _ _)) (hn := hm)
  exact ⟨hP, hK' m hm σ (hS.of_le (min_le_right _ _)) hP⟩

end IsRegularLoop

end QOU.MathlibExt.PL
