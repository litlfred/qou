import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.EraseLead
import Mathlib.Algebra.Polynomial.Degree.TrailingDegree

/-!
# The q-ILP partition function and its crystal limit (pre-transcription)

Companion of `ConfinementConeILP`. For a finite set `S` of feasible points of the confinement
ILP and an integer cost `c : S → ℕ`, the q-partition function `Z(q) = Σ_{s ∈ S} q^{-c(s)}` is,
in the variable `X = q⁻¹`, the polynomial `Σ_s X^{c s}` with integer coefficients.

* `coeff_partitionFn`: the coefficient of `X^m` counts the feasible points of cost `m`.
* `coeff_partitionFn_eq_zero`: below the least cost every coefficient vanishes.
* `partitionFn_ground_state`: the trailing degree of `Z` is the ILP optimum value, and its
  trailing coefficient is the number of optimal points (the ground-state degeneracy), at least 1.

So the ILP optimum is the crystal (`q → ∞`, `X → 0`) leading term of `Z`. Owner ruling
2026-12-04: the ILP pick is the ground state and `Z(q₀)` gives its spread, not a replacement.
Everything here is over `ℤ[X]`; no field, no evaluation at a number, no transcription functor.
No `sorry`.
-/

set_option autoImplicit false

open Polynomial Finset

namespace QOU.PreTranscription.ConfinementConeILP

variable {α : Type*}

/-- The q-ILP partition function of a finite feasible set `S` with cost `c`, written in the
variable `X = q⁻¹`: `Z = Σ_{s ∈ S} X^{c s}`. -/
noncomputable def partitionFn (S : Finset α) (c : α → ℕ) : ℤ[X] :=
  ∑ s ∈ S, X ^ c s

/-- The coefficient of `X^m` in `Z` counts the feasible points of cost `m`. -/
theorem coeff_partitionFn (S : Finset α) (c : α → ℕ) (m : ℕ) :
    (partitionFn S c).coeff m = ((S.filter (fun s => c s = m)).card : ℤ) := by
  classical
  simp only [partitionFn, finset_sum_coeff, coeff_X_pow]
  rw [Finset.card_filter, Nat.cast_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  by_cases h : c s = m
  · simp [h]
  · simp [h, Ne.symm h]

/-- Below the ground-state cost every coefficient vanishes. -/
theorem coeff_partitionFn_eq_zero (S : Finset α) (c : α → ℕ) (m : ℕ)
    (hm : ∀ s ∈ S, m < c s) : (partitionFn S c).coeff m = 0 := by
  rw [coeff_partitionFn]
  have : S.filter (fun s => c s = m) = ∅ := by
    ext s; simp only [Finset.mem_filter, Finset.notMem_empty, iff_false, not_and]
    intro hs h; exact absurd (h ▸ hm s hs) (lt_irrefl _)
  simp [this]

/-- Crystal limit: at a ground state `s₀` (a cost minimiser) the lowest coefficient of `Z` is
the number of ground states, which is at least one, and the trailing degree of `Z` is the
ground-state cost. So `Z` determines the ILP optimum value and its degeneracy. -/
theorem partitionFn_ground_state (S : Finset α) (c : α → ℕ) {s₀ : α} (h₀ : s₀ ∈ S)
    (hmin : ∀ s ∈ S, c s₀ ≤ c s) :
    (partitionFn S c).coeff (c s₀) = ((S.filter (fun s => c s = c s₀)).card : ℤ)
      ∧ 1 ≤ (S.filter (fun s => c s = c s₀)).card
      ∧ (partitionFn S c).natTrailingDegree = c s₀ := by
  have hcoeff := coeff_partitionFn S c (c s₀)
  have hcard : 1 ≤ (S.filter (fun s => c s = c s₀)).card :=
    Finset.card_pos.mpr ⟨s₀, Finset.mem_filter.mpr ⟨h₀, rfl⟩⟩
  refine ⟨hcoeff, hcard, le_antisymm ?_ ?_⟩
  · apply natTrailingDegree_le_of_ne_zero
    rw [hcoeff]; exact_mod_cast (Nat.one_le_iff_ne_zero.mp hcard)
  · apply le_natTrailingDegree
    · intro h; have := congrArg (fun p => p.coeff (c s₀)) h
      simp only [hcoeff, coeff_zero] at this; omega
    · intro m hm
      exact coeff_partitionFn_eq_zero S c m fun s hs => lt_of_lt_of_le hm (hmin s hs)

end QOU.PreTranscription.ConfinementConeILP
