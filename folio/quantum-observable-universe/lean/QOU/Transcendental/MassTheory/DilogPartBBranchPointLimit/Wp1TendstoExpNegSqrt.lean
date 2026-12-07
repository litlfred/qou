import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.Wp1TendstoExpNegOfFractBound

/-!
# `DilogPartBBranchPointLimit`, step 13 of 14: `wp1_tendsto_expNegSqrt`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 wp1_tendsto_expNegSqrt
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **Unconditional Dilog Part B W-P1 limit for `x = e^{−√D}`** — the quadratic-surd
    instance of `wp1_tendsto_expNeg_of_fractBound`.  For any irrational `√D`,
    `sqrt_fract_badlyApproximable` supplies the fract-bound, so the limit
    `→ π²/6 − Li₂(e^{−√D})` holds unconditionally.  This is the payoff of the
    Diophantine Mathlib-gap infra: the open uniform Diophantine input is *proved* for
    the quadratic-surd class. -/
theorem wp1_tendsto_expNegSqrt {D : ℕ} (hD : Irrational (Real.sqrt (D : ℝ))) :
    ∃ (q : ℕ → ℝ) (n : ℕ → ℕ),
      Tendsto (fun j => (1 - q j) * ∑ k ∈ Finset.range (n j),
          Real.log (1 - Real.exp (-Real.sqrt (D : ℝ)) * (q j) ^ k))
        atTop (𝓝 (Real.pi ^ 2 / 6 - LiTwo (Real.exp (-Real.sqrt (D : ℝ))))) := by
  have hDpos : (0 : ℝ) < (D : ℝ) := by
    have hD1 : (D : ℝ) ≠ 0 := fun h => hD (by rw [h, Real.sqrt_zero]; exact ⟨0, by norm_num⟩)
    exact lt_of_le_of_ne (Nat.cast_nonneg D) (Ne.symm hD1)
  have hApos : 0 < Real.sqrt (D : ℝ) := Real.sqrt_pos.mpr hDpos
  exact wp1_tendsto_expNeg_of_fractBound hApos
    (MathlibExt.surd_fract_badlyApproximable
      (fun q hq => hD ⟨q, hq⟩) hApos (Real.sq_sqrt hDpos.le))

end QOU.Archimedean
