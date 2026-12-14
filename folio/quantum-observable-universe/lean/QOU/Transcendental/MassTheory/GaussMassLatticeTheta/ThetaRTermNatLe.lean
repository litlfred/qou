import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.GaussMass2LatticeCut

/-!
# `GaussMassLatticeTheta`, step 7 of 9: `thetaRTerm_nat_le`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T3 thetaRTerm_nat_le
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

/-! ### `θ(s)` as a located cut -/

/-- The term `e^{−πsn²}` of `θ(s)`. -/
noncomputable def thetaRTerm (s : ℝ) (n : ℤ) : ℝ := Real.exp (-π * s * (n : ℝ) ^ 2)

/-- The symmetric partial sum `Σ_{n<N} (e^{−πsn²} + e^{−πs(n+1)²})` of `θ(s)`. -/
noncomputable def thetaRPartial (s : ℝ) (N : ℕ) : ℝ :=
  ∑ n ∈ Finset.range N, (thetaRTerm s n + thetaRTerm s (-((n : ℤ) + 1)))

theorem thetaRTerm_nat_le (s : ℝ) (hs : 0 < s) (n : ℕ) :
    thetaRTerm s n ≤ Real.exp (-π * s) ^ n := by
  have hpi : 0 < π := pi_pos
  have hn : (n : ℝ) ≤ (n : ℝ) ^ 2 := by
    rcases Nat.eq_zero_or_pos n with h | h
    · simp [h]
    · have : (1 : ℝ) ≤ n := by exact_mod_cast h
      nlinarith
  rw [thetaRTerm, ← Real.exp_nat_mul]
  refine Real.exp_le_exp.mpr ?_
  push_cast
  nlinarith [mul_pos hpi hs]

end GaussMassLatticeTheta
end QOU.Archimedean
