import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `TwoLoopRunningInvariant`, archimedean step 1 of 2: `hasDerivAt_F`

Split from `QOU.StandardModel.TwoLoopRunningInvariant` so that the algebraic step stays over a
commutative ring and each module here carries one archimedean step (`qou-lean-rules` §7e).
It also holds the definition of the two-loop coordinate `F`. The overview is in
`QOU/StandardModel/TwoLoopRunningInvariant.lean`.

Archimedean step: T3 hasDerivAt_F
-/

namespace QOU.StandardModel.TwoLoopRunningInvariant

/-- The two-loop conjugating coordinate. -/
noncomputable def F (b0 b1 u : ℝ) : ℝ := u / b0 - b1 / b0 ^ 2 * Real.log (b0 * u + b1)

/-- `F' = u/(b₀u + b₁)`, the reciprocal of `b₀ + b₁/u`. -/
theorem hasDerivAt_F (b0 b1 u : ℝ) (hb0 : b0 ≠ 0) (hw : 0 < b0 * u + b1) :
    HasDerivAt (F b0 b1) (u / (b0 * u + b1)) u := by
  have hw' : b0 * u + b1 ≠ 0 := hw.ne'
  have hw'' : u * b0 + b1 ≠ 0 := by rw [mul_comm]; exact hw'
  have h1 : HasDerivAt (fun x : ℝ => x / b0) (1 / b0) u := by
    simpa using (hasDerivAt_id u).div_const b0
  have hlin : HasDerivAt (fun x : ℝ => b0 * x + b1) b0 u := by
    simpa using ((hasDerivAt_id u).const_mul b0).add_const b1
  have h2 : HasDerivAt (fun x : ℝ => Real.log (b0 * x + b1)) (b0 / (b0 * u + b1)) u := by
    simpa using hlin.log hw'
  have h3 := h1.sub (h2.const_mul (b1 / b0 ^ 2))
  convert h3 using 1
  all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply, F]) <;> ring)
  field_simp
  ring

end QOU.StandardModel.TwoLoopRunningInvariant
