import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.Cl2EqHorn

/-!
# `ClausenHorn`, step 15 of 19: `hasSum_hornTerm`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasSum_hornTerm
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- Summability and sum of the `m`-indexed horn series. -/
lemma hasSum_hornTerm {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasSum (fun m => hornTerm m θ) (ClausenFunctionMathlibFiller.Cl_2 θ - θ + θ * Real.log θ) := by
  have hs := summable_hornTerm (ρ := (θ + 2 * π) / 2) (by linarith) (by linarith)
    (y := θ) ⟨by linarith, by linarith⟩
  convert hs.hasSum using 1
  rw [Cl_2_eq_horn h0 h2]
  ring

end Polylog.ClausenHorn
