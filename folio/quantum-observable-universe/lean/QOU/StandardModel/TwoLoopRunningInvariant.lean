import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue

/-!
# Two-loop running: the Λ invariant

Write `u = α⁻¹` and `t = ln μ`. At two loops the running is `du/dt = b₀ + b₁/u`.
One loop (`b₁ = 0`) is translation in `u`, which is the additive law of
`CouplingGroupLaws.oneLoop_compose`. At two loops the conjugating coordinate is

  `F(u) = u/b₀ − (b₁/b₀²)·log(b₀u + b₁)`,

so the flow is the additive law in `u` corrected by the multiplicative (`G_m`) logarithm.
Below we show:

* `F` has derivative `u/(b₀u + b₁)`, the reciprocal of the beta function;
* along any solution, `F(u(t)) − t` is constant. This is the two-loop `Λ` invariant
  (`ln Λ = t − F(u)` up to convention);
* at `b₁ = 0`, `F` is the one-loop coordinate `u/b₀`.

The base is `ℝ` because `log` and derivatives are archimedean (§7c). No measured value enters.
-/

namespace QOU.StandardModel.TwoLoopRunningInvariant

open Real

/-- The two-loop conjugating coordinate. -/
noncomputable def F (b0 b1 u : ℝ) : ℝ := u / b0 - b1 / b0 ^ 2 * Real.log (b0 * u + b1)

/-- `F` is the one-loop coordinate when the two-loop coefficient vanishes. -/
theorem F_one_loop (b0 u : ℝ) : F b0 0 u = u / b0 := by
  simp [F]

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
  field_simp
  ring

/-- `F'(u)·(b₀ + b₁/u) = 1`: `F` straightens the two-loop flow. -/
theorem F_straightens (b0 b1 u : ℝ) (hu : u ≠ 0) (hw : 0 < b0 * u + b1) :
    u / (b0 * u + b1) * (b0 + b1 / u) = 1 := by
  have hw' : b0 * u + b1 ≠ 0 := hw.ne'
  have hw'' : u * b0 + b1 ≠ 0 := by rw [mul_comm]; exact hw'
  field_simp

/-- **Two-loop `Λ` invariant.** Along any solution of `du/dt = b₀ + b₁/u` that stays in the
region `u ≠ 0`, `b₀u + b₁ > 0`, the quantity `F(u(t)) − t` does not depend on `t`. -/
theorem lambda_invariant (b0 b1 : ℝ) (hb0 : b0 ≠ 0) (u : ℝ → ℝ)
    (hu : ∀ t, u t ≠ 0) (hw : ∀ t, 0 < b0 * u t + b1)
    (hflow : ∀ t, HasDerivAt u (b0 + b1 / u t) t) (t : ℝ) :
    F b0 b1 (u t) - t = F b0 b1 (u 0) - 0 := by
  have hd : ∀ s, HasDerivAt (fun s => F b0 b1 (u s) - s) 0 s := by
    intro s
    have hc := (hasDerivAt_F b0 b1 (u s) hb0 (hw s)).comp s (hflow s)
    have := hc.sub (hasDerivAt_id s)
    convert this using 1
    rw [F_straightens b0 b1 (u s) (hu s) (hw s)]
    simp
  have hdiff : Differentiable ℝ (fun s => F b0 b1 (u s) - s) :=
    fun s => (hd s).differentiableAt
  have hconst := is_const_of_deriv_eq_zero hdiff (fun s => (hd s).deriv) t 0
  simpa using hconst

end QOU.StandardModel.TwoLoopRunningInvariant
