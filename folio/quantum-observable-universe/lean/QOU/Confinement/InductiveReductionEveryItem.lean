import QOU.Confinement.SeparatedSupportCount
import Mathlib.Algebra.BigOperators.Fin

/-!
# The inductive reduction of the nuclear normal form, with no hypothesis on splitting

`inductive_gb_reduction_bound` assumes that the products of basis words do not split. In the
assembly itself the supports are separated at every step: the first `k` blocks use the first `b k`
strands, the crossing joins the strands `b k - 1` and `b k`, and the new block uses the next `b`
strands. So the hypothesis always holds, and the number of basis words after `k` blocks is at most
`b! (2 b!)^(k-1)`; for blocks of three strands this is `6 * 12^(k-1)`.
-/

namespace QOU.Interactions

open Equiv Finset SeparatedSupportCount

variable {n : ℕ} {R H : Type*} [CommRing R] [Ring H]

/-- The word uses only the strands `b j, …, b j + b - 1` of the block `j`. -/
def InBlock (b j : ℕ) (w : Perm (Fin n)) : Prop :=
  ∀ i : Fin n, ¬ (b * j ≤ i ∧ (i : ℕ) < b * (j + 1)) → w i = i

/-- The cut between the blocks `k` and `k + 1`, counted from `0`. -/
def blockCut (b k : ℕ) (hb : 1 ≤ b) (hk : b * (k + 1) < n) : Cut n where
  a := ⟨b * (k + 1) - 1, by omega⟩
  b := ⟨b * (k + 1), hk⟩
  lt := by
    have : 0 < b * (k + 1) := Nat.mul_pos hb k.succ_pos
    simp only [Fin.lt_def]; omega
  adj i := by simp only [Fin.le_def]; omega

/-- The product of the blocks `M 0, …, M k` with the crossings `C 0, …, C (k - 1)` between them. -/
def assembled (B : HeckeBasis R H n) (M C : ℕ → Perm (Fin n) →₀ R) : ℕ → H
  | 0 => elt B (M 0)
  | k + 1 => assembled B M C k * elt B (C k) * elt B (M (k + 1))

