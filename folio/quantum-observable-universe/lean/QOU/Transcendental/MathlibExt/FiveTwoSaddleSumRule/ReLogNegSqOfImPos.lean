import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.BranchShiftEqLogNeg
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 5 of 11: `re_log_neg_sq_of_im_pos`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_log_neg_sq_of_im_pos
-/


namespace FiveTwo

open Complex


/-! ### The `Log²` half of the sum rule, in closed form

With `b` identified as `Log(−yⱼ)` the sum rule reads
`Σⱼ Re(3·Li₂(yⱼ) + Log(−yⱼ)²) = −3π²/2`, which splits into a dilogarithm part
and a pure `Log²` part. **The `Log²` part is elementary** — it is what this
block evaluates — so the whole content of the sum rule sits in the
dilogarithm part.

For a positive real root `y₃` and a conjugate pair `y₁`, `y₂ = conj y₁` with
`‖y₁‖² · y₃ = 1` (Vieta `e₃ = 1`, see `real_root_mul_normSq`):

    Σⱼ Re Log(−yⱼ)² = (3/2)·log²y₃ − 2(θ − π)² − π²,     θ = arg y₁.

Subtracting from `−3π²/2` gives the Route 5 closed form for the integral,

    −∫₀¹ log(1 − 2z + 3z² − z³)/z dz = −½·log²y₃ + (2/3)(θ − π)² − π²/6

exactly as recorded in bean `qou-0yqu`. So Route 5's restatement is a
*consequence* of the sum rule and this algebra — the two are equivalent given
`Σⱼ Re Li₂(yⱼ) = −∫₀¹ log P(z)/z dz`, which is the one link still open.
-/

/-- `Re(Log(−z)²)` above the real axis. -/
theorem re_log_neg_sq_of_im_pos {z : ℂ} (hz : 0 < z.im) :
    (Complex.log (-z) ^ 2).re
      = Real.log ‖z‖ ^ 2 - (Complex.arg z - Real.pi) ^ 2 := by
  have hre : (Complex.log (-z)).re = Real.log ‖z‖ := by
    rw [Complex.log_re, norm_neg]
  have him : (Complex.log (-z)).im = Complex.arg z - Real.pi := by
    rw [Complex.log_im, Complex.arg_neg_eq_arg_sub_pi_of_im_pos hz]
  rw [pow_two, Complex.mul_re, hre, him]
  ring


end FiveTwo
