import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PrismPushFst
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 7 of 15: `prismPush_symm_fst`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 prismPush_symm_fst
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}
section Prism
variable [FiniteDimensional ℝ E]
variable (hr : ∀ i, 0 < r i) {v : E} (hv : gauge (polySet φ r) v < 1)
include hr hv

lemma prismPush_symm_fst (p : ℝ × E) : ((prismPush hr hv).symm p).1 = p.1 := by
  conv_rhs => rw [← (prismPush hr hv).apply_symm_apply p]
  rw [prismPush_fst]
end Prism
end QOU.MathlibExt.PL
