import MathlibExt.HadamardRecurrence
import QOU.MassTheory.ColouredJonesQHolonomic

/-!
# The coloured Jones recursion of a connected sum

Bean qou-blla. The coloured Jones sequence is multiplicative under connected sum,
`J_{K₁ # K₂}(n) = J_{K₁}(n) · J_{K₂}(n)` (cited, not proved here). `ConnectedSumAnnihilator` shows
that an annihilator of `J_{K₁}` need not annihilate the product. This file gives what does hold: if
both factors are `q`-holonomic, so is the product, and the order is at most the product of the orders
(`isQHolonomic_mul_order`).

This raises the order of the recursion. It says nothing about the volume, which is not multiplicative
data of this kind.
-/

namespace QOU.BraidsAndKnots.ConnectedSumRecurrence

open Polynomial QOU.MassTheory.ColouredJonesQHolonomic

variable {R : Type*} [CommRing R] [IsDomain R]

omit [IsDomain R] in
/-- A finite list of polynomials that are not all zero has a last nonzero one. -/
theorem exists_last (a : ℕ → R[X]) : ∀ N, (∃ i ≤ N, a i ≠ 0) →
    ∃ m ≤ N, a m ≠ 0 ∧ ∀ i, m < i → i ≤ N → a i = 0
  | 0, ⟨i, hi, h⟩ => ⟨i, hi, h, fun k hk hk' => by omega⟩
  | N + 1, ⟨i, hi, h⟩ => by
    by_cases h0 : a (N + 1) = 0
    · have hi' : i ≤ N := by
        rcases Nat.lt_or_ge N i with h' | h'
        · exact absurd (by rw [show i = N + 1 by omega]; exact h0) h
        · exact h'
      obtain ⟨m, hm, ham, hmax⟩ := exists_last a N ⟨i, hi', h⟩
      refine ⟨m, by omega, ham, fun k hk hk' => ?_⟩
      rcases Nat.lt_or_ge N k with h' | h'
      · rw [show k = N + 1 by omega]; exact h0
      · exact hmax k hk h'
    · exact ⟨N + 1, le_rfl, h0, fun k hk hk' => by omega⟩

