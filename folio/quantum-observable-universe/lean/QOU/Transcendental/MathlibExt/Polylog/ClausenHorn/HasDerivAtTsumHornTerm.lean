import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.SummableHornBound

/-!
# `ClausenHorn`, step 11 of 19: `hasDerivAt_tsum_hornTerm`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasDerivAt_tsum_hornTerm
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- Termwise differentiation of the horn series on `(−ρ, ρ)`, `ρ < 2π`. -/
lemma hasDerivAt_tsum_hornTerm {ρ y : ℝ} (hρ0 : 0 < ρ) (hρ : ρ < 2 * π)
    (hy : y ∈ Ioo (-ρ) ρ) :
    HasDerivAt (fun z => ∑' m, hornTerm m z) (∑' m, hornDeriv m y) y :=
  hasDerivAt_tsum_of_isPreconnected (summable_hornBound hρ0 hρ) isOpen_Ioo isPreconnected_Ioo
    (fun m y _ => hasDerivAt_hornTerm m y) (fun m y hy => norm_hornDeriv_le hy m)
    (y₀ := 0) ⟨by linarith, hρ0⟩ (by simpa [hornTerm_zero] using summable_zero) hy

end Polylog.ClausenHorn
