import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Prod

/-!
# Backing for `lem:tower-pair-equality-fixed-level`

At jet level `n` there are `N` blow-up centres, indexed by `Fin N`. The pair
contribution is, by definition, the sum of the two-factor subset terms
`term i j` of the level-`n` Markov trace over the unordered pairs
`𝒫_n = {(i, j) : i < j}`. Under the pair-term identification (I),
`term i j = z² · Φ(|V̂_i V̂_j|)` for every `(i, j) ∈ 𝒫_n`, the pair
contribution equals `z² · Σ_{𝒫_n} Φ(|V̂_i V̂_j|)` exactly.

The traced-volume map `|·|` and `Φ_q` are arbitrary functions here; the
statement uses nothing about them beyond (I).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/tower-pair-equality-fixed-level.md
-/

namespace QOU.MassTheory.Backing.TowerPairEqualityFixedLevel

open Finset

variable {R M S : Type*} [CommRing R] [Mul M]

/-- The finite set of unordered pair centres `𝒫_n = {(i, j) : i < j < N}`. -/
def pairCentres (N : ℕ) : Finset (Fin N × Fin N) :=
  univ.filter (fun p => p.1 < p.2)

/-- The level-`n` pair contribution: the sum of the two-factor subset terms
over `𝒫_n`. -/
def pairs (N : ℕ) (term : Fin N → Fin N → R) : R :=
  ∑ p ∈ pairCentres N, term p.1 p.2

/-- **`lem:tower-pair-equality-fixed-level`.** Under (I),
`pairs_n = z² · Σ_{(i,j) ∈ 𝒫_n} Φ(|V̂_i V̂_j|)`, an equality. -/
theorem tower_pair_equality_fixed_level (N : ℕ) (term : Fin N → Fin N → R)
    (z : R) (Vhat : Fin N → M) (absTr : M → S) (Φ : S → R)
    (hI : ∀ p ∈ pairCentres N, term p.1 p.2 = z ^ 2 * Φ (absTr (Vhat p.1 * Vhat p.2))) :
    pairs N term = z ^ 2 * ∑ p ∈ pairCentres N, Φ (absTr (Vhat p.1 * Vhat p.2)) := by
  rw [pairs, mul_sum]
  exact sum_congr rfl hI

/-- The number of pair centres is `N choose 2` (the sum is finite with
`C(N,2)` terms). -/
theorem card_pairCentres (N : ℕ) : (pairCentres N).card = N.choose 2 := by
  rw [pairCentres]
  have := Finset.card_powersetCard 2 (univ : Finset (Fin N))
  rw [card_univ, Fintype.card_fin] at this
  rw [← this]
  refine Finset.card_bij (fun p _ => ({p.1, p.2} : Finset (Fin N))) ?_ ?_ ?_
  · intro p hp
    simp only [mem_filter, mem_univ, true_and] at hp
    simp [mem_powersetCard, card_pair (ne_of_lt hp)]
  · intro p hp p' hp' h
    simp only [mem_filter, mem_univ, true_and] at hp hp'
    have h' : ({p.1, p.2} : Finset (Fin N)) = {p'.1, p'.2} := h
    have h1 : p.1 ∈ ({p'.1, p'.2} : Finset (Fin N)) := by rw [← h']; simp
    have h2 : p.2 ∈ ({p'.1, p'.2} : Finset (Fin N)) := by rw [← h']; simp
    simp only [mem_insert, mem_singleton] at h1 h2
    have : p.1 = p'.1 ∧ p.2 = p'.2 := by
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
      · exact absurd (h1.trans h2.symm) (ne_of_lt hp)
      · exact ⟨h1, h2⟩
      · rw [h1, h2] at hp; exact absurd (hp.trans hp') (lt_irrefl _)
      · exact absurd (h1.trans h2.symm) (ne_of_lt hp)
    exact Prod.ext this.1 this.2
  · intro s hs
    rw [mem_powersetCard] at hs
    obtain ⟨a, b, hab, rfl⟩ := card_eq_two.mp hs.2
    rcases lt_or_gt_of_ne hab with h | h
    · exact ⟨(a, b), by simp [h], rfl⟩
    · exact ⟨(b, a), by simp [h], pair_comm b a⟩

end QOU.MassTheory.Backing.TowerPairEqualityFixedLevel
