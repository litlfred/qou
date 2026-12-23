import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Finset.Powerset
import MathlibExt.LieCohomology.LabelInvariants

/-!
# Orthogonal invariance in low degree implies evenness

Let `F` be a function of labellings `β → ι` with values in `M` that is invariant under the orthogonal
Lie algebra (`IsOrthogonalFun`), that is, a multilinear form of degree `|β|` on a free module with
orthonormal basis `ι`. If `|β| < |ι|`, then `F` is also invariant under the reflections
(`IsOrthogonalFun.isEvenFun`), as long as `M` has no torsion for the odd numbers up to `|β|`. The bound
is sharp: the determinant has degree `|ι|`, and it changes sign under a reflection.

For the proof, let the label `i` be used on a set `S` of odd size `k`, and let `l` be a label that is
not used. Let `a m` be the sum of the values of `F` when `m` elements of `S` get the label `l`
instead of `i`. Invariance under the rotations of the plane `(i, l)` gives
`(k - m) a m = (m + 2) a (m + 2)`, so `a (k - 1) = 0`, `a (k - 3) = 0`, and so on down to `a 0 = 0`.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset Function

variable {β ι M : Type*} [DecidableEq β] [AddCommGroup M]

/-- Pairs `(U, c)` with `c ∉ U` are pairs `(T, c)` with `c ∈ T`, through `T = U ∪ {c}`. -/
theorem sum_powersetCard_insert (S : Finset β) (m : ℕ) (H : Finset β → Finset β → M) :
    ∑ U ∈ S.powersetCard m, ∑ c ∈ S \ U, H U (insert c U) =
      ∑ T ∈ S.powersetCard (m + 1), ∑ c ∈ T, H (T.erase c) T := by
  rw [sum_sigma', sum_sigma']
  refine sum_bij' (fun x _ => ⟨insert x.2 x.1, x.2⟩) (fun x _ => ⟨x.1.erase x.2, x.2⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨U, c⟩ h
    simp only [mem_sigma, mem_powersetCard, mem_sdiff] at h ⊢
    exact ⟨⟨insert_subset h.2.1 h.1.1, by rw [card_insert_of_notMem h.2.2, h.1.2]⟩, mem_insert_self _ _⟩
  · rintro ⟨T, c⟩ h
    simp only [mem_sigma, mem_powersetCard, mem_sdiff] at h ⊢
    exact ⟨⟨(erase_subset _ _).trans h.1.1, by rw [card_erase_of_mem h.2, h.1.2]; rfl⟩, h.1.1 h.2,
      notMem_erase _ _⟩
  · rintro ⟨U, c⟩ h
    simp only [mem_sigma, mem_sdiff] at h
    simp [erase_insert h.2.2]
  · rintro ⟨T, c⟩ h
    simp only [mem_sigma] at h
    simp [insert_erase h.2]
  · rintro ⟨U, c⟩ h
    simp only [mem_sigma, mem_sdiff] at h
    simp [erase_insert h.2.2]

