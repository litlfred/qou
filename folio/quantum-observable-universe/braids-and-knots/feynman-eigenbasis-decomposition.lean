import Mathlib.Tactic

/-!
# Two-row partitions of `n`: the summands of `V^{⊗n}` for `U_q(sl₂)`

LaTeX label: `lem:feynman-eigenbasis-decomposition`.

The quantum Schur–Weyl decomposition `V^{⊗n} ≅ ⊕_{λ ⊢ n, ℓ(λ) ≤ 2} V_λ ⊗ S_λ`
(`dim V = 2`, `q` not a root of unity) is cited (Jimbo 1986), not formalised. What is
proved here is the count of its summands for every `n`: a partition of `n` with at most
two parts is a pair of row lengths `λ₁ ≥ λ₂ ≥ 0` with `λ₁ + λ₂ = n`, and there are exactly
`⌊n/2⌋ + 1` of them, one for each `λ₂ = 0, …, ⌊n/2⌋`, with spin
`2j = λ₁ − λ₂ = n − 2λ₂`.
-/

set_option autoImplicit false

namespace QOU.FeynmanEigenbasis

open Finset

/-- Partitions of `n` with at most two parts, as row-length pairs `(λ₁, λ₂)`,
`λ₁ ≥ λ₂ ≥ 0`, `λ₁ + λ₂ = n`. -/
def twoRowPartitions (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ (range (n + 1))).filter (fun p => p.1 + p.2 = n ∧ p.2 ≤ p.1)

theorem mem_twoRowPartitions {n : ℕ} {p : ℕ × ℕ} :
    p ∈ twoRowPartitions n ↔ p.1 + p.2 = n ∧ p.2 ≤ p.1 := by
  unfold twoRowPartitions
  simp only [mem_filter, mem_product, mem_range]
  constructor
  · exact fun h => h.2
  · rintro ⟨h1, h2⟩; exact ⟨⟨by omega, by omega⟩, h1, h2⟩

/-- **Number of summands**: `#{λ ⊢ n : ℓ(λ) ≤ 2} = ⌊n/2⌋ + 1`, for every `n`. -/
theorem card_twoRowPartitions (n : ℕ) : (twoRowPartitions n).card = n / 2 + 1 := by
  rw [← card_range (n / 2 + 1)]
  refine card_nbij' (fun p => p.2) (fun k => (n - k, k)) ?_ ?_ ?_ ?_
  · intro p hp
    have := mem_twoRowPartitions.1 hp
    simp only [coe_range, Set.mem_Iio]; omega
  · intro k hk
    simp only [coe_range, Set.mem_Iio] at hk
    simp only [mem_coe, mem_twoRowPartitions]; omega
  · intro p hp
    have := mem_twoRowPartitions.1 hp
    ext
    all_goals simp only
    all_goals omega
  · intro k _; rfl

/-- **Spins of the summands**: the summand indexed by `(λ₁, λ₂)` has
`2j = λ₁ − λ₂ = n − 2λ₂`, so the spins are `n/2, n/2 − 1, …` down to `(n mod 2)/2`. -/
theorem twice_spin {n : ℕ} {p : ℕ × ℕ} (hp : p ∈ twoRowPartitions n) :
    p.1 - p.2 = n - 2 * p.2 ∧ p.2 ≤ n / 2 := by
  have := mem_twoRowPartitions.1 hp; omega

/-- Every spin `2j ∈ {n, n − 2, …}` with `2j ≥ 0` occurs, exactly once. -/
theorem spin_surjective {n k : ℕ} (hk : k ≤ n / 2) :
    ∃! p, p ∈ twoRowPartitions n ∧ p.2 = k := by
  refine ⟨(n - k, k), ⟨mem_twoRowPartitions.2 (by omega), rfl⟩, ?_⟩
  rintro ⟨a, b⟩ ⟨hp, rfl⟩
  have := mem_twoRowPartitions.1 hp
  simp only at this ⊢
  ext
  all_goals simp only
  all_goals omega

example : (twoRowPartitions 5).card = 3 := by decide +kernel

end QOU.FeynmanEigenbasis
