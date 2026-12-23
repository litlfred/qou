import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InvQPochStep

/-!
# `GaroufalidisWheelerConnection`, step 8 of 111: `cCoef_rec`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 cCoef_rec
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
open PowerSeries

variable {q : ℂ}

/-- The three-term recursion of `cCoef`, read off from the square of Euler's series. -/
theorem cCoef_rec (hq : ‖q‖ < 1) (k : ℕ) :
    cCoef q (k + 2) - 2 * cCoef q (k + 1) + cCoef q k = q ^ (k + 2) * cCoef q (k + 2) ∧
      cCoef q 1 - 2 * cCoef q 0 = q * cCoef q 1 := by
  have cCoef_eq : ∀ (q : ℂ) (k : ℕ), cCoef q k =
      ∑ x ∈ antidiagonal k, (qPoch q x.1)⁻¹ * (qPoch q x.2)⁻¹ := by
    intro q k
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (qPoch q a)⁻¹ * (qPoch q b)⁻¹)]
    refine sum_congr rfl fun i _ => ?_
    rw [← prod_one_sub_mul_pow, ← prod_one_sub_mul_pow, one_div, mul_inv]; rfl
  set R : PowerSeries ℂ := PowerSeries.mk fun k => (qPoch q k)⁻¹ with hR
  have h1 : (1 - X) * R = rescale q R := by
    ext n
    rw [sub_mul, one_mul, map_sub, coeff_rescale]
    rcases n with _ | n
    · simp
    · rw [coeff_succ_X_mul]
      simp only [hR, coeff_mk]
      linear_combination inv_qPoch_step hq n
  have h2 : (1 - X) ^ 2 * (R * R) = rescale q (R * R) := by
    rw [map_mul, ← h1]; ring
  have hc : ∀ n, coeff n (R * R) = cCoef q n := fun n => by
    rw [cCoef_eq, coeff_mul]; simp [hR]
  have h3 : (1 - X : PowerSeries ℂ) ^ 2 * (R * R) = R * R - 2 * (X * (R * R)) + X * (X * (R * R)) := by
    ring
  rw [h3] at h2
  have two : ∀ (n : ℕ) (f : PowerSeries ℂ), coeff n (2 * f) = 2 * coeff n f := fun n f => by
    rw [two_mul, two_mul, map_add]
  constructor
  · have := congrArg (coeff (k + 2)) h2
    simpa only [map_add, map_sub, two, coeff_succ_X_mul, coeff_rescale, hc] using this
  · have := congrArg (coeff 1) h2
    have e0 : ∀ f : PowerSeries ℂ, coeff 1 (X * f) = coeff 0 f := fun f => coeff_succ_X_mul 0 f
    have e1 : ∀ f : PowerSeries ℂ, coeff 0 (X * f) = 0 := fun f => coeff_zero_X_mul f
    simpa only [map_add, map_sub, two, e0, e1, coeff_rescale, hc, add_zero, pow_one] using this

end QOU.QCalculus.GaroufalidisWheelerConnection
