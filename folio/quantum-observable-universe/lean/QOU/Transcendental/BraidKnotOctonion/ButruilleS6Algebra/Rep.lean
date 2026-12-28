import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.DotLCrossL

/-!
# The Lie algebra of `G₂` in the continuous linear maps of `ℝ⁷`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.exists_exp`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open MathlibExt.CrossSeven NormedSpace

/-- **The exponentials of the Lie algebra lie in the group.** -/
theorem exists_exp {a : End7} (ha : a ∈ lieG2) : ∃ g, rep7 g = exp ℝ a := by
  have h (x y z : V7 ℝ) : cross7 (exp ℝ a x) (exp ℝ a y) ⬝ᵥ exp ℝ a z = cross7 x y ⬝ᵥ z := by
    have k := MathlibExt.exp_trilinear (ContinuousLinearMap.id ℝ End7) (fun _ => rfl)
      (fun _ _ _ => rfl) crossL dotL (a := a) (fun x y z => by
        rw [dotL_crossL, dotL_crossL, dotL_crossL]
        exact ha.form x y z) x y z
    rwa [dotL_crossL, dotL_crossL] at k
  obtain ⟨g, hg⟩ := G2.exists_lin (A := ((exp ℝ a : End7) : V7 ℝ →ₗ[ℝ] V7 ℝ)) h
  exact ⟨g, ContinuousLinearMap.ext fun x => DFunLike.congr_fun hg x⟩

end QOU.Eightfold.ButruilleNK.S6
