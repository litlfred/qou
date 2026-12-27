import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.GaugeCongr

/-!
# Gauges: ways to measure the speed of a curve: `chartGauge_of_mem`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 chartGauge_of_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The Euclidean length in the chart `k`, on the closed ball of radius `R`. -/
def chartGauge (k : OpenPartialHomeomorph M R3) (R : ℝ) : Gauge I M := fun x v =>
  (k.source ∩ k ⁻¹' {z | nrm z ≤ R}).indicator (fun _ => (1 : ℝ)) x *
    nrm (mfderiv I 𝓘(ℝ, R3) k x v : R3)

lemma chartGauge_of_mem {k : OpenPartialHomeomorph M R3} {R : ℝ} {x : M} (hx : x ∈ k.source)
    (hR : nrm (k x) ≤ R) (v : TangentSpace I x) :
    chartGauge k R x v = nrm (mfderiv I 𝓘(ℝ, R3) k x v : R3) := by
  have h : x ∈ k.source ∩ k ⁻¹' {z | nrm z ≤ R} := ⟨hx, hR⟩
  rw [chartGauge, indicator_of_mem h, one_mul]

end

end MathlibExt.KhesinClosed
