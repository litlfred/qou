import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.N1Comp

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `integrable_bav`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 integrable_bav
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}

lemma integrable_bav (hφ : MeasurePreserving φ μ μ) (hf : Integrable f μ) (n : ℕ) :
    Integrable (bav φ n f) μ :=
  (integrable_finset_sum _ fun k _ => (hφ.iterate k).integrable_comp_of_integrable hf).const_mul _

end MathlibExt.KhesinClosed
