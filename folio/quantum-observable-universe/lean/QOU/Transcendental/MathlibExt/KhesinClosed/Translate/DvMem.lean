import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.CrossSignEq

/-!
# The two ways to write the linking number: `dv_mem`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 dv_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

/-- The points and times in the two ways. -/
def plt {L : ℝ} (hL : 0 < L) : ℂ × ℝ ≃ KhesinCorrected.E2 × ℝ :=
  pl.toEquiv.prodCongr (Equiv.mulLeft₀ L hL.ne')

lemma dv_mem {L : ℝ} (hL : 0 < L) {s : ℝ} (hs : s ∈ Icc 0 L) :
    s / L ∈ Icc (0 : ℝ) 1 ∧ L * (s / L) = s :=
  ⟨⟨div_nonneg hs.1 hL.le, (div_le_one hL).2 hs.2⟩, mul_div_cancel₀ _ hL.ne'⟩

end

end MathlibExt.KhesinClosed
