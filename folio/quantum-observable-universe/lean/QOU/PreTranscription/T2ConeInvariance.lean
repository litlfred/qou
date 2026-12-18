import QOU.PreTranscription.ConfinementConeILP

/-!
# Stage `T2`: what the dual-cone ILP is invariant under (candidate, scope (a), nothing wired)

The dual-cone candidate for the confinement level (`ConfinementConeILP`) is the integer-point set
`F(g) = {x ∈ ℤ^ι | ∀ k, 0 ≤ Σ_i g k i · x i}` of a finite family of rows `g`. This file proves
the two invariances that make "no selected monomial basis" precise **for the candidate**:

* `feasible_rowScale`: replacing each row by a positive multiple (rescaling a Wedderburn block,
  i.e. a positive `y_λ`) does not change `F(g)`.
* `feasible_reindex`: relabelling the generators of the lattice by a bijection `ι ≃ ι'` carries
  `F(g)` onto `F(g ∘ e⁻¹)`, so the *shape* of the feasible set is basis-independent up to
  relabelling; only the rows (the constraints) carry content.

Not shown: that the Frobenius-positivity rows of the corpus are a canonical family of rows
independent of the GS basis (that is the open claim), nor invariance under a non-permutation
unimodular change of basis, which does **not** preserve nonnegativity of coordinates.
No `sorry`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.T2ConeInvariance

open QOU.PreTranscription.ConfinementConeILP Finset

variable {ι ι' κ : Type*} [Fintype ι] [Fintype ι'] [Fintype κ]

theorem feasible_rowScale (g : κ → ι → ℤ) (c : κ → ℤ) (hc : ∀ k, 0 < c k) (x : ι → ℤ) :
    Feasible (fun k i => c k * g k i) x ↔ Feasible g x := by
  unfold Feasible
  refine forall_congr' fun k => ?_
  have : ∑ i, c k * g k i * x i = c k * ∑ i, g k i * x i := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  rw [this]
  exact ⟨fun h => by by_contra hn; push_neg at hn; nlinarith [hc k],
         fun h => mul_nonneg (hc k).le h⟩

theorem feasible_reindex (g : κ → ι → ℤ) (e : ι ≃ ι') (x : ι → ℤ) :
    Feasible (fun k j => g k (e.symm j)) (fun j => x (e.symm j)) ↔ Feasible g x := by
  unfold Feasible
  refine forall_congr' fun k => ?_
  have : ∑ j, g k (e.symm j) * x (e.symm j) = ∑ i, g k i * x i :=
    Fintype.sum_equiv e.symm _ _ (fun _ => rfl)
  rw [this]

end QOU.PreTranscription.T2ConeInvariance
