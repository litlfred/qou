/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.LegOne

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `leg_rec`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- **The recurrence of the Legendre polynomials.** -/
theorem leg_rec (θ : ℝ) (m : ℕ) :
    ((m : ℝ) + 2) * legSum θ (m + 2) + (m + 1) * legSum θ m = (2 * m + 3) * Real.cos θ * legSum θ (m + 1) := by
  have r := conv_rec (R := ℂ) (g := fun k => ((gc k : ℝ) : ℂ)) (u := Complex.exp (θ * Complex.I))
    (v := Complex.exp (-(θ * Complex.I))) (fun k => by
      have := congrArg (fun x : ℝ => (x : ℂ)) (gc_rec k); push_cast at this; exact this)
    (by rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]) m
  have e : Complex.exp (θ * Complex.I) + Complex.exp (-(θ * Complex.I)) = ((2 * Real.cos θ : ℝ) : ℂ) := by
    push_cast; rw [Complex.two_cos, neg_mul]
  rw [e] at r
  have q := congrArg Complex.re r
  have c1 : (2 * ((m : ℂ) + 2)) = ((2 * (m + 2) : ℝ) : ℂ) := by push_cast; ring
  have c2 : (2 * ((m : ℂ) + 1)) = ((2 * (m + 1) : ℝ) : ℂ) := by push_cast; ring
  have c3 : (2 * (m : ℂ) + 3) * ((2 * Real.cos θ : ℝ) : ℂ) = (((2 * m + 3) * (2 * Real.cos θ) : ℝ) : ℂ) := by push_cast; ring
  rw [c1, c2, c3, Complex.add_re, Complex.re_ofReal_mul, Complex.re_ofReal_mul, Complex.re_ofReal_mul, conv_re, conv_re,
    conv_re] at q
  linarith

end

end MathlibExt.LegendreSum
