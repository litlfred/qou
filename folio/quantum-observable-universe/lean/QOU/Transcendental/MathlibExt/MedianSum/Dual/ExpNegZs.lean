import QOU.Transcendental.MathlibExt.MedianSum.Through
import QOU.Transcendental.MathlibExt.GammaVerticalDecay.EulerIntegralRay
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# Ray integrals of a function with a second expansion at `0`: `exp_neg_zs`

A step of `Dual`.

Archimedean step: T2 exp_neg_zs
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The second expansion `G(t) t^{p+2} = Σ b_m e^{-iλm/t}`, at `t = e^ζ`. -/
structure DualExp (G : ℂ → ℂ) (p lam : ℝ) (b : ℕ → ℂ) : Prop where
  lam_pos : 0 < lam
  zero : b 0 = 0
  hasSum : ∀ ζ : ℂ, 0 < ζ.im → ζ.im < Real.pi →
    HasSum (fun m : ℕ => b m * exp (-(I * lam * m * exp (-ζ)))) (G (exp ζ) * exp ((p + 2) * ζ))

/-- The coordinate `ζ = log t` on the ray, for `t = e^{iβ} / s`. -/
noncomputable def zs (β s : ℝ) : ℂ := (-Real.log s : ℝ) + β * I

theorem exp_neg_zs {β s : ℝ} (hs : 0 < s) : exp (-zs β s) = exp (-(β * I)) * s := by
  rw [zs, neg_add, exp_add, mul_comm, ofReal_neg, neg_neg, ← ofReal_exp, Real.exp_log hs]

end MathlibExt.MedianSum