/-- At most `b!` words use only the strands of one block. -/
theorem card_inBlock_le (b j : ℕ) (S : Finset (Perm (Fin n)))
    (hS : ∀ w ∈ S, InBlock b j w) : S.card ≤ b.factorial := by
  let p : Fin n → Prop := fun i => b * j ≤ i ∧ (i : ℕ) < b * (j + 1)
  have h1 : S.card ≤ Fintype.card {f : Perm (Fin n) // ∀ a, ¬ p a → f a = a} := by
    rw [← Fintype.card_coe]
    exact Fintype.card_le_of_injective (fun w => ⟨w.1, hS w.1 w.2⟩) fun x y h =>
      Subtype.ext (by have h2 := congrArg Subtype.val h; exact h2)
  rw [← Fintype.card_congr (Perm.subtypeEquivSubtypePerm p), Fintype.card_perm] at h1
  refine h1.trans (Nat.factorial_le ?_)
  have h2 : Fintype.card {a // p a} ≤ Fintype.card (Fin b) := by
    refine Fintype.card_le_of_injective (fun a => ⟨(a.1 : ℕ) - b * j, ?_⟩) fun x y h => ?_
    · have h3 := a.2.1
      have h4 := a.2.2
      rw [mul_add, mul_one] at h4
      omega
    · have hx := x.2.1
      have hy := y.2.1
      simp only [Fin.mk.injEq] at h
      exact Subtype.ext (Fin.ext (by omega))
  rwa [Fintype.card_fin] at h2

/-- **The inductive reduction, step by step.** After the blocks `0, …, k` the element is a
combination of basis words on the first `b (k + 1)` strands, and the number of words is at most the
product of the numbers of words of the factors, with equality over a ring without zero divisors. -/
theorem assembled_support {b A : ℕ} (hb : 1 ≤ b) (B : HeckeBasis R H (b * A))
    (M C : ℕ → Perm (Fin (b * A)) →₀ R) (hM : ∀ j < A, ∀ w ∈ (M j).support, InBlock b j w)
    (hC : ∀ k (hk : b * (k + 1) < b * A), ∀ x ∈ (C k).support,
      x = 1 ∨ x = (blockCut b k hb hk).s) :
    ∀ k < A, ∃ F : Perm (Fin (b * A)) →₀ R, elt B F = assembled B M C k ∧
      (∀ w ∈ F.support, ∀ i : Fin (b * A), b * (k + 1) ≤ i → w i = i) ∧
      F.support.card ≤ (∏ j ∈ range (k + 1), (M j).support.card) *
        ∏ j ∈ range k, (C j).support.card ∧
      (NoZeroDivisors R → F.support.card = (∏ j ∈ range (k + 1), (M j).support.card) *
        ∏ j ∈ range k, (C j).support.card)
  | 0, h => ⟨M 0, rfl, fun w hw i hi => hM 0 h w hw i (by rw [zero_add] at *; omega),
      by simp, fun _ => by simp⟩
  | k + 1, h => by
    obtain ⟨F, hF, hL, hle, heq⟩ := assembled_support hb B M C hM hC k (by omega)
    have hk : b * (k + 1) < b * A := Nat.mul_lt_mul_of_pos_left h hb
    have hbk : b * (k + 1 + 1) = b * (k + 1) + b := by ring
    have hs : Separated (blockCut b k hb hk) F (C k) (M (k + 1)) := by
      refine ⟨fun u hu i hi => hL u hu i hi, hC k hk, fun v hv i hi => ?_⟩
      refine hM (k + 1) h v hv i fun hc => ?_
      have h1 : (i : ℕ) ≤ b * (k + 1) - 1 := hi
      have h2 : 0 < b * (k + 1) := Nat.mul_pos hb k.succ_pos
      omega
    refine ⟨prod3 F (C k) (M (k + 1)), ?_, fun w hw i hi => ?_, ?_, fun hR => ?_⟩
    · rw [assembled, ← hF, elt_mul_elt_mul_elt _ B hs]
    · obtain ⟨⟨u, x, v⟩, hp, rfl⟩ := Finset.mem_image.1 (support_subset_image _ _ _ hw)
      simp only [mem_product] at hp
      have h2 : 0 < b * (k + 1) := Nat.mul_pos hb k.succ_pos
      have hv : v i = i := hM (k + 1) h v hp.2.2 i (by omega)
      have hx : x i = i := by
        rcases hC k hk x hp.2.1 with rfl | rfl
        · rfl
        · refine Equiv.swap_apply_of_ne_of_ne (fun e => ?_) fun e => ?_ <;>
          · have := congrArg Fin.val e
            simp only [blockCut] at this
            omega
      have hu : u i = i := hL u hp.1 i (by omega)
      simp only [word, Perm.mul_apply, hv, hx, hu]
    · rw [prod_range_succ _ (k + 1),
        prod_range_succ (fun j => (C j).support.card) k]
      calc _ ≤ F.support.card * (C k).support.card * (M (k + 1)).support.card :=
            card_support_le _ _ _
        _ ≤ ((∏ j ∈ range (k + 1), (M j).support.card) * ∏ j ∈ range k, (C j).support.card)
              * (C k).support.card * (M (k + 1)).support.card := by gcongr
        _ = _ := by ring
    · haveI := hR
      rw [card_support_eq _ hs, heq hR, prod_range_succ _ (k + 1),
        prod_range_succ (fun j => (C j).support.card) k]
      ring

/-- **Inductive reduction of the nuclear normal form, every item.** Let `H` have a standard basis on
`b A` strands, let `M j` be a block element on the strands of the block `j`, and let `C k` be a
combination of `1` and the crossing that joins the blocks `k` and `k + 1`. After `k + 1` blocks the
product has unique coefficients in the standard basis, the words use the first `b (k + 1)` strands
only, and there are at most `min (b! (2 b!)^k) ((b A)!)` of them. The number is at most the product
of the numbers of words of the factors, and equal to it over a ring without zero divisors. For
`b = 3` the bound is `6 * 12^k`. -/
theorem inductive_gb_reduction_every_item :
    (∀ {R : Type*} {H : Type*} [CommRing R] [Ring H] {b A : ℕ} (hb : 1 ≤ b)
      (B : HeckeBasis R H (b * A)) (M C : ℕ → Perm (Fin (b * A)) →₀ R),
      (∀ j < A, ∀ w ∈ (M j).support, InBlock b j w) →
      (∀ k (hk : b * (k + 1) < b * A), ∀ x ∈ (C k).support,
        x = 1 ∨ x = (blockCut b k hb hk).s) →
      ∀ k < A, ∃ F : Perm (Fin (b * A)) →₀ R, elt B F = assembled B M C k ∧
        (∀ F', elt B F' = assembled B M C k → F' = F) ∧
        (∀ w ∈ F.support, ∀ i : Fin (b * A), b * (k + 1) ≤ i → w i = i) ∧
        F.support.card ≤ min (b.factorial * (2 * b.factorial) ^ k) (b * A).factorial ∧
        F.support.card ≤ (∏ j ∈ range (k + 1), (M j).support.card) *
          ∏ j ∈ range k, (C j).support.card ∧
        (NoZeroDivisors R → F.support.card = (∏ j ∈ range (k + 1), (M j).support.card) *
          ∏ j ∈ range k, (C j).support.card)) ∧
    ∀ k : ℕ, Nat.factorial 3 * (2 * Nat.factorial 3) ^ k = 6 * 12 ^ k := by
  refine ⟨fun {R H _ _ b A} hb B M C hM hC k hk => ?_, fun k => rfl⟩
  obtain ⟨F, hF, hL, hle, heq⟩ := assembled_support hb B M C hM hC k hk
  refine ⟨F, hF, fun F' h => elt_injective B (h.trans hF.symm), hL, le_min ?_ ?_, hle, heq⟩
  · refine hle.trans ?_
    calc _ ≤ (∏ _j ∈ range (k + 1), b.factorial) * ∏ _j ∈ range k, 2 := by
          refine Nat.mul_le_mul (prod_le_prod' fun j hj => ?_) (prod_le_prod' fun j hj => ?_)
          · exact card_inBlock_le b j _ (hM j (by have := mem_range.1 hj; omega))
          · have hj' : b * (j + 1) < b * A :=
              Nat.mul_lt_mul_of_pos_left (by have := mem_range.1 hj; omega) hb
            calc _ ≤ ({1, (blockCut b j hb hj').s} : Finset (Perm (Fin (b * A)))).card :=
                  card_le_card fun x hx => by simpa using hC j hj' x hx
              _ ≤ 2 := card_le_two
      _ = _ := by rw [prod_const, prod_const, card_range, card_range, pow_succ, mul_pow]; ring
  · calc F.support.card ≤ Fintype.card (Perm (Fin (b * A))) := card_le_univ _
      _ = _ := by rw [Fintype.card_perm, Fintype.card_fin]

end QOU.Interactions
