import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import MathlibExt.StarConvexRay

/-!
# Smoothness of integrals over a compact interval that depend on a parameter, step 1 of 8: `exists_ball_bound`

The overview is in `QOU.Transcendental.MathlibExt.ParametricIntegralSmooth`.

Archimedean step: T3 `exists_ball_bound`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

section Bound

variable {E : Type*} [PseudoMetricSpace E] {V : Type*} [SeminormedAddCommGroup V]

/-- A function continuous on a neighbourhood of `{x} × [0, 1]` is bounded near it. -/
theorem exists_ball_bound {W : Set (E × ℝ)} (hW : IsOpen W) {g : E × ℝ → V}
    (hg : ContinuousOn g W) {x : E} (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) :
    ∃ ε > 0, ∃ C, ∀ y ∈ ball x ε, ∀ t ∈ Icc (0 : ℝ) 1, (y, t) ∈ W ∧ ‖g (y, t)‖ ≤ C := by
  have hK : IsCompact (({x} : Set E) ×ˢ Icc (0 : ℝ) 1) := isCompact_singleton.prod isCompact_Icc
  have hKW : ({x} : Set E) ×ˢ Icc (0 : ℝ) 1 ⊆ W := by
    rintro ⟨y, t⟩ ⟨rfl, ht⟩
    exact hx t ht
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn (hg.mono hKW)
  have hO : IsOpen (W ∩ (fun p => ‖g p‖) ⁻¹' Iio (C + 1)) :=
    hg.norm.isOpen_inter_preimage hW isOpen_Iio
  obtain ⟨u, w, hu, -, hxu, htw, huw⟩ := generalized_tube_lemma isCompact_singleton
    (isCompact_Icc (a := (0 : ℝ)) (b := 1)) hO
    (fun p hp => ⟨hKW hp, lt_of_le_of_lt (hC p hp) (lt_add_one C)⟩)
  obtain ⟨ε, hε, hεu⟩ := Metric.isOpen_iff.1 hu x (hxu rfl)
  refine ⟨ε, hε, C + 1, fun y hy t ht => ?_⟩
  have h := huw (mk_mem_prod (hεu hy) (htw ht))
  exact ⟨h.1, h.2.le⟩

end Bound

end MathlibExt
