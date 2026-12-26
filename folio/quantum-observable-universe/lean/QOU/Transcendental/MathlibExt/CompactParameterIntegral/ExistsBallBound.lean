import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-!
# Smoothness of integrals over a compact set of parameters, step 1 of 4: `exists_ball_bound`

The overview is in `QOU.Transcendental.MathlibExt.CompactParameterIntegral`.

Archimedean step: T3 `CompactParameter.exists_ball_bound`
-/

namespace MathlibExt.CompactParameter

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff

universe u v w

/-- A function continuous on a neighbourhood of `{x} × K` is bounded near it. -/
theorem exists_ball_bound {E P V : Type*} [PseudoMetricSpace E] [TopologicalSpace P]
    [SeminormedAddCommGroup V] {K : Set P} (hK : IsCompact K) {W : Set (E × P)} (hW : IsOpen W)
    {g : E × P → V} (hg : ContinuousOn g W) {x : E} (hx : ∀ p ∈ K, (x, p) ∈ W) :
    ∃ ε > 0, ∃ C, ∀ y ∈ ball x ε, ∀ p ∈ K, (y, p) ∈ W ∧ ‖g (y, p)‖ ≤ C := by
  have hK' : IsCompact (({x} : Set E) ×ˢ K) := isCompact_singleton.prod hK
  have hKW : ({x} : Set E) ×ˢ K ⊆ W := by
    rintro ⟨y, p⟩ ⟨rfl, hp⟩
    exact hx p hp
  obtain ⟨C, hC⟩ := hK'.exists_bound_of_continuousOn (hg.mono hKW)
  have hO : IsOpen (W ∩ (fun p => ‖g p‖) ⁻¹' Iio (C + 1)) :=
    hg.norm.isOpen_inter_preimage hW isOpen_Iio
  obtain ⟨u, w, hu, -, hxu, hw, huw⟩ := generalized_tube_lemma isCompact_singleton hK hO
    (fun p hp => ⟨hKW hp, lt_of_le_of_lt (hC p hp) (lt_add_one C)⟩)
  obtain ⟨ε, hε, hεu⟩ := Metric.isOpen_iff.1 hu x (hxu rfl)
  refine ⟨ε, hε, C + 1, fun y hy p hp => ?_⟩
  have h := huw (mk_mem_prod (hεu hy) (hw hp))
  exact ⟨h.1, h.2.le⟩

end MathlibExt.CompactParameter
