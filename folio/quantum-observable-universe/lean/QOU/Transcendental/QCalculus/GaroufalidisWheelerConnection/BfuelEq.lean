import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareSeriesMul
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BserEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormELt

/-!
# `GaroufalidisWheelerConnection`, step 35 of 111: `Bfuel_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 Bfuel_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- After `n` applications of the functional equation the continuation of the Borel transform is `kernelSeries` over the infinite product. -/
theorem Bfuel_eq {τ : ℂ} (hτ : 0 < τ.im) (n : ℕ) : ∀ ξ : ℂ, ‖ξ‖ * ‖e (τ / 4)‖ ^ (2 * n) < 1 →
    pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * ξ ^ 2) ≠ 0 →
    Bfuel τ n ξ = kernelSeries (e (τ / 4)) ξ / pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * ξ ^ 2) := by
  have e_four : ∀ τ : ℂ, e τ = e (τ / 4) ^ 4 := fun τ =>
    ((addChar_pow eChar (τ / 4) 4).trans (congrArg e (by push_cast; ring))).symm
  have e_two : ∀ τ : ℂ, e (τ / 2) = e (τ / 4) ^ 2 := fun τ =>
    ((addChar_pow eChar (τ / 4) 2).trans (congrArg e (by push_cast; ring))).symm
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  have base : ∀ ξ : ℂ, ‖ξ‖ < 1 → pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * ξ ^ 2) ≠ 0 →
      Bser τ ξ = kernelSeries (e (τ / 4)) ξ / pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * ξ ^ 2) := by
    intro ξ h h0; rw [Bser_eq, eq_div_iff h0, squareSeries_mul hr0 hr h]
  have e2 := e_two τ; have e4 := e_four τ
  induction n with
  | zero => intro ξ h h0; exact base ξ (by simpa using h) h0
  | succ n ih =>
    intro ξ h h0
    unfold Bfuel
    split_ifs with h1
    · exact base ξ h1 h0
    rw [e2, e4]
    set s := e (τ / 4)
    have hq := norm_pow_four_lt hr
    have p1 := pochInf_shift hq (s ^ 2 * ξ ^ 2)
    have p2 := pochInf_shift hq (s ^ 6 * ξ ^ 2)
    rw [show s ^ 2 * ξ ^ 2 * s ^ 4 = s ^ 6 * ξ ^ 2 by ring] at p1
    have n1 : 1 - s ^ 2 * ξ ^ 2 ≠ 0 := fun h => h0 (by rw [p1, h, zero_mul])
    have n2 : pochInf (s ^ 4) (s ^ 6 * ξ ^ 2) ≠ 0 := fun h => h0 (by rw [p1, h, mul_zero])
    have n3 : pochInf (s ^ 4) (s ^ 6 * ξ ^ 2 * s ^ 4) ≠ 0 := fun h => n2 (by rw [p2, h, mul_zero])
    have hn : ‖s ^ 2 * ξ‖ * ‖s‖ ^ (2 * n) < 1 := by
      rw [norm_mul, norm_pow]; refine lt_of_eq_of_lt ?_ h; ring
    have hn4 : ‖s ^ 4 * ξ‖ * ‖s‖ ^ (2 * n) < 1 := by
      refine lt_of_le_of_lt ?_ hn
      rw [norm_mul, norm_mul, norm_pow, norm_pow]
      gcongr ?_ * _ * _
      exact pow_le_pow_of_le_one (norm_nonneg _) hr.le (by norm_num)
    rw [ih _ hn (by rwa [show s ^ 2 * (s ^ 2 * ξ) ^ 2 = s ^ 6 * ξ ^ 2 by ring]),
      ih _ hn4 (by rwa [show s ^ 2 * (s ^ 4 * ξ) ^ 2 = s ^ 6 * ξ ^ 2 * s ^ 4 by ring]),
      show s ^ 2 * (s ^ 2 * ξ) ^ 2 = s ^ 6 * ξ ^ 2 by ring,
      show s ^ 2 * (s ^ 4 * ξ) ^ 2 = s ^ 6 * ξ ^ 2 * s ^ 4 by ring,
      kernelSeries_eq hr0 hr ξ, p1]
    rw [p2] at n2 ⊢
    have n4 := left_ne_zero_of_mul n2
    rw [← mul_div_mul_left (kernelSeries s (s ^ 4 * ξ)) _ n4, ← mul_div_assoc, div_sub_div_same, div_div, mul_comm (_ * _) (1 - _)]

end QOU.QCalculus.GaroufalidisWheelerConnection
