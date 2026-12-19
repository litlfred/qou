import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasDerivAtTsumHornTerm

/-!
# `ClausenHorn`, step 12 of 19: `summable_hornTerm`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 summable_hornTerm
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- The horn series converges on `(−ρ, ρ)`, `ρ < 2π`. -/
lemma summable_hornTerm {ρ y : ℝ} (hρ0 : 0 < ρ) (hρ : ρ < 2 * π)
    (hy : y ∈ Ioo (-ρ) ρ) : Summable (fun m => hornTerm m y) :=
  summable_of_summable_hasDerivAt_of_isPreconnected (summable_hornBound hρ0 hρ) isOpen_Ioo
    isPreconnected_Ioo (fun m y _ => hasDerivAt_hornTerm m y)
    (fun m y hy => norm_hornDeriv_le hy m) (y₀ := 0) ⟨by linarith, hρ0⟩
    (by simpa [hornTerm_zero] using summable_zero) hy

end Polylog.ClausenHorn
