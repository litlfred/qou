import QOU.Transcendental.Information.IdealGasFreeEnergy.HasDerivAtFreeEnergyExt
import QOU.Information.IdealGasSiteCounting
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `IdealGasFreeEnergy`, step 4 of 5: `pV_eq_NT`

Split from `QOU.Transcendental.Information.IdealGasFreeEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pV_eq_NT
-/


namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))


omit hI in
/-- **Leading ideal gas law, derivative form.** `P V := -x dF/dx = N T`. -/
theorem pV_eq_NT (T : ℝ) (N : ℕ) (c x : ℝ) (hx : 0 < x) :
    -x * deriv (freeEnergyExt T N c) x = (N : ℝ) * T := by
  rw [(hasDerivAt_freeEnergyExt T N c x hx.ne').deriv]
  field_simp

/-- The anomaly-corrected equation of state `P V = N T (1 + c)`, stated in scaling form on a
free energy indexed by the site count. -/
class AnomalyCorrectedScaling (F : ℕ → ℝ) (N : ℕ) (T c : ℝ) : Prop where
  scaling : ∀ U U' : ℕ, 0 < U → 0 < U' →
    F U' - F U = -((N : ℝ) * T * (1 + c)) * (Real.log U' - Real.log U)


end Archimedean
end QOU.Information.IdealGasSiteCounting
