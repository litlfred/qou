import QOU.Transcendental.MathlibExt.KhesinClosed.RandomRung
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartChange
import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread

/-!
# Gauss's density of a curve and a segment of another chart: `chartCBall_eq`

One step towards `exists_gauss_rung`; see `GaussInCharts.lean`.

Archimedean step: T2 chartCBall_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma chartCBall_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    chartCBall k R = k.symm '' {z | nrm z ≤ R} := by
  ext x; constructor
  · exact fun h => ⟨k x, h.2, k.left_inv h.1⟩
  · rintro ⟨z, hz, rfl⟩
    exact ⟨hk.symm_mem z, by rw [mem_preimage, hk.right_inv]; exact hz⟩

end MathlibExt.KhesinClosed
