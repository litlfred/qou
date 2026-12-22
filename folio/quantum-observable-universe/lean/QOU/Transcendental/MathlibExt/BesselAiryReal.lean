import QOU.Transcendental.MathlibExt.BesselAiryReal.OneLeGammaOfTwoLe
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselSeriesSummable
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# QOU.Transcendental.MathlibExt.BesselAiryReal — Bessel `J_ν` and Airy `Ai` Real Power Series

Real-analytic `Gamma`-normalised `tsum` layer behind the transcendental boundary (`qou-dk7p`);
the generic `[Field K]` / strict-ordered-field Maclaurin coefficient recurrences and factorial
bounds live in `MathlibExt/BesselAiry.lean`.

-- Ref: [johansson2001] K. Johansson, Ann. Probab. 29 (2001) 1–35, Lemma 3.9 (Bessel/Airy power series).

This file is split into a chain under `BesselAiryReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

/-- The series `Σ_m x^m / (m! Γ(m+ν+1))`. -/
noncomputable def besselSeries (ν x : ℝ) : ℝ := ∑' m, besselSeriesTerm ν x m

theorem airyA_nonneg_le (k : ℕ) : 0 ≤ airyA k ∧ airyA k ≤ 1 / (k ! : ℝ) := by
  have heq : ∀ n : ℕ, airyA n = airyACoeff (K := ℝ) n := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => simp [airyA, airyACoeff, ih]
  simpa [heq k] using airyACoeff_nonneg_le (K := ℝ) k

theorem airyB_nonneg_le (k : ℕ) : 0 ≤ airyB k ∧ airyB k ≤ 1 / (k ! : ℝ) := by
  have heq : ∀ n : ℕ, airyB n = airyBCoeff (K := ℝ) n := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => simp [airyB, airyBCoeff, ih]
  simpa [heq k] using airyBCoeff_nonneg_le (K := ℝ) k

/-- The even Airy solution `f(x) = Σ a_k x^{3k}`, `f(0) = 1`, `f'(0) = 0`. -/
noncomputable def airyF (x : ℝ) : ℝ := ∑' k, airyA k * x ^ (3 * k)

/-- The odd Airy solution `g(x) = Σ b_k x^{3k+1}`, `g(0) = 0`, `g'(0) = 1`. -/
noncomputable def airyG (x : ℝ) : ℝ := ∑' k, airyB k * x ^ (3 * k + 1)
end MathlibExt.BesselAiry
