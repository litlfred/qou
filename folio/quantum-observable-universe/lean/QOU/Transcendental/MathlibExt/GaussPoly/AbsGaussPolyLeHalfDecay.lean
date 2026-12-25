/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsGaussPolyLe

/-!
# Polynomial times Gaussian keeps half the decay

For `a > 0`: `|q(x)| e^{−a x²} ≤ (∑_i |q_i| · gaussPowBound (a/2) i) · e^{−a x²/2}`.
Split `e^{−a x²} = e^{−(a/2)x²} · e^{−(a/2)x²}` and spend one factor on the polynomial.  This bounds
the Euler–Maclaurin endpoint terms at the window edges by an explicit constant times a Gaussian
tail.  Stage 3 of the 4₁ `1/N` fixed-order cut.

Archimedean step: T3 abs_gaussPoly_le_half_decay
-/

namespace MathlibExt

open Real Polynomial

theorem abs_gaussPoly_le_half_decay {a : ℝ} (ha : 0 < a) (q : ℝ[X]) (x : ℝ) :
    |gaussPoly a q x|
      ≤ (∑ i ∈ Finset.range (q.natDegree + 1), |q.coeff i| * gaussPowBound (a / 2) i)
        * Real.exp (-a * x ^ 2 / 2) := by
  have hsplit : gaussPoly a q x = gaussPoly (a / 2) q x * Real.exp (-a * x ^ 2 / 2) := by
    unfold gaussPoly
    rw [mul_assoc, ← Real.exp_add]
    congr 2
    ring
  rw [hsplit, abs_mul, abs_of_pos (Real.exp_pos _)]
  exact mul_le_mul_of_nonneg_right (abs_gaussPoly_le (by linarith) q x) (Real.exp_pos _).le

end MathlibExt
