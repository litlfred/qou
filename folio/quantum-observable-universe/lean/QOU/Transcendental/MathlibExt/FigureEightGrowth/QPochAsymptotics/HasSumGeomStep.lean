import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.NormHalfLt

/-!
# Uniform asymptotics of the infinite product: `hasSum_geom_step`

A step of `QPochAsymptotics`.

Archimedean step: T3 hasSum_geom_step
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

theorem hasSum_geom_step {h : ℂ} (hh : 0 < h.re) (x : ℂ) (m : ℕ) :
    HasSum (fun n : ℕ => (x * exp (-(h / 2)) * exp (-h) ^ n) ^ m / (m : ℂ))
      (x ^ m / m * (2 * sinh (m * h / 2))⁻¹) := by
  set y := x * exp (-(h / 2)) with hy
  set p := exp (-h) with hp
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simpa using hasSum_zero
  · have hpm : ‖p ^ m‖ < 1 := by
      rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) (norm_exp_neg_lt hh) hm.ne'
    have g := (hasSum_geometric_of_norm_lt_one hpm).mul_left (y ^ m / m)
    convert g using 1
    · funext n; rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm n m]; ring
    · have e : (1 - p ^ m) = exp (-(m * h / 2)) * (2 * sinh (m * h / 2)) := by
        rw [Complex.sinh, mul_div_cancel₀ _ (two_ne_zero), mul_sub, ← Complex.exp_add,
          ← Complex.exp_add, hp, ← Complex.exp_nat_mul]
        ring_nf; simp; ring
      have e2 : y ^ m = x ^ m * exp (-(m * h / 2)) := by
        rw [hy, mul_pow, ← Complex.exp_nat_mul]; ring_nf
      rw [e, e2, mul_inv]
      have := Complex.exp_ne_zero (-(m * h / 2))
      field_simp

end MathlibExt.FigureEightGrowth
