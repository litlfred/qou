import BraidKnotOctonion.MatrixWeights
import Mathlib.Order.PiLex

/-!
# Highest-weight vectors in the polynomials with given row degrees

Let `f ≠ 0` be a polynomial in the entries of a square matrix, of degree `ν_p` in the row `p`, killed by the raising operators
`Σ_p x_{pa} ∂_{pb}`, `a < b`, of the columns.

**`exists_leading`**: some monomial of `f` is `∏ x_{pp}^{ν_p}`, or has column degrees greater than `ν` in the lexicographic order.

*Proof.* Take a monomial `M` of `f` whose diagonal exponents `(M_{00}, M_{11}, …)` are greatest in the lexicographic order. The row `p` of `M` has entries
only in the columns `a ≤ p`: otherwise the raising operator from a column `b > p` to the column `p` carries `M` to a monomial that no other
monomial of `f` reaches (`triangular`). So the degree of the column `0` is at least `ν_0`, with equality only if `x_{00}` is its only entry, and
so on (`leading_or_lt`). ∎

Base ring: commutative domains in which positive integers are not zero.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.BraidsAndKnots.CasimirFlatness

variable {R : Type*} [CommRing R] {m n : ℕ}

/-- If `E_{i,i+1}` kills `f` for every `i`, so does `E_{a,b}` for all `a < b`. -/
theorem raise_all {V : Type*} [AddCommGroup V] [Module R V] {x : Fin (m + 1) → Fin (m + 1) → Module.End R V} (hx : GLRelations x) {f : V}
    (h : ∀ i : Fin m, x i.castSucc i.succ f = 0) (a b : Fin (m + 1)) (hab : a < b) : x a b f = 0 := by
  obtain ⟨b, hb⟩ := b
  induction b with
  | zero => exact absurd hab (Fin.not_lt_zero a)
  | succ b ih =>
    let i : Fin m := ⟨b, by omega⟩
    have hs : (⟨b + 1, hb⟩ : Fin (m + 1)) = i.succ := rfl
    rcases (Nat.lt_succ_iff.1 hab).eq_or_lt with h1 | h1
    · have ha : a = i.castSucc := Fin.ext h1
      rw [hs, ha]; exact h i
    · have h2 := ih (by omega) h1
      have h3 := LinearMap.congr_fun (hx a i.castSucc i.castSucc i.succ) f
      rw [if_pos rfl, if_neg fun e => absurd (congrArg Fin.val e) (by simp [i]; omega), sub_zero, LinearMap.sub_apply, Module.End.mul_apply,
        Module.End.mul_apply, h i, map_zero, show x a i.castSucc f = 0 from h2, map_zero, sub_zero] at h3
      exact h3.symm

