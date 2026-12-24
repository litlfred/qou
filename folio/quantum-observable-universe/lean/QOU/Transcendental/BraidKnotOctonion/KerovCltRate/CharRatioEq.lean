/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.SwapCharacterRatio
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The normalised character ratio

Archimedean step: T3 `charRatio_eq`

`(n−1)/√2 · χ^λ(12)/d_λ = (√2/n) C(λ)`, with `C(λ)` the sum of the contents (Frobenius).
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open MathlibExt.CharacterSecondMoment (nchar)

/-- The variable `(n−1)/√2 · χ^λ(12)/d_λ`, for two different points `a`, `b`. The character ratio is
a rational number (`nchar_swap`). -/
noncomputable def charRatio {n : ℕ} (a b : Fin n) (μ : PartitionIndex n) : ℝ :=
  (n - 1) / √2 * (nchar (spechtRepAt (k := ℂ) μ.2) (Equiv.swap a b)).re

theorem charRatio_eq {n : ℕ} {a b : Fin n} (hab : a ≠ b) (μ : PartitionIndex n) :
    charRatio a b μ = √2 / n * contentSum μ.1 := by
  have hn : (n : ℝ) ≠ 0 := by
    have := a.pos
    positivity
  have h := congrArg Complex.re (nchar_swap μ hab)
  have e : ((n : ℂ) * (n - 1) * nchar (spechtRepAt (k := ℂ) μ.2) (Equiv.swap a b)).re =
      n * (n - 1) * (nchar (spechtRepAt (k := ℂ) μ.2) (Equiv.swap a b)).re := by
    have : (n : ℂ) * (n - 1) = ((n * (n - 1) : ℝ) : ℂ) := by push_cast; ring
    rw [this, Complex.re_ofReal_mul]
  have e2 : (2 * (contentSum μ.1 : ℂ)).re = 2 * contentSum μ.1 := by simp
  rw [e, e2] at h
  have h2 : √2 ^ 2 = (2 : ℝ) := Real.sq_sqrt zero_le_two
  have h3 : √2 ≠ (0 : ℝ) := by positivity
  rw [charRatio, div_mul_eq_mul_div, div_mul_eq_mul_div, div_eq_div_iff h3 hn]
  linear_combination h - contentSum μ.1 * h2

end QOU.BraidKnot.PlancherelContentMoments
