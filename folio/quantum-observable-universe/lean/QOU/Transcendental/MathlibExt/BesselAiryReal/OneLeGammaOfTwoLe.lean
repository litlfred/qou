import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 1 of 9: `one_le_Gamma_of_two_le`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 one_le_Gamma_of_two_le
-/

namespace MathlibExt.BesselAiry

open Real Filter Topology
open scoped Nat

/-! ## Bessel -/

/-- The entire power series `Σ_m x^m / (m! Γ(m+ν+1))`. `J_ν(t) = (t/2)^ν · besselSeries ν (−(t/2)²)`. -/
noncomputable def besselSeriesTerm (ν x : ℝ) (m : ℕ) : ℝ :=
  x ^ m / ((m ! : ℝ) * Gamma (m + ν + 1))

/-- For `s ≥ 2`, `Γ(s) ≥ 1` (monotonicity of `Γ` on `[2, ∞)` and `Γ(2) = 1`). -/
theorem one_le_Gamma_of_two_le {s : ℝ} (hs : 2 ≤ s) : 1 ≤ Gamma s := by
  have h2 : Gamma 2 = 1 := Real.Gamma_two
  rcases eq_or_lt_of_le hs with h | h
  · rw [← h, h2]
  · have := Real.Gamma_strictMonoOn_Ici (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hs) h
    linarith
end MathlibExt.BesselAiry
