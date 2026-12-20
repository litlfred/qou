import QOU.Transcendental.Information.IdealGasFreeEnergy.FreeEnergyScaling
import QOU.Information.IdealGasSiteCounting
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `IdealGasFreeEnergy`, step 3 of 5: `hasDerivAt_freeEnergyExt`

Split from `QOU.Transcendental.Information.IdealGasFreeEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_freeEnergyExt
-/


namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))


omit hI in
theorem hasDerivAt_freeEnergyExt (T : ℝ) (N : ℕ) (c x : ℝ) (hx : x ≠ 0) :
    HasDerivAt (freeEnergyExt T N c) (-T * ((N : ℝ) * x⁻¹)) x := by
  unfold freeEnergyExt
  exact (((Real.hasDerivAt_log hx).const_mul (N : ℝ)).add_const c).const_mul (-T)


end Archimedean
end QOU.Information.IdealGasSiteCounting
