import QOU.Transcendental.MathlibExt.MedianSum.Strip
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `norm_cpow_bound`

A step of `Ray`.

Archimedean step: T2 norm_cpow_bound
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- `G` is holomorphic on the upper half-plane and decays exponentially at `0` and at `∞` in every
cone. -/
structure RayDecay (G : ℂ → ℂ) : Prop where
  holo : ∀ t : ℂ, 0 < t.im → DifferentiableAt ℂ G t
  decay : ∀ δ : ℝ, 0 < δ → ∃ C ε : ℝ, 0 < ε ∧ ∀ t : ℂ, t ≠ 0 → δ * ‖t‖ ≤ t.im →
    ‖G t‖ ≤ C * Real.exp (-ε * (‖t‖ + ‖t‖⁻¹))

/-- The integrand `G(t) t^a (1 - w/t)^p` at `t = e^ζ`. -/
noncomputable def intg (G : ℂ → ℂ) (a p : ℝ) (w ζ : ℂ) : ℂ :=
  G (exp ζ) * exp (a * ζ) * (1 - w * exp (-ζ)) ^ (p : ℂ)

/-- The integral `∫ G(t) t^{a-1} (1 - w/t)^p dt` along the ray `arg t = β`. -/
noncomputable def ray (G : ℂ → ℂ) (a p : ℝ) (β : ℝ) (w : ℂ) : ℂ :=
  ∫ x : ℝ, intg G a p w (x + β * I)

theorem norm_cpow_bound {y : ℂ} {c Y : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (hY : 1 ≤ Y) (h1 : c ≤ ‖y‖)
    (h2 : ‖y‖ ≤ Y) (p : ℝ) : ‖y ^ (p : ℂ)‖ ≤ (c⁻¹ * Y) ^ |p| := by
  have hy : 0 < ‖y‖ := hc.trans_le h1
  have hc2 : 1 ≤ c⁻¹ := (one_le_inv₀ hc).2 hc1
  rw [norm_cpow_of_ne_zero (norm_pos_iff.1 hy)]
  simp only [ofReal_re, ofReal_im, mul_zero, Real.exp_zero, div_one]
  rcases le_total 0 p with h | h
  · rw [abs_of_nonneg h]
    gcongr
    nlinarith
  · rw [abs_of_nonpos h, ← neg_neg p, Real.rpow_neg hy.le, ← Real.inv_rpow hy.le, neg_neg]
    refine Real.rpow_le_rpow (by positivity) ?_ (by linarith)
    calc ‖y‖⁻¹ ≤ c⁻¹ := by gcongr
      _ ≤ c⁻¹ * Y := by nlinarith

end MathlibExt.MedianSum