/-- A monomial of `f` that alone reaches its image under the raising operator. -/
theorem mE_coeff {f : MFock R m n} {M : Exps m n} {p b : Fin (m + 1)} {r : Fin (n + 1)} (hr : M b r ≠ 0)
    (h : ∀ N, f N ≠ 0 → ∀ l, l ≠ r → N b l ≠ 0 → inc l p (dec l b N) ≠ inc r p (dec r b M)) :
    mE R m n p b f (inc r p (dec r b M)) = f M * (M b r : R) := by
  have h0 : ∀ N l, f N ≠ 0 → (N b l : R) * (Finsupp.single (inc l p (dec l b N)) (1 : R)) (inc r p (dec r b M)) =
      if N = M ∧ l = r then (M b r : R) else 0 := fun N l hN => by
    by_cases h1 : N b l = 0
    · rw [h1, Nat.cast_zero, zero_mul, if_neg]; rintro ⟨rfl, rfl⟩; exact hr h1
    by_cases h2 : l = r
    · subst h2
      by_cases h3 : N = M
      · subst h3; rw [if_pos ⟨rfl, rfl⟩, Finsupp.single_eq_same, mul_one]
      · rw [if_neg fun h => h3 h.1, Finsupp.single_apply, if_neg, mul_zero]
        intro e
        refine h3 ?_
        have e1 : ∀ N' : Exps m n, dec l p (inc l p N') = N' := fun N' => funext fun b => funext fun l => by
          simp only [dec, inc]; split_ifs <;> omega
        have e2 := congrArg (dec l p) e
        rw [e1, e1] at e2
        rw [← inc_dec_self h1, e2, inc_dec_self hr]
    · rw [if_neg fun h => h2 h.2, Finsupp.single_apply, if_neg (h N hN l h2 h1), mul_zero]
  conv_lhs => rw [← Finsupp.sum_single f, Finsupp.sum, map_sum, Finsupp.finset_sum_apply]
  have h1 : ∀ N ∈ f.support, (mE R m n p b (Finsupp.single N (f N))) (inc r p (dec r b M)) = if N = M then f M * (M b r : R) else 0 := fun N hN => by
    rw [← mul_one (f N), ← smul_eq_mul, ← Finsupp.smul_single, map_smul, mE_mon, Finsupp.smul_apply, Finsupp.finset_sum_apply, smul_eq_mul]
    have h2 := Finset.sum_congr (s₁ := Finset.univ) rfl fun l _ => h0 N l (Finsupp.mem_support_iff.1 hN)
    refine (congrArg (f N * ·) h2).trans ?_
    by_cases h3 : N = M
    · subst h3; simp
    · simp [h3]
  rw [Finset.sum_congr rfl h1, Finset.sum_ite_eq']
  split_ifs with h2
  · rfl
  · rw [Finsupp.notMem_support_iff.1 h2, zero_mul]

variable [IsDomain R] [CharZero R]

/-- The diagonal exponents. -/
def dg (M : Exps m m) : Fin (m + 1) → ℕ := fun i => M i i

/-- The row `p` of the leading monomial has no entry in the columns after `p`. -/
theorem triangular {f : MFock R m m} (hE : ∀ i : Fin m, mE R m m i.castSucc i.succ f = 0) {M : Exps m m} (hM : f M ≠ 0)
    (hmax : ∀ N, f N ≠ 0 → toLex (dg N) ≤ toLex (dg M)) (p : Fin (m + 1)) : ∀ b, p < b → M b p = 0 := by
  induction p using WellFoundedLT.induction with
  | _ p ih =>
    intro b hb
    by_contra h
    have h1 := mE_coeff (f := f) (M := M) (p := p) (b := b) (r := p) h fun N hN l hl hNl e => ?_
    · rw [raise_all mE_relations hE p b hb] at h1
      exact mul_ne_zero hM (Nat.cast_ne_zero.2 h) h1.symm
    have e1 := fun c r => congrFun (congrFun e c) r
    simp only [inc, dec] at e1
    -- the entry `(p, l)` of the image is positive, so `l > p`
    have h2 : p < l := by
      rcases lt_trichotomy l p with h3 | h3 | h3
      · have h4 := e1 p l
        simp only [hl, hb.ne, ih l h3 p h3, and_self, and_false, false_and, if_true, if_false] at h4
        omega
      · exact absurd h3 hl
      · exact h3
    have h3 : dg N p = dg M p + 1 := by
      have h4 := e1 p p
      rw [if_neg fun e => hl e.2.symm, if_neg fun e => hl e.2.symm, if_pos ⟨rfl, rfl⟩, if_neg fun e => hb.ne e.1] at h4
      exact h4
    refine absurd (hmax N hN) (not_le.2 ⟨p, fun j hj => ?_, by change dg M p < dg N p; omega⟩)
    have h4 := e1 j j
    rw [if_neg fun e => hj.ne e.1, if_neg fun e => (hj.trans hb).ne e.1, if_neg fun e => hj.ne e.1, if_neg fun e => (hj.trans hb).ne e.1] at h4
    exact h4.symm

/-- The monomial `∏ x_{pp}^{ν_p}`. -/
def dgM (ν : Fin (m + 1) → ℕ) : Exps m m := fun a p => if a = p then ν p else 0

theorem leading_or_lt {ν : Fin (m + 1) → ℕ} {M : Exps m m} (hν : M ∈ rowSet m ν) (hM : ∀ p b, p < b → M b p = 0) :
    M = dgM ν ∨ toLex ν < toLex (cdeg M) := by
  have h1 : ∀ i, (∀ j < i, ∀ l, l ≠ j → M j l = 0) → M i i = ν i := fun i h => by
    rw [← hν i, Finset.sum_eq_single i (fun a _ ha => ?_) fun h => absurd (Finset.mem_univ _) h]
    rcases lt_or_gt_of_ne ha with h2 | h2
    · exact h a h2 i h2.ne'
    · exact hM i a h2
  have h2 : ∀ i, (∀ j ≤ i, cdeg M j = ν j) → ∀ l, l ≠ i → M i l = 0 := fun i => by
    induction i using WellFoundedLT.induction with
    | _ i ih =>
      intro h l hl
      have h3 := h1 i fun j hj => ih j hj fun j' hj' => h j' (hj'.trans hj.le)
      have h4 := h i le_rfl
      rw [cdeg, ← Finset.add_sum_erase _ _ (Finset.mem_univ i), h3] at h4
      exact Finset.sum_eq_zero_iff.1 (by omega : ∑ x ∈ Finset.univ.erase i, M i x = 0) l (Finset.mem_erase.2 ⟨hl, Finset.mem_univ _⟩)
  rcases lt_trichotomy (toLex ν) (toLex (cdeg M)) with h | h | h
  · exact Or.inr h
  · left
    have h3 : cdeg M = ν := (toLex.injective h).symm
    have h4 := fun i => h2 i fun j _ => congrFun h3 j
    funext a p
    by_cases h5 : a = p
    · subst h5; rw [h1 a fun j _ => h4 j, dgM, if_pos rfl]
    · rw [h4 a p (Ne.symm h5), dgM, if_neg h5]
  · obtain ⟨i, h3, h4⟩ := h
    have h5 := h1 i fun j hj => h2 j fun j' hj' => h3 j' (hj'.trans_lt hj)
    exact absurd (Finset.single_le_sum (f := M i) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)) (not_le.2 (by rw [h5]; exact h4))

/-- **The leading monomial of a highest-weight vector.** -/
theorem exists_leading {ν : Fin (m + 1) → ℕ} {f : MFock R m m} (hf : f ∈ rows R m ν) (h0 : f ≠ 0)
    (hE : ∀ i : Fin m, mE R m m i.castSucc i.succ f = 0) : ∃ M, f M ≠ 0 ∧ M ∈ rowSet m ν ∧ (M = dgM ν ∨ toLex ν < toLex (cdeg M)) := by
  obtain ⟨M, hM, hmax⟩ := f.support.exists_max_image (fun M => toLex (dg M)) (Finsupp.support_nonempty_iff.2 h0)
  have hMf := Finsupp.mem_support_iff.1 hM
  exact ⟨M, hMf, hf hM, leading_or_lt (hf hM) (triangular hE hMf fun N hN => hmax N (Finsupp.mem_support_iff.2 hN))⟩

end QOU.SchurWeyl.MatrixFock
