import QOU.Transcendental.MathlibExt.Dolbeault.DzbarEqZeroIff
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 5 of 23: `dz_of_hasDerivAt`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dz_of_hasDerivAt
-/

open Complex

namespace Dolbeault

/-- For a holomorphic `f`, `∂f = f'`. -/
theorem dz_of_hasDerivAt {f : ℂ → ℂ} {f' z : ℂ} (h : HasDerivAt f f' z) : dz f z = f' := by
  have hL := h.hasFDerivAt.restrictScalars ℝ
  rw [(dz_dzbar_of_hasFDerivAt hL).1]
  simp only [ContinuousLinearMap.coe_restrictScalars', ContinuousLinearMap.smulRight_apply,
    ContinuousLinearMap.one_apply, smul_eq_mul, one_mul, ContinuousLinearMap.toSpanSingleton_apply]
  ring_nf
  rw [I_sq]
  ring

end Dolbeault
