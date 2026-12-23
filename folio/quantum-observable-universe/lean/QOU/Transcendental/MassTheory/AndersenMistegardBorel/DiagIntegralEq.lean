/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import MathlibExt.PolynomialCompCMulX
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.DiagIntegralShift
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelDecay
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelDifferentiable
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelPeriod
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiDifferentiableAt
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiPeriod
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExpNegTwoPiIInt
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCompAffine
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCongr
import QOU.Transcendental.MathlibExt.LineResidue.IntegrableOfBound
import QOU.Transcendental.MathlibExt.LineResidue.IntegralStrip
import QOU.Transcendental.MathlibExt.LineResidue.OneSubExpDiagEqZero
import QOU.Transcendental.MathlibExt.LineResidue.SinhDiagEqZero

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `diag_integral_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- **The contour formula.** If `ρ m` is the residue of `levelIntegrand` at `iπm/k` for `0 ≤ m < 2Pk`, the diagonal Gaussian
integral of `Φ` is `2πi/(1+i)` times their sum. -/
theorem diag_integral_eq (hn : 3 ≤ n) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {k : ℕ} (hk : 0 < k) {ρ : ℕ → ℂ}
    (hρ : ∀ m : ℕ, ∃ B : ℂ[X], HasPolarPart (fun u => levelIntegrand p (∏ j, p j) k (m * π * I / k + u)) 0 B ∧ B.coeff 1 = ρ m) :
    ∫ x : ℝ, Phi p ((1 + I) * x) * gaussKernel (∏ j, p j) k ((1 + I) * x) =
      2 * π * I * (1 + I)⁻¹ * ∑ m ∈ Finset.range (2 * (∏ j, p j) * k), ρ m := by
  set P := ∏ j, p j with hPd
  have hP : P ≠ 0 := Finset.prod_ne_zero_iff.2 fun j _ => hp j
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hkc : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have hP0 : (1 : ℝ) ≤ P := by exact_mod_cast Nat.pos_of_ne_zero hP
  have hpi := Real.pi_gt_three
  have hpi4 := Real.pi_lt_four
  have hμ : (1 + I : ℂ) ≠ 0 := fun h => by simpa using congrArg re h
  have hμ2 : (1 + I : ℂ) * (1 + I) = 2 * I := by linear_combination I_sq
  set c : ℝ := π * P with hc
  set δ : ℝ := π / (4 * k) with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ < 1 := by rw [hδ, div_lt_one (by positivity)]; linarith
  have hcδ : δ < c := by rw [hc]; nlinarith
  set z : ℕ → ℂ := fun m => (1 + I)⁻¹ * (m * π * I / k) with hz
  have hzim : ∀ m, (z m).im = m * π / (2 * k) := fun m => by
    have : z m = ((m * π / (2 * k) : ℝ) : ℂ) * (1 + I) := by
      rw [hz]; push_cast; field_simp; linear_combination (-(m:ℂ)) * I_sq
    rw [this, im_ofReal_mul]; simp
  have hzinj : Function.Injective z := fun a b h => by
    have := congrArg im h
    rw [hzim, hzim] at this
    have h2 : (a : ℝ) = b := by field_simp at this; linarith
    exact_mod_cast h2
  set S := (Finset.range (2 * P * k)).image z with hS
  have hpol : ∀ a ∈ S, ∃ B : ℂ[X], HasPolarPart (fun s => levelIntegrand p P k ((1 + I) * s)) a B ∧ ∀ m, a = z m → B.coeff 1 = (1 + I)⁻¹ * ρ m := by
    intro a ha
    obtain ⟨m, -, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨B, hB, hB1⟩ := hρ m
    refine ⟨_, (hB.comp_affine (c := 1 + I) (d := -(m * π * I / k)) (q := z m) hμ (by rw [hz]; field_simp; ring)).congr
      (Eventually.of_forall fun s => by simp only [add_comm _ (-(m * π * I / k : ℂ)), add_neg_cancel_left]), fun m' h => ?_⟩
    rw [← hzinj h, coeff_one_comp, hB1]
  choose! A hA hA1 using hpol
  obtain ⟨C, hC⟩ := gaussKernel_decay p hp hP hk (c + 1) (by positivity)
  set U : Set ℂ := {s | -(π / (2 * k)) < s.im ∧ s.im < c} with hU
  have hUo : IsOpen U := (isOpen_lt continuous_const continuous_im).inter (isOpen_lt continuous_im continuous_const)
  have h2δ : π / (2 * k) = 2 * δ := by rw [hδ]; field_simp; ring
  have hcz : c = (2 * P * k : ℕ) * π / (2 * k) := by rw [hc]; push_cast; field_simp
  -- the poles
  have hden : ∀ s ∈ U, s ∉ S → 1 - exp (-2 * k * ((1 + I) * s)) ≠ 0 := fun s hs hsS h => by
    obtain ⟨m, e1, e2⟩ := one_sub_exp_diag_eq_zero hk h
    have hpk : 0 < π / (2 * k) := by positivity
    have b1 : -1 < m := by
      have : (-1 : ℝ) < m := by
        by_contra hh; push_neg at hh
        have := hs.1; rw [e2, mul_div_assoc] at this; nlinarith
      exact_mod_cast this
    have b2 : m < (2 * P * k : ℕ) := by
      have : (m : ℝ) < (2 * P * k : ℕ) := by
        by_contra hh; push_neg at hh
        have := hs.2; rw [e2, hcz, mul_div_assoc, mul_div_assoc] at this; nlinarith
      exact_mod_cast this
    obtain ⟨m', rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ m)
    refine hsS (Finset.mem_image.2 ⟨m', Finset.mem_range.2 (by exact_mod_cast b2), ?_⟩)
    rw [hz]; simp only; rw [show (m' : ℂ) * π * I / k = (1 + I) * s by rw [e1]; simp]; field_simp
  have hf : ∀ s ∈ U, s ∉ S → DifferentiableAt ℂ (fun s => levelIntegrand p P k ((1 + I) * s)) s := by
    intro s hs hsS
    have hd := hden s hs hsS
    have hsh : sinh ((1 + I) * s) ≠ 0 := fun h => by
      obtain ⟨m, e1, -⟩ := sinh_diag_eq_zero h
      refine hd ?_
      have := exp_neg_two_pi_I_int (k * m)
      rw [e1, show (-2 * k * (m * π * I) : ℂ) = -(2 * π * I * ((k * m : ℤ) : ℂ)) by push_cast; ring, this, sub_self]
    refine DifferentiableAt.comp (g := levelIntegrand p P k) (f := fun s => (1 + I) * s) s ?_ (by fun_prop)
    unfold levelIntegrand
    exact ((Phi_differentiableAt p hsh).mul (gaussKernel_differentiable P k _)).mul (DifferentiableAt.inv (by fun_prop) hd)
  have hbd : ∀ s : ℂ, -δ ≤ s.im → s.im ≤ c - δ → c + 1 + 1 ≤ |s.re| → ‖levelIntegrand p P k ((1 + I) * s)‖ ≤ C / s.re ^ 2 := fun s h1 h2 h3 =>
    (hC s (abs_le.2 ⟨by linarith, by linarith⟩) h3).2
  have hsub : ∀ s : ℂ, -δ ≤ s.im → s.im ≤ c - δ → s ∈ U := fun s h1 h2 => ⟨by rw [h2δ]; linarith, by linarith⟩
  have hSim : ∀ a ∈ S, -δ < a.im ∧ a.im < c - δ := fun a ha => by
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 ha
    have hm' : (m : ℝ) + 1 ≤ (2 * P * k : ℕ) := by exact_mod_cast Finset.mem_range.1 hm
    rw [hzim, hcz, mul_div_assoc, mul_div_assoc, h2δ]
    constructor
    · have : (0:ℝ) ≤ m * (2 * δ) := by positivity
      linarith
    · nlinarith
  have main := integral_strip (y₀ := -δ) (y₁ := c - δ) (by linarith) hUo hsub hSim hf hA hbd
  -- integrability on the two lines
  have hint : ∀ y : ℝ, -δ ≤ y → y ≤ c - δ → (∀ a ∈ S, a.im ≠ y) → Integrable fun x : ℝ => levelIntegrand p P k ((1 + I) * (x + y * I)) := by
    intro y h1 h2 h3
    refine integrable_of_bound (C := C) (X := c + 1 + 1) ?_ fun x hx => by
      simpa using hbd (x + y * I) (by simpa using h1) (by simpa using h2) (by simpa using hx)
    rw [continuous_iff_continuousAt]; intro x
    exact ContinuousAt.comp (g := fun s => levelIntegrand p P k ((1 + I) * s)) (f := fun x : ℝ => (x : ℂ) + y * I)
      (hf _ (hsub _ (by simpa using h1) (by simpa using h2)) fun h => h3 _ h (by simp)).continuousAt (by fun_prop)
  have i0 := hint (-δ) le_rfl (by linarith) fun a ha => (hSim a ha).1.ne'
  have i1 := hint (c - δ) (by linarith) le_rfl fun a ha => (hSim a ha).2.ne
  rw [← integral_add_right_eq_self (fun x : ℝ => levelIntegrand p P k ((1 + I) * (x + ((c - δ : ℝ) : ℂ) * I))) c,
    ← integral_sub i0 (i1.comp_add_right c)] at main
  have e : ∀ x : ℝ, levelIntegrand p P k ((1 + I) * (x + ((-δ : ℝ) : ℂ) * I)) - levelIntegrand p P k ((1 + I) * ((x + c : ℝ) + ((c - δ : ℝ) : ℂ) * I))
      = Phi p ((1 + I) * (x + (-δ : ℝ) * I)) * gaussKernel P k ((1 + I) * (x + (-δ : ℝ) * I)) := by
    intro x
    have hs : (x : ℂ) + ((-δ : ℝ) : ℂ) * I ∈ U := hsub _ (by simp) (by simp; linarith)
    have hd := hden _ hs fun h => (hSim _ h).1.ne' (by simp)
    have e1 : (1 + I) * (((x + c : ℝ) : ℂ) + ((c - δ : ℝ) : ℂ) * I) = (1 + I) * (x + ((-δ : ℝ) : ℂ) * I) + 2 * π * I * P := by
      rw [hc]; push_cast; linear_combination (π * P : ℂ) * hμ2
    set w := (1 + I) * ((x : ℂ) + ((-δ : ℝ) : ℂ) * I)
    have e2 : Phi p (w + 2 * π * I * P) = Phi p w := by
      have := Phi_period p hp 1 w
      rwa [Int.cast_one, one_mul] at this
    have e3 : exp (-2 * k * (w + 2 * π * I * P)) = exp (-2 * k * w) := by
      have := exp_neg_two_pi_I_int (2 * k * P)
      rw [show -2 * k * (w + 2 * π * I * P) = -(2 * π * I * ((2 * k * P : ℤ) : ℂ)) + -2 * k * w by push_cast; ring, exp_add, this, one_mul]
    rw [e1, levelIntegrand, levelIntegrand, e2, e3, gaussKernel_period hP]
    linear_combination (Phi p w * gaussKernel P k w) * mul_inv_cancel₀ hd
  rw [integral_congr_ae (Eventually.of_forall e), diag_integral_shift hn p hp hP hk hδ0 hδ1, hS,
    Finset.sum_image fun a _ b _ h => hzinj h, Finset.sum_congr rfl fun m hm => hA1 _ (Finset.mem_image_of_mem z hm) m rfl,
    ← Finset.mul_sum] at main
  rw [main]; ring

end QOU.Mass.AndersenMistegard
