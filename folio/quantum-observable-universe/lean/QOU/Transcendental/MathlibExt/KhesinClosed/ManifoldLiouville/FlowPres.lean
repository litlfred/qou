import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville.FlowIterate

/-!
# Liouville's theorem on a closed 3-manifold: `flow_pres`

One step towards `continuous_flow_manifold`; see `ManifoldLiouville.lean`.

Archimedean step: T2 flow_pres
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {μ : ThreeForm I M} {ξ : Field I M} {g : ℝ → M → M}
variable [CompactSpace M]

/-- **Liouville's theorem** on a closed `3`-manifold. -/
theorem flow_pres [MeasurableSpace M] [BorelSpace M] {ν : Measure M} (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) (t : ℝ) : MeasurePreserving (g t) ν ν := by
  obtain ⟨ε, hε, -, hp⟩ := exists_uniform_box h hν hg
  obtain ⟨n, hn, hs⟩ := exists_short t hε
  have := (hp _ hs).iterate n
  rwa [← flow_iterate h hg, mul_div_cancel₀ t (Nat.cast_ne_zero.2 hn.ne')] at this

end

end MathlibExt.KhesinClosed
