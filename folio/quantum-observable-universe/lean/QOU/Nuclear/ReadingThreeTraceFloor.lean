/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Field.Basic

/-!
# Reading 3 puts a length-free floor under the trace

Pure order algebra (Mathlib only, no `ℝ`, no empirical input).

The two-row Markov trace is `τ = Σ_λ y_λ χ_λ` with weights `y_λ = [λ₁ − λ₂ + 1]/[2]ⁿ ≥ 0`. Reading 3 at
the top level says every `χ_λ(xK) ≥ 0`. On the one-dimensional block `λ = (n)` each `σ` acts by the
same scalar `q`, so each bond letter `V(s) = σ_s σ_{s+1}⁻¹` acts by `1` (`bond_letter_scalar`), and the
character there is `1` for every bond word. Then `τ(xK) ≥ y_(n)` (`weight_le_trace`) and the trace
ratio is at least `y_(n)/τ(x)` (`weight_div_le_ratio`), whatever the word length. In bits this caps
binding by `log₂(τ(x)[2]ⁿ/[n+1])`, the q-analogue of the classical reading-3 merge cap
`n − log₂(n+1)`. The Hecke-algebra facts (the trivial block, the trace formula) are the standard
inputs, stated in the docstrings and checked in `computations/probes/reading_three_trace_floor`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ReadingThreeTraceFloor

open Finset

variable {ι R : Type*} [Fintype ι] [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Trace floor.** A trace `Σ_λ y_λ χ_λ` with nonnegative weights and nonnegative characters
(reading 3 at the top level) is at least the weight of any block on which the character is `1`. -/
theorem weight_le_trace (y χ : ι → R) (hy : ∀ i, 0 ≤ y i) (hχ : ∀ i, 0 ≤ χ i) (i₀ : ι)
    (h₀ : χ i₀ = 1) : y i₀ ≤ ∑ i, y i * χ i := by
  have := Finset.single_le_sum (f := fun i => y i * χ i) (fun i _ => mul_nonneg (hy i) (hχ i))
    (Finset.mem_univ i₀)
  simpa [h₀] using this

/-- **Ratio floor.** Dividing by a positive reference trace `τx`: the trace ratio of a word whose
characters are nonnegative and equal `1` on block `i₀` is at least `y i₀ / τx`. -/
theorem weight_div_le_ratio (y χ : ι → R) (hy : ∀ i, 0 ≤ y i) (hχ : ∀ i, 0 ≤ χ i) (i₀ : ι)
    (h₀ : χ i₀ = 1) {τx : R} (hτ : 0 < τx) : y i₀ / τx ≤ (∑ i, y i * χ i) / τx :=
  div_le_div_of_nonneg_right (weight_le_trace y χ hy hχ i₀ h₀) hτ.le

/-- On a one-dimensional block where `σ_s` and `σ_{s+1}` both act by the same unit `c`, the bond
letter `V(s) = σ_s σ_{s+1}⁻¹` acts by `1`; so does every product of bond letters. -/
theorem bond_letter_scalar {M : Type*} [CommGroup M] (c : M) : c * c⁻¹ = 1 := mul_inv_cancel c

theorem bond_word_scalar {M : Type*} [CommGroup M] (c : M) (L : List Unit) :
    (L.map (fun _ => c * c⁻¹)).prod = 1 := by
  simp

end QOU.Nuclear.ReadingThreeTraceFloor
