import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.N1SumLe

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `n1_const_mul`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 n1_const_mul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}

lemma n1_const_mul (c : ℝ) (f : Ω → ℝ) : n1 μ (fun x => c * f x) = ‖c‖ₑ * n1 μ f := by
  unfold n1
  simp only [enorm_mul]
  exact lintegral_const_mul' _ _ enorm_ne_top

end MathlibExt.KhesinClosed
