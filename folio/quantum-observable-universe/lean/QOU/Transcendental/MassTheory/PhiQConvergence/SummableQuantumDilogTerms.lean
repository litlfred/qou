import QOU.Transcendental.MassTheory.PhiQConvergence.SummableQInvGeometric

/-!
# `PhiQConvergence`, step 2 of 5: `summable_quantumDilog_terms`

Split from `QOU.Transcendental.MassTheory.PhiQConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiQConvergence.lean`.

Archimedean step: T2 summable_quantumDilog_terms
-/

namespace QOU.MassEndomorphism.PhiQConvergence

-- Ref: [habiro2004cyclotomic] §2 q-Pochhammer convergence; std analysis
/-- The terms `a k = q^{-(k+1)} z` are summable for `1 < q` (any `z`).
    This is the geometric summability repackaged in the `* z` form used
    by the multipliability proofs below. -/
theorem summable_quantumDilog_terms {q z : ℝ} (hq : 1 < q) :
    Summable (fun k : ℕ => q ^ (-((k : ℤ) + 1)) * z) :=
  (summable_q_inv_geometric hq).mul_right z

end QOU.MassEndomorphism.PhiQConvergence
