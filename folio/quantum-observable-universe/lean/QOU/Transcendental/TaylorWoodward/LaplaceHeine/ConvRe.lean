/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.ConvEq

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `conv_re`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

theorem conv_re (θ : ℝ) (m : ℕ) :
    (conv (fun k => ((gc k : ℝ) : ℂ)) (Complex.exp (θ * Complex.I)) (Complex.exp (-(θ * Complex.I))) m).re = legSum θ m := by
  rw [conv_eq, Complex.re_sum]
  exact sum_congr rfl fun p _ => by rw [Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]

end

end MathlibExt.LegendreSum
