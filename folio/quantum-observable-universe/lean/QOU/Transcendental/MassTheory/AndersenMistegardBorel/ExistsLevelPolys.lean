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
import MathlibExt.PhaseClass
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.DiagIntegralEq
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelLevel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelShift
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.HasPolarPartSimplePole
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.LaurentClassSum
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiLaurent
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExistsResiduePolyOfLaurent
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCongr
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartConstMul

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `exists_level_polys`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- **The surgery sum** is a Gaussian integral plus residues that are phases times polynomials in the level. -/
theorem exists_level_polys (hn : 3 ≤ n) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0)
    (hc : Pairwise fun i j => Nat.Coprime (p i) (p j)) : ∃ A q : ℤ → ℂ[X],
    (∀ r, ∑ m ∈ phaseClass (∏ j, p j) r, A m = 0) ∧ (∀ m, (q m).natDegree ≤ n - 3) ∧
    (∀ m, n - 2 ≤ divCount p m → q m = 0) ∧ ∀ k : ℕ, 0 < k →
      surgerySum p k = (1 + I) / (π * I) * (∫ x : ℝ, Phi p ((1 + I) * x) * gaussKernel (∏ j, p j) k ((1 + I) * x))
        - 2 * ∑ m ∈ Finset.Ico (0 : ℤ) (2 * (∏ j, p j : ℕ)),
          exp (-(π * I * k * m ^ 2 / (2 * (∏ j, p j : ℕ)))) * ((A m).coeff 0 * (2 * (k : ℂ))⁻¹ + (q m).eval (k : ℂ)) := by
  set P := ∏ j, p j with hPd
  have hP : P ≠ 0 := Finset.prod_ne_zero_iff.2 fun j _ => hp j
  choose A R hA1 hA2 hR hA using Phi_laurent p hp
  choose q hq1 hq2 hq using fun m : ℤ => exists_residue_poly_of_laurent (-(m / P)) (I / (2 * π * P)) (A m) (hR m)
  refine ⟨A, q, fun r => laurent_class_sum hn p hp hc r hR hA, fun m => (hq1 m).trans (by have := hA1 m; omega),
    fun m h => hq2 m (hA2 m h), fun k hk => ?_⟩
  have hk0 : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  set g : ℤ → ℂ := fun m => exp (-(π * I * k * m ^ 2 / (2 * P))) * ((A m).coeff 0 * (2 * (k : ℂ))⁻¹ + (q m).eval (k : ℂ)) with hg
  set f : ℕ → ℂ := fun m => Phi p (m * π * I / k) * gaussKernel P k (m * π * I / k) * (2 * (k : ℂ))⁻¹ with hf
  have hρ : ∀ m : ℕ, ∃ B : ℂ[X], HasPolarPart (fun u => levelIntegrand p P k (m * π * I / k + u)) 0 B ∧
      B.coeff 1 = if k ∣ m then g ((m / k : ℕ) : ℤ) else f m := by
    intro m
    split_ifs with h
    · obtain ⟨t, rfl⟩ := h
      rw [Nat.mul_div_cancel_left t hk]
      obtain ⟨B, hB, hB1⟩ := hq t k hk
      refine ⟨_, (hB.const_mul (exp (-(π * I * k * (t : ℤ) ^ 2 / (2 * P))))).congr ?_, by rw [coeff_C_mul, hB1]⟩
      filter_upwards [self_mem_nhdsWithin] with u hu
      have e : ((k * t : ℕ) : ℂ) * π * I / k = ((t : ℤ) : ℂ) * π * I := by push_cast; field_simp
      have h1 := gaussKernel_shift hP k t u
      rw [levelIntegrand, e, mul_assoc, h1, hA t u hu]; ring
    · exact hasPolarPart_simple_pole p hk h
  have key := diag_integral_eq hn p hp hk hρ
  rw [Finset.sum_ite] at key
  have h1 : ∑ m ∈ (Finset.range (2 * P * k)).filter (fun m => k ∣ m), g ((m / k : ℕ) : ℤ) = ∑ m ∈ Finset.Ico (0 : ℤ) (2 * (P : ℕ)), g m := by
    refine Finset.sum_nbij' (fun m : ℕ => ((m / k : ℕ) : ℤ)) (fun m : ℤ => m.toNat * k) ?_ ?_ ?_ ?_ fun _ _ => rfl
    · intro m hm
      rw [Finset.mem_filter, Finset.mem_range] at hm
      rw [Finset.mem_Ico]
      have := (Nat.div_lt_iff_lt_mul hk).2 hm.1
      exact ⟨by positivity, by (try simp only); exact_mod_cast this⟩
    · intro m hm
      rw [Finset.mem_Ico] at hm
      rw [Finset.mem_filter, Finset.mem_range]
      refine ⟨Nat.mul_lt_mul_of_pos_right ?_ hk, Dvd.intro_left _ rfl⟩
      omega
    · intro m hm
      rw [Finset.mem_filter] at hm
      simp only [Int.toNat_natCast]
      exact Nat.div_mul_cancel hm.2
    · intro m hm
      rw [Finset.mem_Ico] at hm
      simp only [Nat.mul_div_cancel _ hk]
      exact Int.toNat_of_nonneg hm.1
  have h2 : surgerySum p k = 2 * ∑ m ∈ (Finset.range (2 * P * k)).filter (fun m => ¬ k ∣ m), f m := by
    rw [surgerySum, Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [hf]; simp only; rw [gaussKernel_level hP hk m, ← hPd]; field_simp
  rw [h1] at key
  have hμ : (1 + I : ℂ) ≠ 0 := fun h => by simpa using congrArg re h
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  rw [key, h2]
  have : (1 + I) / (π * I) * (2 * π * I * (1 + I)⁻¹ * (∑ m ∈ Finset.Ico (0 : ℤ) (2 * (P : ℕ)), g m + ∑ m ∈ (Finset.range (2 * P * k)).filter (fun m => ¬ k ∣ m), f m))
      = 2 * (∑ m ∈ Finset.Ico (0 : ℤ) (2 * (P : ℕ)), g m + ∑ m ∈ (Finset.range (2 * P * k)).filter (fun m => ¬ k ∣ m), f m) := by
    have hI := I_ne_zero
    field_simp
  rw [this]; ring

end QOU.Mass.AndersenMistegard
