import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.IntegrableBav

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `n1_sum_le`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 n1_sum_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}

lemma n1_sum_le {ι : Type*} (s : Finset ι) {F : ι → Ω → ℝ}
    (hF : ∀ i ∈ s, AEStronglyMeasurable (F i) μ) :
    n1 μ (fun x => ∑ i ∈ s, F i x) ≤ ∑ i ∈ s, n1 μ (F i) := by
  unfold n1
  rw [← lintegral_finset_sum' _ fun i hi => (hF i hi).enorm]
  exact lintegral_mono fun x => enorm_sum_le _ _

end MathlibExt.KhesinClosed
