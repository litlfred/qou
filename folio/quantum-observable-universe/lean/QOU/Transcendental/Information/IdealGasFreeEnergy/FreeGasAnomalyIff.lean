import QOU.Transcendental.Information.IdealGasFreeEnergy.PVEqNT
import QOU.Information.IdealGasSiteCounting
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `IdealGasFreeEnergy`, step 5 of 5: `freeGas_anomaly_iff`

Split from `QOU.Transcendental.Information.IdealGasFreeEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 freeGas_anomaly_iff
-/


namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))


/-- **The free gas carries no anomaly.** With `N T ≠ 0`, the counting free energy satisfies
the corrected scaling law exactly when `c = 0`. -/
theorem freeGas_anomaly_iff (T c : ℝ) (N : ℕ) (z : ℝ) (hz : 0 < z)
    (hNT : (N : ℝ) * T ≠ 0) :
    AnomalyCorrectedScaling (fun U => freeEnergy hI T N U z) N T c ↔ c = 0 := by
  constructor
  · intro h
    have h12 := h.scaling 1 2 one_pos two_pos
    rw [freeEnergy_scaling hI T N 1 2 z one_pos two_pos hz] at h12
    have hlog : Real.log (2 : ℕ) - Real.log (1 : ℕ) ≠ 0 := by
      simp only [Nat.cast_ofNat, Nat.cast_one, Real.log_one, sub_zero]
      exact (Real.log_pos one_lt_two).ne'
    have : (N : ℝ) * T * c * (Real.log (2 : ℕ) - Real.log (1 : ℕ)) = 0 := by
      linear_combination h12
    rcases mul_eq_zero.1 this with h0 | h0
    · rcases mul_eq_zero.1 h0 with h1 | h1
      · exact absurd h1 hNT
      · exact h1
    · exact absurd h0 hlog
  · rintro rfl
    exact ⟨fun U U' hU hU' => by rw [freeEnergy_scaling hI T N U U' z hU hU' hz]; ring⟩


end Archimedean
end QOU.Information.IdealGasSiteCounting
