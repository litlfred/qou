import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic

/-!
# A layered word whose cell is stable under all letters

Let `P₀, P₁, …` be subsets of a monoid with the relations `PᵢPⱼ = PⱼPᵢ` for `|i - j| ≥ 2`,
`PᵢPᵢ ⊆ Pᵢ`, `PᵢPᵢ₊₁Pᵢ = Pᵢ₊₁PᵢPᵢ₊₁`, and let `B` be a subset of a set on which the monoid acts, with
`P₀ B ⊆ B` and `PⱼPᵢ B ⊆ Pᵢ B` for odd `i` and `j = i ± 1`. Then the set

`(P_ℓ ⋯ P_{2ℓ-1}) (P_{ℓ-1} ⋯ P_{2ℓ-3}) ⋯ (P₁) B`

is mapped to itself by `P₀, …, P_{2ℓ}` (`smul_word_subset`).
-/

namespace MathlibExt.Electrical.LayeredWords

open scoped Pointwise

variable {G Ω : Type*} [Monoid G] [MulAction G Ω] (P : ℕ → Set G)

/-- `P_d P_{d+1} ⋯`, with `q` factors. -/
def seg : ℕ → ℕ → Set G
  | _, 0 => 1
  | d, q + 1 => P d * seg (d + 1) q

/-- The layers `ℓ, …, 1`. -/
def layers : ℕ → Set G
  | 0 => 1
  | l + 1 => seg P (l + 1) (l + 1) * layers l

/-- The relations between the letters `0, …, m - 1`. -/
structure IsBraid (m : ℕ) : Prop where
  comm : ∀ i j, i + 2 ≤ j → j < m → P i * P j = P j * P i
  idem : ∀ i, i < m → P i * P i ⊆ P i
  braid : ∀ i, i + 1 < m → P i * P (i + 1) * P i = P (i + 1) * P i * P (i + 1)

variable {P} {m : ℕ}

theorem seg_succ_right : ∀ (q d : ℕ), seg P d (q + 1) = seg P d q * P (d + q)
  | 0, d => by rw [seg, seg, seg, mul_one, one_mul]; rfl
  | q + 1, d => by
    rw [seg, seg_succ_right q (d + 1), seg, mul_assoc, show d + 1 + q = d + (q + 1) by omega]

theorem IsBraid.comm' (h : IsBraid P m) {i j : ℕ} (hi : i < m) (hj : j < m)
    (hij : i + 2 ≤ j ∨ j + 2 ≤ i) : P i * P j = P j * P i :=
  hij.elim (fun h1 => h.comm i j h1 hj) fun h1 => (h.comm j i h1 hi).symm

theorem IsBraid.mul_seg (h : IsBraid P m) {i : ℕ} (hi : i < m) : ∀ (q d : ℕ), d + q ≤ m →
    (i + 2 ≤ d ∨ d + q + 1 ≤ i) → P i * seg P d q = seg P d q * P i
  | 0, _, _, _ => by rw [seg, mul_one, one_mul]
  | q + 1, d, h1, h2 => by
    rw [seg, ← mul_assoc, h.comm' hi (by omega) (by omega), mul_assoc,
      h.mul_seg hi q (d + 1) (by omega) (by omega), mul_assoc]

/-- A letter passes a segment and is lowered by one. -/
theorem IsBraid.mul_seg_shift (h : IsBraid P m) {i : ℕ} : ∀ (q d : ℕ), d + q ≤ m → d ≤ i →
    i + 1 < d + q → P (i + 1) * seg P d q = seg P d q * P i
  | 0, _, _, _, _ => by omega
  | 1, _, _, _, _ => by omega
  | q + 2, d, h1, h2, h3 => by
    rcases Nat.eq_or_lt_of_le h2 with rfl | h2
    · rw [seg, seg, ← mul_assoc, ← mul_assoc, ← h.braid d (by omega), mul_assoc (P d * P (d + 1)),
        h.mul_seg (by omega) q (d + 1 + 1) (by omega) (by omega)]
      simp only [mul_assoc]
    · rw [seg, ← mul_assoc, h.comm' (by omega) (by omega) (by omega), mul_assoc,
        h.mul_seg_shift (q + 1) (d + 1) (by omega) (by omega) (by omega), mul_assoc]

theorem IsBraid.seg_mul_seg (h : IsBraid P m) {d q : ℕ} (h1 : d + q ≤ m) : ∀ (p i : ℕ), d ≤ i →
    i + p < d + q → seg P d q * seg P i p = seg P (i + 1) p * seg P d q
  | 0, _, _, _ => by rw [seg, seg, mul_one, one_mul]
  | p + 1, i, h2, h3 => by
    rw [seg, ← mul_assoc, ← h.mul_seg_shift q d h1 h2 (by omega), mul_assoc,
      h.seg_mul_seg h1 p (i + 1) (by omega) (by omega), ← mul_assoc, seg]

theorem IsBraid.mul_layers (h : IsBraid P m) {i : ℕ} (hi : i < m) : ∀ l, 2 * l + 1 ≤ i →
    P i * layers P l = layers P l * P i
  | 0, _ => by rw [layers, mul_one, one_mul]
  | l + 1, h1 => by
    rw [layers, ← mul_assoc, h.mul_seg hi _ _ (by omega) (Or.inr (by omega)), mul_assoc,
      h.mul_layers hi l (by omega), mul_assoc]

