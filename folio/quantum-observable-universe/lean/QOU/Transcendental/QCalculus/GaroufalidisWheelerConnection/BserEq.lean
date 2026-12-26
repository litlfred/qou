import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 33 of 111: `Bser_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 Bser_eq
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

/-- The series `Bser` of the paper, in the fourth root of `q`. -/
theorem Bser_eq (τ ξ : ℂ) : Bser τ ξ = squareSeries (e (τ / 4)) ξ := by
  have qPochFin_eq : ∀ (q : ℂ) (k : ℕ), qPochFin q q k = qPoch q k := prod_one_sub_mul_pow
  have e_npow : ∀ (x : ℂ) (n : ℕ), e x ^ n = e (n * x) := addChar_pow eChar
  have e_neg' : ∀ x : ℂ, e (-x) = (e x)⁻¹ := AddChar.map_neg_eq_inv eChar
  have e_four : ∀ τ : ℂ, e τ = e (τ / 4) ^ 4 := fun τ =>
    ((addChar_pow eChar (τ / 4) 4).trans (congrArg e (by push_cast; ring))).symm
  have Bcoef_eq : ∀ (τ : ℂ) (k : ℕ), Bcoef τ k = squareCoeff (e (τ / 4)) k := by
    intro τ k
    unfold Bcoef squareCoeff convCoeff
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (e (τ / 4) ^ (4 * a * b))⁻¹ *
      ((qPoch (e (τ / 4) ^ 4) a)⁻¹ * (qPoch (e (τ / 4) ^ 4) b)⁻¹)), mul_sum]
    refine sum_congr rfl fun l hl => ?_
    have hl' : l ≤ k := Nat.lt_succ_iff.1 (mem_range.1 hl)
    have h : e (τ * ((k : ℂ) * (k + 1) / 4 + (l : ℂ) ^ 2 - l * k)) =
        e (τ / 4) ^ (k ^ 2 + k) * (e (τ / 4) ^ (4 * l * (k - l)))⁻¹ := by
      rw [e_npow, e_npow, ← e_neg', ← e_add]
      congr 1; push_cast [Nat.cast_sub hl']; ring
    rw [h, qPochFin_eq, qPochFin_eq, ← e_four, div_eq_mul_inv, mul_inv]; ring
  unfold Bser squareSeries; exact tsum_congr fun k => by rw [Bcoef_eq]

end QOU.QCalculus.GaroufalidisWheelerConnection
