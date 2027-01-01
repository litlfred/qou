import Mathlib.Tactic

/-!
# Symmetrising a bond sum over the strand labels

A bond sum `Σ_{(i,j) ∈ E} f i j` over an edge set `E` of a contact graph is not central:
it depends on which strands touch. Averaging it over every relabelling `σ` of the strands
gives the complete-graph sum scaled by the edge density:

  `|offDiag| • Σ_σ Σ_{(i,j)∈E} f (σ i) (σ j) = |E| • Σ_σ Σ_{(i,j)∈offDiag} f (σ i) (σ j)`,

and the complete-graph sum is the same for every `σ`.

With `f i j` the isospin exchange `P_ij` (relabelling acts by conjugation,
`σ P_ij σ⁻¹ = P_{σi σj}`), the complete-graph sum `Σ_{i<j} P_ij` is the Jucys–Murphy sum,
which acts on isospin `T` by `T(T+1) + n(n−4)/4`. So the averaged bond sum carries the
factor `2|E|/(n(n−1))` on `T(T+1)`. For a contact graph of bounded degree `k`,
`2|E| = k n`, and the factor is `k/(n−1)`: a `1/A` law. The graph, `k`, and the averaging
are inputs, not results; nothing here says which contact graph a nucleus has.
-/

namespace QOU.Nuclear.SymmetrisedBondSum

open Finset

variable {M : Type*} [AddCommMonoid M] {n : ℕ}

/-- The orbit sum of one ordered pair does not depend on which off-diagonal pair. -/
theorem orbit_sum_eq (f : Fin n → Fin n → M) {a b c d : Fin n}
    (hab : a ≠ b) (hcd : c ≠ d) :
    ∑ σ : Equiv.Perm (Fin n), f (σ a) (σ b) = ∑ σ : Equiv.Perm (Fin n), f (σ c) (σ d) := by
  -- τ with τ c = a, τ d = b
  set τ₁ : Equiv.Perm (Fin n) := Equiv.swap c a
  set b' := τ₁ d
  have hb' : b' ≠ a := by
    simp only [b', τ₁]
    intro h
    have : d = c := by
      have := congrArg (Equiv.swap c a) h
      simpa using this
    exact hcd this.symm
  set τ : Equiv.Perm (Fin n) := Equiv.swap b' b * τ₁
  have hτc : τ c = a := by
    simp only [τ, τ₁, Equiv.Perm.mul_apply, Equiv.swap_apply_left]
    exact Equiv.swap_apply_of_ne_of_ne (Ne.symm hb') hab
  have hτd : τ d = b := by
    simp only [τ, Equiv.Perm.mul_apply]
    exact Equiv.swap_apply_left _ _
  have hic : τ⁻¹ a = c := by rw [Equiv.Perm.inv_eq_iff_eq]; exact hτc.symm
  have hid : τ⁻¹ b = d := by rw [Equiv.Perm.inv_eq_iff_eq]; exact hτd.symm
  refine (Fintype.sum_equiv (Equiv.mulRight τ⁻¹) (fun σ => f (σ c) (σ d))
    (fun σ => f (σ a) (σ b)) ?_).symm
  intro σ
  simp [Equiv.Perm.mul_apply, hic, hid]

/-- Relabelling permutes the off-diagonal pairs, so the complete-graph sum is invariant. -/
theorem offDiag_sum_relabel (f : Fin n → Fin n → M) (σ : Equiv.Perm (Fin n)) :
    ∑ p ∈ (univ : Finset (Fin n)).offDiag, f (σ p.1) (σ p.2) =
      ∑ p ∈ (univ : Finset (Fin n)).offDiag, f p.1 p.2 := by
  refine Finset.sum_nbij' (fun p => (σ p.1, σ p.2)) (fun p => (σ⁻¹ p.1, σ⁻¹ p.2))
    ?_ ?_ ?_ ?_ ?_
  all_goals intro p
  all_goals simp [Finset.mem_offDiag]

/-- **Symmetrised bond sum.** Averaged over relabellings, a bond sum on any edge set `E`
of off-diagonal pairs equals the complete-graph sum scaled by `|E| / |offDiag|`. -/
theorem symmetrised_bond_sum (f : Fin n → Fin n → M) (E : Finset (Fin n × Fin n))
    (hE : ∀ p ∈ E, p.1 ≠ p.2) {a b : Fin n} (hab : a ≠ b) :
    (univ : Finset (Fin n)).offDiag.card •
        ∑ σ : Equiv.Perm (Fin n), ∑ p ∈ E, f (σ p.1) (σ p.2) =
      E.card • ∑ σ : Equiv.Perm (Fin n),
        ∑ p ∈ (univ : Finset (Fin n)).offDiag, f (σ p.1) (σ p.2) := by
  have key : ∀ S : Finset (Fin n × Fin n), (∀ p ∈ S, p.1 ≠ p.2) →
      ∑ σ : Equiv.Perm (Fin n), ∑ p ∈ S, f (σ p.1) (σ p.2) =
        S.card • ∑ σ : Equiv.Perm (Fin n), f (σ a) (σ b) := by
    intro S hS
    rw [Finset.sum_comm, ← Finset.sum_const]
    exact Finset.sum_congr rfl fun p hp => orbit_sum_eq f (hS p hp) hab
  rw [key E hE, key _ (fun p hp => (Finset.mem_offDiag.mp hp).2.2), smul_smul, smul_smul,
    mul_comm]

/-- The complete-graph side is the same for every relabelling. -/
theorem symmetrised_bond_sum' (f : Fin n → Fin n → M) (E : Finset (Fin n × Fin n))
    (hE : ∀ p ∈ E, p.1 ≠ p.2) {a b : Fin n} (hab : a ≠ b) :
    (univ : Finset (Fin n)).offDiag.card •
        ∑ σ : Equiv.Perm (Fin n), ∑ p ∈ E, f (σ p.1) (σ p.2) =
      E.card • (Fintype.card (Equiv.Perm (Fin n)) •
        ∑ p ∈ (univ : Finset (Fin n)).offDiag, f p.1 p.2) := by
  rw [symmetrised_bond_sum f E hE hab]
  simp_rw [offDiag_sum_relabel f]
  rw [Finset.sum_const, Finset.card_univ]

end QOU.Nuclear.SymmetrisedBondSum