/-- The relations for the set `B`. -/
structure IsBase (P : ℕ → Set G) (m : ℕ) (B : Set Ω) : Prop where
  zero : P 0 • B ⊆ B
  succ : ∀ i, i % 2 = 1 → i + 1 < m → (P (i + 1) * P i) • B ⊆ P i • B
  pred : ∀ i, i % 2 = 0 → i + 1 < m → (P i * P (i + 1)) • B ⊆ P (i + 1) • B

/-- **The cell of the layered word is stable.** -/
theorem IsBraid.smul_layers_subset (h : IsBraid P m) {B : Set Ω} (hB : IsBase P m B) :
    ∀ (l i : ℕ), 2 * l < m → i ≤ 2 * l → P i • layers P l • B ⊆ layers P l • B
  | 0, i, _, hi => by
    obtain rfl : i = 0 := by omega
    rw [layers, one_smul]; exact hB.zero
  | l + 1, i, hl, hi => by
    have hsplit : seg P (l + 1) (l + 1) = seg P (l + 1) l * P (2 * l + 1) := by
      rw [seg_succ_right, show l + 1 + l = 2 * l + 1 by omega]
    have hlast : layers P (l + 1) = seg P (l + 1) l * layers P l * P (2 * l + 1) := by
      rw [layers, hsplit, mul_assoc, h.mul_layers (by omega) l le_rfl, mul_assoc]
    by_cases h1 : i + 2 ≤ l + 1
    · rw [layers, smul_smul, ← mul_assoc, h.mul_seg (by omega) _ _ (by omega) (Or.inl h1), mul_assoc,
        mul_smul, mul_smul, mul_smul]
      exact Set.smul_subset_smul_left (h.smul_layers_subset hB l i (by omega) (by omega))
    by_cases h2 : i = l
    · subst h2
      cases i with
      | zero =>
        have : layers P (0 + 1) = P 1 := by rw [layers, layers, seg, seg, mul_one, mul_one]
        rw [this, smul_smul]
        exact hB.pred 0 rfl (by omega)
      | succ l =>
        have s1 : seg P (l + 1) (l + 1 + 1 + 1)
            = seg P (l + 1) (l + 1) * (P (2 * l + 2) * P (2 * l + 2 + 1)) := by
          have e : seg P (l + 1) (l + 1 + 1) = seg P (l + 1) (l + 1) * P (2 * l + 2) := by
            rw [seg_succ_right (l + 1), show l + 1 + (l + 1) = 2 * l + 2 by omega]
          rw [seg_succ_right (l + 1 + 1), e, show l + 1 + (l + 1 + 1) = 2 * l + 2 + 1 by omega, mul_assoc]
        have s2 : P (2 * l + 2) * P (2 * l + 2 + 1) * layers P l
            = layers P l * (P (2 * l + 2) * P (2 * l + 2 + 1)) := by
          rw [mul_assoc, h.mul_layers (by omega) l (by omega), ← mul_assoc,
            h.mul_layers (by omega) l (by omega), mul_assoc]
        have e1 : P (l + 1) * layers P (l + 1 + 1)
            = seg P (l + 1 + 1) (l + 1) * seg P (l + 1) (l + 1) * layers P l
              * (P (2 * l + 2) * P (2 * l + 2 + 1)) := by
          rw [layers, layers, ← mul_assoc, ← mul_assoc,
            show P (l + 1) * seg P (l + 1 + 1) (l + 1 + 1) = seg P (l + 1) (l + 1 + 1 + 1) from rfl,
            h.seg_mul_seg (by omega) (l + 1) (l + 1) le_rfl (by omega), s1, mul_assoc, mul_assoc, s2]
          simp only [mul_assoc]
        have e2 : layers P (l + 1 + 1) = seg P (l + 1 + 1) (l + 1) * seg P (l + 1) (l + 1) * layers P l
              * P (2 * l + 2 + 1) := by
          rw [hlast, layers, ← mul_assoc]; rfl
        rw [smul_smul, e1, e2, mul_smul,
          mul_smul (seg P (l + 1 + 1) (l + 1) * seg P (l + 1) (l + 1) * layers P l) (P (2 * l + 2 + 1)) B]
        exact Set.smul_subset_smul_left (hB.pred (2 * l + 2) (by omega) (by omega))
    by_cases h3 : i = l + 1
    · subst h3
      rw [smul_smul]
      refine Set.smul_subset_smul_right ?_
      rw [layers, seg, mul_assoc (P (l + 1)) (seg P (l + 1 + 1) l), ← mul_assoc (P (l + 1)) (P (l + 1))]
      exact Set.mul_subset_mul_right (h.idem _ (by omega))
    by_cases h4 : i = 2 * l + 2
    · subst h4
      have e1 : P (2 * l + 2) * layers P (l + 1)
          = seg P (l + 1) l * layers P l * (P (2 * l + 1 + 1) * P (2 * l + 1)) := by
        rw [hlast, ← mul_assoc, ← mul_assoc, h.mul_seg (by omega) _ _ (by omega) (Or.inr (by omega)),
          mul_assoc (seg P (l + 1) l), h.mul_layers (by omega) l (by omega)]
        simp only [mul_assoc]
      rw [smul_smul, e1, hlast, mul_smul, mul_smul (seg P (l + 1) l * layers P l) (P (2 * l + 1)) B]
      exact Set.smul_subset_smul_left (hB.succ (2 * l + 1) (by omega) (by omega))
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      rw [layers, smul_smul, ← mul_assoc, h.mul_seg_shift _ _ (by omega) (by omega) (by omega),
        mul_assoc, mul_smul, mul_smul, mul_smul]
      exact Set.smul_subset_smul_left (h.smul_layers_subset hB l j (by omega) (by omega))

end MathlibExt.Electrical.LayeredWords
