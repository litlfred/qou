import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics
import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic
import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.CLiTwoOne
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# A bound for three infinite products by Poisson summation: `qPochInf_triple`

A step of `ThetaBound`.

Archimedean step: T3 qPochInf_triple
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm tri)
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem qPochInf_triple {h α : ℂ} (hh : 0 < h.re) :
    qPochInf (exp α * exp (-(h / 2))) (exp (-h)) * qPochInf (exp (-α) * exp (-(h / 2))) (exp (-h)) *
      qPochInf (exp (-h)) (exp (-h)) =
    1 / (h / (2 * Real.pi)) ^ (1 / 2 : ℂ) *
      ∑' n : ℤ, exp ((α + Real.pi * I * (1 - 2 * n)) ^ 2 / (2 * h)) := by
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h0 : h ≠ 0 := by rintro rfl; simp at hh
  have hJ := MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct
    (exp (α + h / 2)) (exp (-h)) (exp_ne_zero _) (exp_ne_zero _) (norm_exp_neg_lt hh)
  rw [← Complex.exp_add, ← Complex.exp_neg] at hJ
  rw [← Complex.exp_add, ← Complex.exp_add]
  have e1 : α + -(h / 2) = -h + (α + h / 2) := by ring
  have e2 : -α + -(h / 2) = -(α + h / 2) := by ring
  rw [e1, e2, ← hJ]
  have ha : 0 < (h / (2 * Real.pi)).re := by
    have : h / (2 * Real.pi) = h / ((2 * Real.pi : ℝ) : ℂ) := by push_cast; rfl
    rw [this, Complex.div_ofReal_re]; have := Real.pi_pos; positivity
  have hG := Complex.tsum_exp_neg_quadratic ha ((α + Real.pi * I) / (2 * Real.pi))
  have hL : jacobiTheta (exp (α + h / 2)) (exp (-h)) =
      ∑' n : ℤ, exp (-Real.pi * (h / (2 * Real.pi)) * n ^ 2 +
        2 * Real.pi * ((α + Real.pi * I) / (2 * Real.pi)) * n) := by
    unfold jacobiTheta
    refine tsum_congr fun n => ?_
    unfold jacobiThetaTerm
    have ht : (2 : ℂ) * (tri n : ℂ) = n * (n + 1) := by
      have : 2 * tri n = n * (n + 1) := by
        unfold tri; exact Int.mul_ediv_cancel' (Int.even_mul_succ_self n).two_dvd
      exact_mod_cast this
    rw [← Complex.exp_pi_mul_I, ← Complex.exp_int_mul, ← Complex.exp_int_mul,
      ← Complex.exp_int_mul, ← Complex.exp_add, ← Complex.exp_add]
    congr 1
    field_simp
    linear_combination (-h) * ht
  rw [hL, hG]
  congr 1
  refine tsum_congr fun n => ?_
  congr 1
  field_simp
  ring_nf
  simp only [I_sq]
  linear_combination (-2 * Real.pi * α * I - Real.pi ^ 2 * (I ^ 2 - 1)) * I_sq

end MathlibExt.FigureEightGrowth
