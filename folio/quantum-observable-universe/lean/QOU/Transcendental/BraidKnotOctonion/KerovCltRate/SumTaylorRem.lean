/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.PlancherelContentMoments
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The new cells at one diagram

Archimedean step: T3 `sum_taylorRem`

The characteristic function `Φ_n(s)` of the content sum under the Plancherel measure, and the
cancellation of its main term by the moments of order `0`, `1`, `2`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.JucysMurphy (cellContent)

/-- `Φ_n(s) = (1/n!) Σ_μ d_μ² e^{i s C(μ)}`. -/
noncomputable def charPlancherel (n : ℕ) (s : ℝ) : ℂ :=
  (n.factorial : ℂ)⁻¹ * ∑ μ : PartitionIndex n,
    (dimS μ.1 : ℂ) ^ 2 * Complex.exp ((s * contentSum μ.1 : ℝ) * Complex.I)

/-- The remainder of the second Taylor polynomial of `e^{ix}`. -/
noncomputable def taylorRem (x : ℝ) : ℂ :=
  Complex.exp (x * Complex.I) - 1 - x * Complex.I + (x : ℂ) ^ 2 / 2

/-- The sum over the new cells at one diagram: the moments of order `0`, `1`, `2` cancel the main
term. -/
theorem sum_taylorRem (q : ℕ) (s : ℝ) (μ : PartitionIndex q) :
    ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
        taylorRem (s * cellContent c.1) =
      ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
        Complex.exp ((s * cellContent c.1 : ℝ) * Complex.I) -
        ((1 - s ^ 2 * q / 2 : ℝ) : ℂ) * ((q + 1) * dimS μ.1) := by
  have h0 : (∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ)) =
      (q + 1) * dimS μ.1 := by exact_mod_cast sum_dim q μ
  have h1 : (∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
      (cellContent c.1 : ℂ)) = 0 := by exact_mod_cast sum_dim_content q μ
  have h2 : (∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
      (cellContent c.1 : ℂ) ^ 2) = q * ((q + 1) * dimS μ.1) := by
    exact_mod_cast sum_dim_content_sq q μ
  have e : ∀ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
      taylorRem (s * cellContent c.1) = (dimS (addCell μ.1 c.1 c.2) : ℂ) *
        Complex.exp ((s * cellContent c.1 : ℝ) * Complex.I) - (dimS (addCell μ.1 c.1 c.2) : ℂ) -
        (dimS (addCell μ.1 c.1 c.2) : ℂ) * (cellContent c.1 : ℂ) * (s * Complex.I) +
        (dimS (addCell μ.1 c.1 c.2) : ℂ) * (cellContent c.1 : ℂ) ^ 2 * ((s : ℂ) ^ 2 / 2) :=
    fun c => by rw [taylorRem]; push_cast; ring
  rw [sum_congr rfl fun c _ => e c, sum_add_distrib, sum_sub_distrib, sum_sub_distrib, h0,
    ← sum_mul, h1, ← sum_mul, h2]
  push_cast; ring

end QOU.BraidKnot.PlancherelContentMoments