/-- A function of the subsets of a set of odd size with this symmetry vanishes at `∅`. -/
theorem eq_zero_of_sum_erase_eq {S : Finset β} (hS : Odd #S) {G : Finset β → M}
    (hG : ∀ T ⊆ S, ∑ c ∈ T, G (T.erase c) = ∑ c ∈ S \ T, G (insert c T))
    (hM : ∀ j : ℕ, Odd j → j ≤ #S → ∀ x : M, j • x = 0 → x = 0) : G ∅ = 0 := by
  let a : ℕ → M := fun m => ∑ T ∈ S.powersetCard m, G T
  have ha : ∀ m, (#S - m) • a m = (m + 2) • a (m + 2) := fun m => by
    have h₁ := sum_powersetCard_insert S m fun U _ => G U
    have h₂ := sum_powersetCard_insert S (m + 1) fun _ T => G T
    rw [sum_congr rfl fun T hT => hG T (mem_powersetCard.mp hT).1, h₂] at h₁
    simp only [sum_const] at h₁
    simp only [a, ← sum_nsmul]
    refine Eq.trans (sum_congr rfl fun U hU => ?_) (h₁.trans (sum_congr rfl fun T hT => ?_))
    · rw [card_sdiff_of_subset (mem_powersetCard.mp hU).1, (mem_powersetCard.mp hU).2]
    · rw [(mem_powersetCard.mp hT).2]
  have key : ∀ i, 2 * i + 1 ≤ #S → a (#S - (2 * i + 1)) = 0 := fun i => by
    induction i with
    | zero =>
      intro h
      have := ha (#S - 1)
      have h0 : a (#S - 1 + 2) = 0 := by
        simp only [a]
        rw [powersetCard_eq_empty.mpr (by omega), sum_empty]
      rwa [h0, smul_zero, Nat.sub_sub_self h, show 2 * 0 + 1 = 1 from rfl, one_nsmul] at this
    | succ i ih =>
      intro h
      have := ha (#S - (2 * (i + 1) + 1))
      rw [show #S - (2 * (i + 1) + 1) + 2 = #S - (2 * i + 1) by omega, ih (by omega), smul_zero,
        Nat.sub_sub_self h] at this
      exact hM _ ⟨i + 1, rfl⟩ h _ this
  obtain ⟨i, hi⟩ := hS
  have := key i hi.ge
  rw [hi, Nat.sub_self] at this
  simpa [a] using this

variable [Fintype β] [Fintype ι] [DecidableEq ι]

/-- **In degree less than the rank, orthogonal invariance for the Lie algebra implies invariance
under the reflections.** -/
theorem IsOrthogonalFun.isEvenFun {F : (β → ι) → M} (hF : IsOrthogonalFun F)
    (hβ : Fintype.card β < Fintype.card ι)
    (hM : ∀ j : ℕ, Odd j → j ≤ Fintype.card β → ∀ x : M, j • x = 0 → x = 0) : IsEvenFun F := by
  intro w i hi
  obtain ⟨l, hl⟩ : ∃ l, ∀ c, w c ≠ l := by
    by_contra! h
    exact hβ.not_ge (Fintype.card_le_of_surjective w h)
  have hli : l ≠ i := by
    rintro rfl
    rw [filter_eq_empty_iff.mpr fun c _ => hl c, card_empty] at hi
    exact Nat.not_odd_zero hi
  let W : Finset β → β → ι := fun T c => if c ∈ T then l else w c
  have h₀ : W ∅ = w := funext fun c => if_neg (notMem_empty c)
  rw [← h₀]
  refine eq_zero_of_sum_erase_eq (G := fun T => F (W T)) hi (fun T hT => ?_)
    fun j hj hjS => hM j hj (hjS.trans (card_le_univ _))
  have hT' : ∀ c ∈ T, w c = i := fun c hc => (mem_filter.mp (hT hc)).2
  have h₁ : ∀ c, W T c = l ↔ c ∈ T := fun c => by
    by_cases hc : c ∈ T <;> simp [W, hc, hl c]
  have h₂ : ∀ c, W T c = i ↔ c ∈ ({c | w c = i} : Finset β) \ T := fun c => by
    by_cases hc : c ∈ T <;> simp [W, hc, hli]
  have h := hF i l hli.symm (W T)
  simp only [h₁, h₂] at h
  rw [← sum_filter, ← sum_filter, filter_mem_eq_inter, filter_mem_eq_inter, univ_inter,
    univ_inter] at h
  refine Eq.trans (sum_congr rfl fun c hc => ?_) (h.trans (sum_congr rfl fun c hc => ?_))
  · refine congrArg F (funext fun x => ?_)
    rcases eq_or_ne x c with rfl | hx
    · simp [W, hT' x hc]
    · simp [W, hx]
  · refine congrArg F (funext fun x => ?_)
    rcases eq_or_ne x c with rfl | hx
    · simp [W]
    · simp [W, hx]

end LieCohomology
