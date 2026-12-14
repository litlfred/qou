import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.OverlapLeOne

/-!
# `EDMultiplierReal`, step 3 of 18: `overlap_antitoneOn`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T1 overlap_antitoneOn
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-- **Monotone in the angle**: `p_n` decreases on `[0, π]`. -/
theorem overlap_antitoneOn (n : ℕ) : AntitoneOn (overlap n) (Set.Icc 0 π) := by
  intro a ha b hb hab
  unfold overlap
  have hc : Real.cos (b / 2) ≤ Real.cos (a / 2) :=
    Real.cos_le_cos_of_nonneg_of_le_pi (by linarith [ha.1]) (by linarith [hb.2, Real.pi_pos])
      (by linarith)
  have h0 : 0 ≤ Real.cos (b / 2) :=
    Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [hb.1, Real.pi_pos])
      (by linarith [hb.2])
  exact pow_le_pow_left₀ h0 hc _

end QOU.Optimization.EDMultiplier
