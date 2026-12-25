/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelDiag
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExpAbsSubSqLe
import QOU.Transcendental.MathlibExt.LineResidue.NormInvOneSubExpLe
import QOU.Transcendental.MathlibExt.LineResidue.NormSinhLe
import QOU.Transcendental.MathlibExt.LineResidue.OneLeNormSinh

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `gaussKernel_decay`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- gaussKernel_decay of `Φ · gaussKernel` in a strip along the diagonal, also after division by `1 - e^{-2kw}` -/
theorem gaussKernel_decay (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {P k : ℕ} (hP : P ≠ 0) (hk : 0 < k) (c : ℝ) (hc : 0 ≤ c) :
    ∃ C, ∀ z : ℂ, |z.im| ≤ c → c + 1 ≤ |z.re| →
      ‖Phi p ((1 + I) * z) * gaussKernel P k ((1 + I) * z)‖ ≤ C / z.re ^ 2 ∧
      ‖Phi p ((1 + I) * z) * gaussKernel P k ((1 + I) * z) * (1 - exp (-2 * k * ((1 + I) * z)))⁻¹‖ ≤ C / z.re ^ 2 := by
  set B : ℝ := k / (π * P) with hBd
  have hP0 : (0 : ℝ) < P := by exact_mod_cast Nat.pos_of_ne_zero hP
  have hk0 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hB : 0 < B := by have := Real.pi_pos; positivity
  set M := Real.exp (n * c + B * c ^ 2) * (2 * Real.exp ((n + 1 : ℝ) ^ 2 / (4 * B))) with hM
  refine ⟨2 * M, fun z h1 h2 => ?_⟩
  have hx : z.re ≠ 0 := fun h => by rw [h, abs_zero] at h2; linarith
  have hre : ((1 + I) * z).re = z.re - z.im := by simp
  have hw1 : 1 ≤ |((1 + I) * z).re| := by rw [hre]; linarith [abs_sub_abs_le_abs_sub z.re z.im]
  have hw2 : |((1 + I) * z).re| ≤ |z.re| + c := by rw [hre]; have := norm_sub_le z.re z.im; simp only [Real.norm_eq_abs] at this; linarith
  have b1 : ‖Phi p ((1 + I) * z)‖ ≤ Real.exp (n * (|z.re| + c)) := by
    rw [Phi, norm_mul, norm_mul, norm_inv, norm_pow, norm_prod]
    have h3 : ∏ j, ‖sinh ((1 + I) * z / p j)‖ ≤ Real.exp (n * (|z.re| + c)) := by
      refine (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (g := fun _ => Real.exp (|z.re| + c)) fun j _ => (norm_sinh_le _).trans
        (Real.exp_le_exp.2 ?_)).trans (by rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← Real.exp_nat_mul])
      have hpj : (1 : ℝ) ≤ p j := by exact_mod_cast Nat.pos_of_ne_zero (hp j)
      rw [div_natCast_re, abs_div, abs_of_nonneg (by linarith : (0:ℝ) ≤ p j)]
      exact (div_le_self (abs_nonneg _) hpj).trans hw2
    have h4 : (‖sinh ((1 + I) * z)‖ ^ (n - 2))⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (one_le_pow₀ (one_le_norm_sinh hw1))
    have h5 : ‖(1 / 4 : ℂ)‖ ≤ 1 := by norm_num
    calc _ ≤ 1 * Real.exp (n * (|z.re| + c)) * 1 := by gcongr
      _ = _ := by ring
  have b2 : ‖gaussKernel P k ((1 + I) * z)‖ ≤ Real.exp (B * c ^ 2 - B * z.re ^ 2) := by
    have e : -(k * z ^ 2 / (π * P)) = ((-B : ℝ) : ℂ) * z ^ 2 := by rw [hBd]; push_cast; ring
    rw [gaussKernel_diag hP, norm_exp, e, re_ofReal_mul, Real.exp_le_exp, sq, mul_re]
    have : z.im ^ 2 ≤ c ^ 2 := by rw [← sq_abs z.im]; gcongr
    nlinarith
  have b3 : ‖Phi p ((1 + I) * z) * gaussKernel P k ((1 + I) * z)‖ ≤ M / z.re ^ 2 := by
    rw [norm_mul]
    calc _ ≤ Real.exp (n * (|z.re| + c)) * Real.exp (B * c ^ 2 - B * z.re ^ 2) := by gcongr
      _ = Real.exp (n * c + B * c ^ 2) * Real.exp (n * |z.re| - B * z.re ^ 2) := by rw [← Real.exp_add, ← Real.exp_add]; ring_nf
      _ ≤ Real.exp (n * c + B * c ^ 2) * (2 * Real.exp ((n + 1 : ℝ) ^ 2 / (4 * B)) / z.re ^ 2) := by
          gcongr; exact exp_abs_sub_sq_le hB hx
      _ = _ := by rw [hM]; ring
  have hM0 : 0 ≤ M / z.re ^ 2 := by positivity
  refine ⟨b3.trans (by have : 2 * M / z.re ^ 2 = 2 * (M / z.re ^ 2) := mul_div_assoc _ _ _
                       linarith), ?_⟩
  have b4 : ‖(1 - exp (-2 * k * ((1 + I) * z)))⁻¹‖ ≤ 2 := by
    refine norm_inv_one_sub_exp_le ?_
    have : (-2 * k * ((1 + I) * z)).re = -2 * k * ((1 + I) * z).re := by
      rw [show (-2 * k : ℂ) = ((-2 * k : ℝ) : ℂ) by push_cast; ring, re_ofReal_mul]
    rw [this, abs_mul, abs_mul, abs_neg, abs_two, Nat.abs_cast]
    nlinarith
  rw [norm_mul]
  calc _ ≤ M / z.re ^ 2 * 2 := by gcongr
    _ = _ := by ring

end QOU.Mass.AndersenMistegard
