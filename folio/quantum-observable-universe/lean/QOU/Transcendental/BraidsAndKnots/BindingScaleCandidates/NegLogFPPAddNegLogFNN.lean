import QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import QOU.Core.BindingScaleCandidates

/-!
# `BindingScaleCandidates`, step 2 of 4: `neg_log_fPP_add_neg_log_fNN`

Split from `QOU.Transcendental.BraidsAndKnots.BindingScaleCandidates` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 neg_log_fPP_add_neg_log_fNN
-/


namespace QOU.Hecke.BindingScaleCandidates

open Finset


section BondLevelReal

/-- Over `ℝ` with `0 < q`: the two pure-crossing bond energies sum to
`2 ln [2]_q`, so `ln [2]_q` is the per-strand coefficient **inside** `S`.
Multiplying the scale by `[2]_q` (or by `z_D`, or by `1/(q²+1)`) would count a
factor the law already carries. -/
theorem neg_log_fPP_add_neg_log_fNN (q : ℝ) (hq : 0 < q) :
    -Real.log (fPP q) + -Real.log (fNN q) = 2 * Real.log (quantumTwo q) := by
  have hq0 : IsUnit q := isUnit_iff_ne_zero.mpr hq.ne'
  have h21 : IsUnit (q ^ 2 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
  have hpp : 0 < fPP q := by
    unfold fPP markovZ; rw [Ring.inverse_eq_inv']; positivity
  have hnn : 0 < fNN q := by unfold fNN; rw [Ring.inverse_eq_inv']; positivity
  have h2 : 0 < quantumTwo q := by unfold quantumTwo; rw [Ring.inverse_eq_inv']; positivity
  have key : Real.log (fPP q) + Real.log (fNN q) = -(2 * Real.log (quantumTwo q)) := by
    rw [← Real.log_mul hpp.ne' hnn.ne', fPP_mul_fNN q hq0 h21, Ring.inverse_eq_inv',
      Real.log_pow, Real.log_inv]
    push_cast
    ring
  linarith [key]

end BondLevelReal

/-! ## §3. A fitted "best scale" is the geometric mean of the residuals -/

section BestScale

variable {ι : Type*}

/-- The log-least-squares residual of the additive law `B = E·S` at scale
`E > 0`, over a sample with `B_i, S_i > 0`. -/
noncomputable def logResidual (s : Finset ι) (B S : ι → ℝ) (E : ℝ) : ℝ :=
  ∑ i ∈ s, (Real.log (B i) - Real.log (E * S i)) ^ 2


end BestScale
end QOU.Hecke.BindingScaleCandidates
