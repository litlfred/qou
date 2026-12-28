import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.DotLCrossL

/-!
# The Lie algebra of `SU(3)` in the continuous linear maps of `ℂ³`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.exists_exp`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame NormedSpace

/-- **The exponentials of the Lie algebra lie in the group.** -/
theorem exists_exp {a : End3} (ha : a ∈ lieSU3) : ∃ g, rep3 g = exp ℝ a := by
  have h1 (x y : C3) : her (exp ℝ a x) (exp ℝ a y) = her x y := by
    let ev (x : C3) : End3 →L[ℝ] C3 := (ContinuousLinearMap.apply ℂ C3 x).restrictScalars ℝ
    have hF (A : End3) : HasFDerivAt (fun A : End3 => herL (A x) (A y))
        (herL.precompR End3 (ev x A) (ev y) + herL.precompL End3 (ev x) (ev y A)) A :=
      herL.hasFDerivAt_of_bilinear (ev x).hasFDerivAt (ev y).hasFDerivAt
    exact MathlibExt.exp_invariant hF fun A => by
      have := ha.skew (A x) (A y)
      rw [add_comm] at this
      exact this
  have h2 (x y z : C3) : vol (exp ℝ a x) (exp ℝ a y) (exp ℝ a z) = vol x y z := by
    have k := MathlibExt.exp_trilinear evalL (fun x => by rw [evalL_apply]; rfl)
      (fun a b x => by rw [evalL_apply, evalL_apply, evalL_apply]; rfl) crossL dotL (a := a)
      (fun x y z => by
        rw [dotL_crossL, dotL_crossL, dotL_crossL, evalL_apply, evalL_apply, evalL_apply]
        exact ha.trace x y z) x y z
    rwa [dotL_crossL, dotL_crossL, evalL_apply, evalL_apply, evalL_apply] at k
  obtain ⟨g, hg⟩ := exists_lin (B := ((exp ℝ a : End3) : C3 →ₗ[ℂ] C3)) h1 h2
  exact ⟨g, ContinuousLinearMap.ext fun x => DFunLike.congr_fun hg x⟩

end QOU.Eightfold.ButruilleNK.Flag
