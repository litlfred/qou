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
import MathlibExt.EmodEqOfCastSub
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- The Seifert fibered homology sphere `Σ(p₁,…,pₙ)` with its quantum invariants given by the surgery sum and its
non-zero Chern–Simons values given by `[−m²/4P]`. -/
noncomputable def seifertSphere (hn : 3 ≤ n) (p : Fin n → ℕ) (h2 : ∀ j, 2 ≤ p j)
    (hc : Pairwise fun i j => Nat.Coprime (p i) (p j)) : SeifertWRTData where
  n := n
  three_le := hn
  p := p
  two_le := h2
  coprime := hc
  wrt := surgerySum p
  csStar := csSet p
  csStar_not_int := by
    intro θ hθ k hk
    have hP : ∏ j, p j ≠ 0 := Finset.prod_ne_zero_iff.2 fun j _ => by have := h2 j; omega
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hθ
    have h0 : csRep (∏ j, p j) 0 = 0 := by simp [csRep]
    have h4 : (0 : ℤ) < 4 * (∏ j, p j : ℕ) := by have := Nat.pos_of_ne_zero hP; positivity
    have hP' : ((∏ j, p j : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
    have := emod_eq_of_cast_sub (R := ℂ) h4 (a := m ^ 2) (b := 0 ^ 2) (k := k) (by
      rw [csRep, div_eq_iff (mul_ne_zero (by norm_num : (4 : ℂ) ≠ 0) hP')] at hk
      rw [show (0 : ℤ) ^ 2 % (4 * (∏ j, p j : ℕ)) = 0 by simp, Int.cast_zero, zero_sub, hk]
      simp only [Int.cast_mul, Int.cast_ofNat, Int.cast_natCast])
    exact (Finset.mem_filter.1 hm).2.2 (by rw [this]; simp)
  csStar_distinct := by
    rintro θ hθ θ' hθ' ⟨k, hk⟩
    have hP : ∏ j, p j ≠ 0 := Finset.prod_ne_zero_iff.2 fun j _ => by have := h2 j; omega
    obtain ⟨m, -, rfl⟩ := Finset.mem_image.1 hθ
    obtain ⟨m', -, rfl⟩ := Finset.mem_image.1 hθ'
    have h4 : (0 : ℤ) < 4 * (∏ j, p j : ℕ) := by have := Nat.pos_of_ne_zero hP; positivity
    rw [csRep, csRep] at hk ⊢
    have hP' : ((∏ j, p j : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
    rw [emod_eq_of_cast_sub (R := ℂ) h4 (a := m ^ 2) (b := m' ^ 2) (k := k) (by
      rw [← sub_div, div_eq_iff (mul_ne_zero (by norm_num : (4 : ℂ) ≠ 0) hP')] at hk
      simp only [Int.cast_mul, Int.cast_ofNat, Int.cast_natCast]
      linear_combination hk)]

end QOU.Mass.AndersenMistegard
