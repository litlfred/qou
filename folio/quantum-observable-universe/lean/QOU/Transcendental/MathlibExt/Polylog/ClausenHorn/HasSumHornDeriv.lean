import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.SummableHornTerm

/-!
# `ClausenHorn`, step 13 of 19: `hasSum_hornDeriv`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasSum_hornDeriv
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- The derivative series sums to `−log(sin(θ/2)/(θ/2))` on `(0, 2π)`. -/
lemma hasSum_hornDeriv {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun m => hornDeriv m θ) (-Real.log (Real.sin (θ / 2) / (θ / 2))) := by
  have hu : |θ / (2 * π)| < 1 := by
    rw [abs_of_pos (by positivity), div_lt_one (by positivity)]; exact h2
  have h := hasSum_neg_log_sinc_core hu (by positivity)
  have he : π * (θ / (2 * π)) = θ / 2 := by field_simp
  rw [he] at h
  convert h using 1
  funext m
  simp only [hornDeriv]
  rw [div_pow θ (2 * π) 2]
  ring

end Polylog.ClausenHorn
