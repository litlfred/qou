/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibContrib.Algebra.Polynomial.ConfinementILPPartition

/-!
# `QOU.PreTranscription.ConfinementILPPartition` — bundled crystal limit (`prop:q-ilp-crystal-limit`)

Re-exports `MathlibContrib.Algebra.Polynomial.ConfinementILPPartition` (`epic qou-tcvs`) and bundles
all three numbered claims of `prop:q-ilp-crystal-limit` over `ℤ[X]` (`X = q⁻¹`):
1. The coefficient of `X^m` in `Z` is the number of feasible points of `S` of cost `m`
   (`coeff_partitionFn`);
2. If `m < c(s)` for every `s ∈ S`, the coefficient of `X^m` is `0` (`coeff_partitionFn_eq_zero`);
3. If `s₀ ∈ S` is a ground state, the lowest power of `X` in `Z` is `X^{c(s₀)}` and its coefficient
   is the number of ground states, which is at least `1` (`partitionFn_ground_state`).
-/

set_option autoImplicit false

open Polynomial Finset QOU.PreTranscription.ConfinementConeILP

namespace QOU.PreTranscription.ConfinementILPPartition

/-- **Bundled crystal limit of the `q`-ILP partition function (`prop:q-ilp-crystal-limit`).** -/
theorem q_ilp_crystal_limit {α : Type*} (S : Finset α) (c : α → ℕ) :
    (∀ m : ℕ, (partitionFn S c).coeff m = ((S.filter (fun s => c s = m)).card : ℤ)) ∧
    (∀ m : ℕ, (∀ s ∈ S, m < c s) → (partitionFn S c).coeff m = 0) ∧
    (∀ {s₀ : α}, s₀ ∈ S → (∀ s ∈ S, c s₀ ≤ c s) →
      (partitionFn S c).coeff (c s₀) = ((S.filter (fun s => c s = c s₀)).card : ℤ) ∧
        1 ≤ (S.filter (fun s => c s = c s₀)).card ∧
        (partitionFn S c).natTrailingDegree = c s₀) :=
  ⟨coeff_partitionFn S c,
    coeff_partitionFn_eq_zero S c,
    fun h₀ hmin => partitionFn_ground_state S c h₀ hmin⟩

end QOU.PreTranscription.ConfinementILPPartition
