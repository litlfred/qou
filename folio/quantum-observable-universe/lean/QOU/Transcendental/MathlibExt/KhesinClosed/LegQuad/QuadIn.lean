import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops

/-!
# Linking numbers with the quadrilaterals of the end loops: `quad_in`

One step towards `leg_quad`; see `LegQuad.lean`.

Archimedean step: T2 quad_in
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}

section quads

variable (hμ : IsVolumeForm μ) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

omit [BorelSpace M] [IsManifold I ∞ M] in
include hk hρ in
lemma quad_in (A B z : R3) (x' x : M) (i : Fin 4) : (∀ t ∈ Icc (0 : ℝ) 1,
    quad k ρ A B z x' x i t ∈ k.source ∧ nrm (k (quad k ρ A B z x' x i t)) ≤ bd A B z) ∧
      ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
        nrm (deriv (fun t => k (quad k ρ A B z x' x i t)) t) ≤ 2 * bd A B z := by
  obtain ⟨p, q, hp, hq, h1⟩ := quad_seg hρ A B z x' x i
  rw [h1]
  refine ⟨fun t ht => ⟨hk.symm_mem _, ?_⟩, Eventually.of_forall fun t _ => ?_⟩
  · rw [chart_cseg hk.target]; exact nrm_segment_le hp hq ht
  · rw [deriv_cseg hk.target, sub_eq_add_neg]
    have := nrm_add_le q (-p)
    rw [nrm_neg] at this
    linarith

end quads

end

end MathlibExt.KhesinClosed
