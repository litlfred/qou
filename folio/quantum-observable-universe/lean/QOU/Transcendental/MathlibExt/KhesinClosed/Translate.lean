import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.IsLinkingNumberOfLink

/-!
# The two ways to write the linking number

`IsLinkingNumber` uses discs of the plane `ℝ²` and closed curves on `[0, L]`; `Link` uses discs of
`ℂ` and loops in unit time. Both are the same (`isLinkingNumber_iff`).

Archimedean step: T1 isLinkingNumber_iff unit circle by its angle
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

/-- **The two ways to write the linking number agree.** -/
theorem isLinkingNumber_iff [IsManifold I ∞ M] {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L) (hL' : 0 < L')
    (ha : IsLoop I fun s => a (L * s)) (hb : IsLoop I fun s => b (L' * s)) {n : ℤ} :
    IsLinkingNumber μ a L b L' n ↔ Link μ (fun s => a (L * s)) (fun s => b (L' * s)) n :=
  ⟨link_of_isLinkingNumber hL hL' ha hb, isLinkingNumber_of_link hL hL'⟩

end

end MathlibExt.KhesinClosed
