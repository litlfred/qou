import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.N1BavLe

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `n1_bav_sub_le`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 n1_bav_sub_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}

lemma n1_bav_sub_le (hφ : MeasurePreserving φ μ μ) (hf : AEStronglyMeasurable f μ)
    (hh : AEStronglyMeasurable h μ) (n : ℕ) :
    n1 μ (fun x => bav φ n f x - bav φ n h x) ≤ n1 μ (fun x => f x - h x) := by
  have e : (fun x => bav φ n f x - bav φ n h x) = bav φ n fun x => f x - h x := by
    funext x
    simp only [bav, Finset.sum_sub_distrib, mul_sub]
  rw [e]
  exact n1_bav_le hφ (hf.sub hh) n

end MathlibExt.KhesinClosed
