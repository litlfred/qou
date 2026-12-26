/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Integrand.FaddeevPhiPole

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevPhi_zero`

The integrand of the state integral, with the reciprocals continued.

Archimedean step: T3 `faddeevPhi_zero`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

theorem faddeevPhi_zero {τ : ℂ} (h : τ ∈ slitPlane) (m n : ℕ) : faddeevPhi (1 + τ + (m + n * τ)) τ = 0 := by
  have nc : ∀ k : ℕ, ¬ LatCone τ (-(1 + (m + k * τ))) := fun k => by
    refine not_cone_of_re h ?_
    rw [show (1 + (m + k * τ) : ℂ) = ((m + 1 : ℕ) : ℂ) + (k : ℕ) * τ by push_cast; ring, cone_div h, add_re, ← ofReal_natCast,
      ← ofReal_natCast, re_ofReal_mul, re_ofReal_mul]
    have := sqrtBranch_re_pos h
    have := inv_sb_re_pos h
    push_cast; positivity
  induction n with
  | zero =>
    have := faddeevPhi_add_tau h (nc 0)
    rw [show (1 + (m + (0:ℕ) * τ) : ℂ) = ((m + 1 : ℤ) : ℂ) by push_cast; ring, e_int, sub_self, zero_mul] at this
    rw [← this]; congr 1; push_cast; ring
  | succ n ih =>
    have := faddeevPhi_add_tau h (nc (n + 1))
    rw [show (1 + (m + (n + 1 : ℕ) * τ) : ℂ) = 1 + τ + (m + n * τ) by push_cast; ring, ih, mul_zero] at this
    rw [← this]; congr 1; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