omit [IsDomain R] in
/-- An operator can be cut at its last nonzero coefficient. -/
theorem exists_leading (P : QDiffOp R) (q : R) (J : ℕ → R) (h : P.Annihilates q J) :
    ∃ m ≤ P.order, ∃ a : ℕ → R[X], a m ≠ 0 ∧
      ∀ n, ∑ i ∈ Finset.range (m + 1), (a i).eval (q ^ n) * J (n + i) = 0 := by
  set a : ℕ → R[X] := fun i => if hi : i < P.order + 1 then P.coeff ⟨i, hi⟩ else 0 with ha
  obtain ⟨j, hj⟩ := P.nontrivial
  obtain ⟨m, hm, ham, hmax⟩ := exists_last a P.order
    ⟨j, Nat.lt_succ_iff.1 j.2, by
      show (if hi : (j : ℕ) < P.order + 1 then P.coeff ⟨j, hi⟩ else 0) ≠ 0
      rw [dif_pos j.2]; exact hj⟩
  refine ⟨m, hm, a, ham, fun n => ?_⟩
  have h1 : ∑ i ∈ Finset.range (P.order + 1), (a i).eval (q ^ n) * J (n + i) = 0 := by
    rw [Finset.sum_range, ← h n]
    simp [ha, QDiffOp.act]
    exact Finset.sum_congr rfl fun x _ => by rw [if_pos (Nat.lt_succ_iff.1 x.2)]
  rw [← h1]
  refine Finset.sum_subset (Finset.range_mono (Nat.succ_le_succ hm)) fun i hi hi' => ?_
  rw [hmax i (by simpa using hi') (by simpa [Nat.lt_succ_iff] using hi)]; simp

/-- **Connected sums.** If `J₁` and `J₂` are annihilated by nontrivial `q`-difference operators of
orders `m` and `n`, then `J₁ · J₂` is annihilated by a nontrivial one of order at most `m n`. -/
theorem isQHolonomic_mul_order {q : R} (hq : q ≠ 0) {J₁ J₂ : ℕ → R} (P₁ P₂ : QDiffOp R)
    (h₁ : P₁.Annihilates q J₁) (h₂ : P₂.Annihilates q J₂) :
    ∃ P : QDiffOp R, P.order ≤ P₁.order * P₂.order ∧
      P.Annihilates q fun n => J₁ n * J₂ n := by
  obtain ⟨m, hm, a, ha, hf⟩ := exists_leading P₁ q J₁ h₁
  obtain ⟨n, hn, b, hb, hg⟩ := exists_leading P₂ q J₂ h₂
  let φ : R[X] →+* (ℕ → R) := Pi.ringHom fun k => evalRingHom (q ^ k)
  letI : Algebra R[X] (ℕ → R) := φ.toAlgebra
  let σ : R[X] →+* R[X] := compRingHom (C q * X)
  let τ : (ℕ → R) →+* (ℕ → R) := Pi.ringHom fun k => Pi.evalRingHom (fun _ => R) (k + 1)
  have hsm : ∀ (p : R[X]) (J : ℕ → R) (k : ℕ), (p • J) k = p.eval (q ^ k) * J k := fun _ _ _ => rfl
  have hτ : ∀ (i : ℕ) (J : ℕ → R) (k : ℕ), (τ^[i] J) k = J (k + i) := by
    intro i
    induction i with
    | zero => intro J k; rfl
    | succ i ih => intro J k; rw [Function.iterate_succ_apply, ih]; exact congrArg J (by ring)
  have hσ : Function.Injective σ := by
    refine (injective_iff_map_eq_zero σ).2 fun p hp => ?_
    have hp' : p.comp (C q * X) = 0 := hp
    rcases comp_eq_zero_iff.1 hp' with h | ⟨-, h⟩
    · exact h
    · exfalso
      have := congrArg (fun r : R[X] => r.coeff 1) h
      simp [coeff_C] at this
      exact hq this
  have hcomp : ∀ p, τ (algebraMap R[X] (ℕ → R) p) = algebraMap R[X] (ℕ → R) (σ p) := by
    intro p; funext k
    change p.eval (q ^ (k + 1)) = (p.comp (C q * X)).eval (q ^ k)
    rw [eval_comp]; simp [pow_succ']
  have rel : ∀ (l : ℕ) (d : ℕ → R[X]) (J : ℕ → R),
      (∑ i ∈ Finset.range (l + 1), d i • τ^[i] J = 0) ↔
        ∀ k, ∑ i ∈ Finset.range (l + 1), (d i).eval (q ^ k) * J (k + i) = 0 := by
    intro l d J
    rw [funext_iff]
    simp only [Finset.sum_apply, hsm, hτ, Pi.zero_apply]
  obtain ⟨c, ⟨k, hk, hck⟩, hc⟩ := HadamardRecurrence.exists_recurrence_mul hσ hcomp ha
    ((rel m a J₁).2 hf) hb ((rel n b J₂).2 hg)
  have hc' := (rel (m * n) c (J₁ * J₂)).1 hc
  refine ⟨⟨P₁.order * P₂.order, Nat.mul_pos P₁.order_pos P₂.order_pos,
    fun i => if (i : ℕ) ≤ m * n then c i else 0, ?_⟩, le_rfl, fun l => ?_⟩
  · exact ⟨⟨k, Nat.lt_succ_iff.2 (hk.trans (Nat.mul_le_mul hm hn))⟩, by simpa [hk] using hck⟩
  · rw [QDiffOp.act, ← hc' l, Fin.sum_univ_eq_sum_range
      (fun i => (if i ≤ m * n then c i else 0).eval (q ^ l) * (J₁ (l + i) * J₂ (l + i)))]
    symm
    refine Finset.sum_subset_zero_on_sdiff
      (Finset.range_mono (Nat.succ_le_succ (Nat.mul_le_mul hm hn))) (fun i hi => ?_) fun i hi => ?_
    · have : ¬ i ≤ m * n := by simpa [Nat.lt_succ_iff] using (Finset.mem_sdiff.1 hi).2
      simp [this]
    · have : i ≤ m * n := by simpa [Nat.lt_succ_iff] using hi
      simp [this]

/-- The product of two `q`-holonomic sequences is `q`-holonomic. -/
theorem isQHolonomic_mul {q : R} (hq : q ≠ 0) {J₁ J₂ : ℕ → R}
    (h₁ : IsQHolonomic R q J₁) (h₂ : IsQHolonomic R q J₂) :
    IsQHolonomic R q fun n => J₁ n * J₂ n := by
  obtain ⟨P₁, h₁⟩ := h₁
  obtain ⟨P₂, h₂⟩ := h₂
  obtain ⟨P, -, h⟩ := isQHolonomic_mul_order hq P₁ P₂ h₁ h₂
  exact ⟨P, h⟩

end QOU.BraidsAndKnots.ConnectedSumRecurrence
