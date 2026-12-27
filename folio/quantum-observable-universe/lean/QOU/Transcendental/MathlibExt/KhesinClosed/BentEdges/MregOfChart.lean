import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.RegMap

/-!
# Edges in general position: `mreg_of_chart`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 mreg_of_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- The curve is regular in every chart that contains it. -/
def MReg (a : ℝ) (e : ℝ → M) : Prop :=
  ∀ k : OpenPartialHomeomorph M R3, SmoothChart I k → (∀ t ∈ Icc 0 a, e t ∈ k.source) →
    Reg a fun t => k (e t)

/-- Regularity in one chart is enough. -/
lemma mreg_of_chart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {a : ℝ} {γ : ℝ → R3}
    (h : Reg a γ) : MReg I a fun t => k.symm (γ t) := by
  intro k' hk' hs
  have hWo : IsOpen (k.symm ⁻¹' k'.source) := k'.open_source.preimage hk.smooth_symm.continuous
  refine Reg.map (φ := fun z => k' (k.symm z)) hWo ?_ h hs
  exact contMDiffOn_iff_contDiffOn.1
    (hk'.smooth.comp hk.smooth_symm.contMDiffOn fun z hz => hz)

end MathlibExt.KhesinClosed
