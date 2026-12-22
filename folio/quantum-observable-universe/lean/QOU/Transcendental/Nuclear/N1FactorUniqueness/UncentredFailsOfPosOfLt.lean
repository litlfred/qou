import QOU.Transcendental.Nuclear.N1FactorUniqueness.UncentredFails
import QOU.Transcendental.Nuclear.N1FactorUniqueness

/-!
# `N1FactorUniqueness`, step 7 of 8: `uncentred_fails_of_pos_of_lt`

Split from `QOU.Transcendental.Nuclear.N1FactorUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 uncentred_fails_of_pos_of_lt
-/

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- The physically relevant form: for a defect strictly between `0` and `2π` —
which the D-frame `δ = h²/2` is, being small and positive — the un-recentred
cosine is not bar-invariant.  Needs only `0 < π`, no numeric bound. -/
theorem uncentred_fails_of_pos_of_lt {δ : ℝ} (h0 : 0 < δ) (h2 : δ < 2 * π) :
    ¬ BarInvariant δ 0 1 := by
  refine uncentred_fails (fun k hk => ?_)
  subst hk
  have hpi : (0:ℝ) < π := Real.pi_pos
  have hk1 : (0:ℝ) < (k:ℝ) := by nlinarith
  have hk2 : ((k:ℝ)) < 1 := by nlinarith
  have : (0:ℤ) < k := by exact_mod_cast hk1
  have : k < 1 := by exact_mod_cast hk2
  omega

end QOU.QBeta.N1FactorUniqueness
