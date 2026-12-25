import MathlibExt.PimsnerPopa.Inequality

/-!
# The Pimsner–Popa constant is the best one

`MathlibExt.PimsnerPopa.condExp_ge_smul` proves `E(Z) ⪰ λ Z` when `λ Σ_k min(a_kl, n_k) s_k ≤ t_l`
for every block `l`. Here is the converse, so `(max_l Σ_k min(a_kl, n_k) s_k / t_l)⁻¹` is the best
constant.

In a block `l`, let `ξ` have ones on the diagonal of each array `X_k`, and let `Y_k = s_k X_k`. Then
`⟨ξ, y⟩ = Σ_k min(a_kl, n_k) s_k =: S` and `⟨y, E(ξ ξᵀ) y⟩ = t_l S`, so `λ S² ≤ t_l S`.

-- Ref: [pimsner-popa-1986] Theorem 6.1
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  {L K : Type*} [Fintype L] [Fintype K] [DecidableEq L] [DecidableEq K]
  {a : K → L → ℕ} {n : K → ℕ}

/-- **Pimsner–Popa, Theorem 6.1, the best constant**: if `E(Z) ⪰ λ Z` for every `Z = ξ ξᵀ` in the
large algebra, then `λ Σ_k min(a_kl, n_k) s_k ≤ t_l` for every block `l`. Take for `ξ` the arrays
with ones on the diagonal in the block `l`, and test against the same arrays scaled by `s_k`: both
sides are then multiples of `Σ_k min(a_kl, n_k) s_k`.

-- Ref: [pimsner-popa-1986] Theorem 6.1 -/
theorem le_of_condExp_ge {lam : R} {t : L → R} {s : K → R} {w : K → L → R} (ht : ∀ l, 0 < t l)
    (hs : ∀ k, 0 < s k) (hw : ∀ k l, s k * w k l = t l)
    (h : ∀ ξ y : Idx a n → R, (fun p q => ξ p * ξ q) ∈ bigAlgebra R a n →
      lam * (∑ p, ξ p * y p) ^ 2
        ≤ ∑ p, ∑ q, y p * y q * condExp w (fun p q => ξ p * ξ q) p q)
    (l : L) : lam * ∑ k, ((min (a k l) (n k) : ℕ) : R) * s k ≤ t l := by
  set S := ∑ k, ((min (a k l) (n k) : ℕ) : R) * s k with hS
  let ξ : Idx a n → R := fun p =>
    if p.big = l then (if p.2.1.2.val = p.2.2.val then 1 else 0) else 0
  let y : Idx a n → R := fun p => ξ p * s p.1
  have hξ : (fun p q => ξ p * ξ q) ∈ bigAlgebra R a n := fun p q hpq => by
    by_cases hp : p.big = l
    · have hq : q.big ≠ l := fun hq => hpq (hp.trans hq.symm)
      simp [ξ, hq]
    · simp [ξ, hp]
  have h1 : ∑ p, ξ p * y p = S := by
    rw [sum_big _ l fun p hp => by simp [ξ, hp]]
    refine sum_congr rfl fun k _ => ?_
    rw [← sum_diag, sum_mul]
    refine sum_congr rfl fun i _ => ?_
    rw [sum_mul]
    refine sum_congr rfl fun x _ => ?_
    simp only [ξ, y, Idx.big, if_true]
    split_ifs <;> ring
  have hin : ∀ k (i j : Fin (a k l)), (∑ x, ξ ⟨k, ⟨l, j⟩, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2
      = if i = j then (∑ x : Fin (n k), if i.val = x.val then (1 : R) else 0) * s k ^ 2 else 0 := by
    intro k i j
    simp only [ξ, y, Idx.big, if_true]
    split_ifs with hij
    · subst hij
      by_cases hi : i.val < n k
      · rw [Fintype.sum_eq_single ⟨i.val, hi⟩ fun x hx => by
            rw [if_neg fun h => hx (Fin.ext h.symm), zero_mul],
          Fintype.sum_eq_single ⟨i.val, hi⟩ fun x hx => if_neg fun h => hx (Fin.ext h.symm)]
        simp
      · have : ∀ x : Fin (n k), i.val ≠ x.val := fun x h => hi (h ▸ x.isLt)
        simp [this]
    · rw [sum_eq_zero, zero_pow two_ne_zero]
      intro x _
      by_cases hj : j.val = x.val
      · rw [if_neg fun hi : i.val = x.val => hij (Fin.ext (hi.trans hj.symm))]; ring
      · rw [if_neg hj]; ring
  have h2 : ∑ p, ∑ q, y p * y q * condExp w (fun p q => ξ p * ξ q) p q
      = t l * S := by
    rw [quadForm_condExp, hS, mul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [Fintype.sum_sigma, Fintype.sum_eq_single l]
    · have : ∀ i : Fin (a k l), ∑ v : Σ l : L, Fin (a k l),
          w k v.1 * (∑ x, ξ ⟨k, v, x⟩ * y ⟨k, ⟨l, i⟩, x⟩) ^ 2
          = t l * s k * ∑ x : Fin (n k), (if i.val = x.val then (1 : R) else 0) := fun i => by
        rw [Fintype.sum_sigma, Fintype.sum_eq_single l]
        · simp only [hin, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]
          linear_combination
            (s k * ∑ x : Fin (n k), (if i.val = x.val then (1 : R) else 0)) * hw k l
        · intro l' hl
          refine sum_eq_zero fun j _ => ?_
          simp [ξ, Idx.big, hl]
      simp only [this, ← mul_sum, sum_diag]
      ring
    · intro l' hl
      refine sum_eq_zero fun i _ => sum_eq_zero fun v _ => ?_
      simp [ξ, y, Idx.big, hl]
  have h3 := h ξ y hξ
  rw [h1, h2] at h3
  have hS0 : 0 ≤ S := sum_nonneg fun k _ => mul_nonneg (Nat.cast_nonneg _) (hs k).le
  rcases hS0.eq_or_lt with h0 | h0
  · rw [← h0, mul_zero]; exact (ht l).le
  · have : lam * S * S ≤ t l * S := by linarith [h3, sq S]
    exact le_of_mul_le_mul_right this h0

end MathlibExt.PimsnerPopa
