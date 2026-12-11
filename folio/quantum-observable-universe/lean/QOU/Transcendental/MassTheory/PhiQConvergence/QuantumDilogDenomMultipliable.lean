import QOU.Transcendental.MassTheory.PhiQConvergence.SummableQuantumDilogTerms

/-!
# `PhiQConvergence`, step 3 of 5: `quantumDilog_denom_multipliable`

Split from `QOU.Transcendental.MassTheory.PhiQConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiQConvergence.lean`.

Archimedean step: T2 quantumDilog_denom_multipliable
-/

namespace QOU.MassEndomorphism.PhiQConvergence

/-- The denominator product `∏ (1 - q^{-(k+1)} z)` is `Multipliable`. -/
-- Ref: [leitner2026] prop:beta-decay-energy-scale §"calibration cross-check"
theorem quantumDilog_denom_multipliable {q z : ℝ} (hq : 1 < q) :
    Multipliable (fun k : ℕ => 1 - q ^ (-((k : ℤ) + 1)) * z) := by
  have hsum : Summable (fun k : ℕ => -(q ^ (-((k : ℤ) + 1)) * z)) :=
    (summable_quantumDilog_terms (z := z) hq).neg
  have h := Real.multipliable_one_add_of_summable hsum
  -- `1 + (-(a k)) = 1 - a k`
  simpa [sub_eq_add_neg] using h

end QOU.MassEndomorphism.PhiQConvergence
