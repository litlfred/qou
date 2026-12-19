import QOU.StandardModel.TwoLoopRunningInvariant
import QOU.Transcendental.StandardModel.TwoLoopRunningInvariant.HasDerivAtF
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `TwoLoopRunningInvariant`, archimedean step 2 of 2: `lambda_invariant`

Split from `QOU.StandardModel.TwoLoopRunningInvariant` so that each module here carries one
archimedean step (`qou-lean-rules` §7e). It uses the algebraic step `F_straightens`
(instantiated at `ℝ`) and `hasDerivAt_F`. The overview is in
`QOU/StandardModel/TwoLoopRunningInvariant.lean`.

Archimedean step: T3 lambda_invariant
-/

namespace QOU.StandardModel.TwoLoopRunningInvariant

/-- **Two-loop `Λ` invariant.** Along any solution of `du/dt = b₀ + b₁/u` that stays in the
region `u ≠ 0`, `b₀u + b₁ > 0`, the quantity `F(u(t)) − t` does not depend on `t`. -/
theorem lambda_invariant (b0 b1 : ℝ) (hb0 : b0 ≠ 0) (u : ℝ → ℝ)
    (hu : ∀ t, u t ≠ 0) (hw : ∀ t, 0 < b0 * u t + b1)
    (hflow : ∀ t, HasDerivAt u (b0 + b1 / u t) t) (t : ℝ) :
    F b0 b1 (u t) - t = F b0 b1 (u 0) - 0 := by
  have hstr : ∀ s, u s / (b0 * u s + b1) * (b0 + b1 / u s) = 1 := fun s => by
    have := F_straightens b0 b1 (u s) (isUnit_iff_ne_zero.mpr (hu s))
      (isUnit_iff_ne_zero.mpr (hw s).ne')
    simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using this
  have hd : ∀ s, HasDerivAt (fun s => F b0 b1 (u s) - s) 0 s := by
    intro s
    have hc := (hasDerivAt_F b0 b1 (u s) hb0 (hw s)).comp s (hflow s)
    have := hc.sub (hasDerivAt_id s)
    convert this using 1
    all_goals try (funext t; rfl)
    rw [hstr s]
    simp
  have hdiff : Differentiable ℝ (fun s => F b0 b1 (u s) - s) :=
    fun s => (hd s).differentiableAt
  have hconst := is_const_of_deriv_eq_zero hdiff (fun s => (hd s).deriv) t 0
  simpa using hconst

end QOU.StandardModel.TwoLoopRunningInvariant
