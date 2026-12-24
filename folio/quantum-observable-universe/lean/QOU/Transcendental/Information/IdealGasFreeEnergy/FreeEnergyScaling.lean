import QOU.Transcendental.Information.IdealGasFreeEnergy
import QOU.Information.IdealGasSiteCounting
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `IdealGasFreeEnergy`, step 2 of 5: `freeEnergy_scaling`

Split from `QOU.Transcendental.Information.IdealGasFreeEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 freeEnergy_scaling
-/


namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))


/-- **Leading ideal gas law, scaling form.** Changing the number of sites from `U` to `U'`
changes the free energy by `-N T (log U' - log U)`, exactly. -/
theorem freeEnergy_scaling (T : ℝ) (N U U' : ℕ) (z : ℝ) (hU : 0 < U) (hU' : 0 < U')
    (hz : 0 < z) :
    freeEnergy hI T N U' z - freeEnergy hI T N U z
      = -((N : ℝ) * T) * (Real.log U' - Real.log U) := by
  rw [freeEnergy_eq hI T N U' z hU' hz, freeEnergy_eq hI T N U z hU hz]; ring

/-- Real extension of the free energy in the site count, with `c = log γ_N(z)`. It agrees
with `freeEnergy` at every positive integer (`freeEnergy_eq`). -/
noncomputable def freeEnergyExt (T : ℝ) (N : ℕ) (c : ℝ) (x : ℝ) : ℝ :=
  -T * ((N : ℝ) * Real.log x + c)


end Archimedean
end QOU.Information.IdealGasSiteCounting
