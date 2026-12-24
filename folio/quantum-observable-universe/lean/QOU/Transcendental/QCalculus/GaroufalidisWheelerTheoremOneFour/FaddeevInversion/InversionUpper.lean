/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevInversion.Triple
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inversion_upper`

The inversion formula of the quantum dilogarithm and the theta triple product.

Archimedean step: T3 `inversion_upper`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

/-- Inversion in the upper half plane, off the lattice, up to a factor depending on `τ` only. -/
theorem inversion_upper {τ : ℂ} (h : 0 < τ.im) : ∃ K : ℂ, ∀ y : ℂ, (∀ m n : ℤ, y ≠ m + n * τ) →
    faddeevPhi y τ * faddeevPhi (1 + τ - y) τ = K * e ((y - (1 + τ) / 2) ^ 2 / (2 * τ)) := by
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  have h' := dual_im h
  have q1 : qPochInf (e τ) (e τ) ≠ 0 := qPoch_ne_zero h fun n m hm => by
    have := congrArg im hm; simp at this; nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) h.le]
  have q2 : qPochInf (e (-1 / τ)) (e (-1 / τ)) ≠ 0 := qPoch_ne_zero h' fun n m hm => by
    have := congrArg im hm; rw [add_im, ← ofReal_natCast, im_ofReal_mul] at this; simp only [intCast_im] at this
    nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) h'.le]
  refine ⟨-(-I * τ) ^ (1 / 2 : ℂ) * qPochInf (e τ) (e τ) / qPochInf (e (-1 / τ)) (e (-1 / τ)) *
    e (((τ - 1) / 2) ^ 2 / (2 * τ) - ((1 + τ) / 2) ^ 2 / (2 * τ)), fun y hy => ?_⟩
  have d1 : qPochInf (e y) (e τ) ≠ 0 := qPoch_ne_zero h fun n m hm => hy m (-n) (by push_cast; linear_combination hm)
  have d2 : qPochInf (e (1 + τ - y)) (e τ) ≠ 0 := qPoch_ne_zero h fun n m hm => hy (1 - m) (n + 1) (by push_cast; linear_combination -hm)
  have d3 : qPochInf (e (-y)) (e τ) ≠ 0 := qPoch_ne_zero h fun n m hm => hy (-m) n (by push_cast; linear_combination -hm)
  have d4 : qPochInf (e τ * e y) (e τ) ≠ 0 := by
    rw [← e_add]; exact qPoch_ne_zero h fun n m hm => hy m (-(n + 1)) (by push_cast; linear_combination hm)
  have e2 : e (1 + τ - y) = e τ * e (-y) := by
    rw [← e_add, show 1 + τ - y = (τ + -y) + 1 by ring, e_add _ 1, e_one, mul_one]
  have e3 : e (-1 / τ) * e ((1 + τ - y) / τ) = e (-(y / τ)) := by
    rw [← e_add, show -1 / τ + (1 + τ - y) / τ = -(y / τ) + 1 by field_simp; ring, e_add _ 1, e_one, mul_one]
  rw [faddeevPhi_eq_div h d1, faddeevPhi_eq_div h d2, e3]
  have t1 := triple (x := y / τ) h'
  have t2 := triple (x := -y) h
  rw [th_S y hτ0] at t1
  have t3 : th (-y) τ = -e y * th y τ := by
    unfold th; rw [e_neg, MathlibExt.QPochhammerTheta.jacobiTheta_inv (e_ne_zero _)]
  rw [t3, neg_neg] at t2
  rw [e2] at d2
  have hE : e ((y + (τ - 1) / 2) ^ 2 / (2 * τ)) = e (((τ - 1) / 2) ^ 2 / (2 * τ) - ((1 + τ) / 2) ^ 2 / (2 * τ)) *
      e ((y - (1 + τ) / 2) ^ 2 / (2 * τ)) * e y := by
    rw [← e_add, ← e_add]; congr 1; field_simp; ring
  rw [hE] at t1
  have hy0 := e_ne_zero y
  rw [e2]
  rw [div_mul_div_comm, div_eq_iff (mul_ne_zero d1 d2)]
  generalize e (((τ - 1) / 2) ^ 2 / (2 * τ) - ((1 + τ) / 2) ^ 2 / (2 * τ)) = PointSpace at *
  generalize e ((y - (1 + τ) / 2) ^ 2 / (2 * τ)) = E2 at *
  generalize (-I * τ) ^ (1 / 2 : ℂ) = s at *
  generalize qPochInf (e (-1 / τ) * e (y / τ)) (e (-1 / τ)) = A at *
  generalize qPochInf (e (-(y / τ))) (e (-1 / τ)) = B at *
  generalize qPochInf (e (-1 / τ)) (e (-1 / τ)) = C at *
  generalize qPochInf (e τ) (e τ) = D at *
  generalize qPochInf (e y) (e τ) = P at *
  generalize qPochInf (e τ * e (-y)) (e τ) = R at *
  generalize e y = Y at *
  generalize th y τ = T at *
  rw [show A * B = A * B * C / C by field_simp, ← t1]
  field_simp
  linear_combination (-s * PointSpace * E2) * t2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
