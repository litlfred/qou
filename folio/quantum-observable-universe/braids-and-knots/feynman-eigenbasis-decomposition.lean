import Mathlib.Tactic
import QOU.BraidsAndKnots.QuantumSchurWeylSl2

/-!
# Two-row partitions of `n`: the summands of `V^{⊗n}` for `U_q(sl₂)`

LaTeX label: `lem:feynman-eigenbasis-decomposition`.

What is proved, for every number of strands `n = m + 1` and over any commutative ring
(`decomposition_proved_part`):

* the module half of quantum Schur–Weyl duality, from
  `QOU.BraidsAndKnots.QuantumSchurWeylSl2`: `H_m(q)` acts on `V^{⊗n}` (`V = R²`) by an
  algebra map sending `σ_i` to `Ř` on slots `i, i+1`; this action commutes with `K`, `E`,
  `F` of `U_q(sl₂)` acting through the coproduct; each `σ_i` preserves every weight space
  `W_k`, whose basis has `C(n, k)` elements;
* the count of summands: a partition of `n` with at most two parts is a pair of row
  lengths `λ₁ ≥ λ₂ ≥ 0` with `λ₁ + λ₂ = n`, and there are exactly `⌊n/2⌋ + 1` of them,
  one for each `λ₂ = 0, …, ⌊n/2⌋`, with spin `2j = λ₁ − λ₂ = n − 2λ₂`.

The rest of the lemma, that for `q` not a root of unity each image is the full centraliser of the
other and `V^{⊗n} ≅ ⊕_{λ ⊢ n, ℓ(λ) ≤ 2} V_λ ⊗ S_λ` with `V_λ` of spin `(λ₁ − λ₂)/2`, is in
`BraidKnotOctonion.QuantumSl2NotRootOfUnity` (`quantum_schur_weyl_duality_sl2`) and
`BraidKnotOctonion.QuantumGLHighestWeight` (`mult_spin`).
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

open QOU.QuantumSchurWeylSl2 in
/-- **What the lemma's proof establishes formally**, for `n = m + 1` strands over any
commutative ring `R` with scalars `q, qi` (`qi` standing for `q⁻¹`), with `σ_i = Ř` on
slots `i, i+1` of `V^{⊗n}`: (1) the defining relations of `H_m(q)` — quadratic, braid and
far commutation; (2) every word in the `σ_i` commutes with `K`, `E`, `F` acting through
the coproduct; (3) every `σ_i` preserves every weight space `W_k`; (4) `W_k` has a basis
of `C(n, k)` words; (5) there are `⌊n/2⌋ + 1` two-row partitions of `n`. -/
theorem decomposition_proved_part {R : Type*} [CommRing R] (q qi : R) (m : ℕ) :
    (∀ (i : Fin m) (f : (Fin (m + 1) → Fin 2) → R),
      σop q qi i (σop q qi i f) = (q - qi) • σop q qi i f + (q * qi) • f) ∧
    (∀ (i : Fin m) (hi : (i : ℕ) + 1 < m) (f : (Fin (m + 1) → Fin 2) → R),
      σop q qi i (σop q qi ⟨(i : ℕ) + 1, hi⟩ (σop q qi i f))
        = σop q qi ⟨(i : ℕ) + 1, hi⟩ (σop q qi i (σop q qi ⟨(i : ℕ) + 1, hi⟩ f))) ∧
    (∀ (i j : Fin m), (j : ℕ) + 2 ≤ (i : ℕ) → ∀ f : (Fin (m + 1) → Fin 2) → R,
      σop q qi i (σop q qi j f) = σop q qi j (σop q qi i f)) ∧
    (∀ (l : List (Fin m)) (f : (Fin (m + 1) → Fin 2) → R),
      σword q qi l (Kop q qi f) = Kop q qi (σword q qi l f) ∧
      σword q qi l (Eop q qi f) = Eop q qi (σword q qi l f) ∧
      σword q qi l (Fop q qi f) = Fop q qi (σword q qi l f)) ∧
    (∀ (i : Fin m) (k : ℕ) (f : (Fin (m + 1) → Fin 2) → R),
      InWeight k f → InWeight k (σop q qi i f)) ∧
    (∀ k, (univ.filter (fun w : Fin (m + 1) → Fin 2 => weight w = k)).card
      = (m + 1).choose k) ∧
    (twoRowPartitions (m + 1)).card = (m + 1) / 2 + 1 :=
  ⟨σop_quadratic q qi, σop_braid q qi, fun i j h f => σop_comm q qi i j h f,
    σword_comm_Uq q qi,
    fun i _ _ hf => slotOp_preserves_weight q qi (Fin.castSucc_lt_succ i).ne hf,
    card_weightWords (m + 1), card_twoRowPartitions (m + 1)⟩

end QOU.FeynmanEigenbasis
