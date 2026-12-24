import QOU.Transcendental.MathlibExt.Polylog.Clausen.CosNatMulPiPrime

/-!
# `Clausen`, step 2 of 15: `mem_Icc_div`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T1 mem_Icc_div
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-! ### The Bernoulli Fourier series in the angle variable -/

lemma mem_Icc_div (θ : ℝ) (hθ : θ ∈ Icc 0 (2 * π)) : θ / (2 * π) ∈ Icc (0 : ℝ) 1 := by
  have hπ : 0 < 2 * π := by positivity
  refine ⟨div_nonneg hθ.1 hπ.le, (div_le_one hπ).2 hθ.2⟩

end Polylog.Clausen
