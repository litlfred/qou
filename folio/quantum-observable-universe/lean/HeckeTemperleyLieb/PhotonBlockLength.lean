import HeckeTemperleyLieb.HeckeRegularRep
import Mathlib.Tactic.Ring

/-!
# The block length of a permutation

A *block* is a simple transposition `s_i` or an increasing pair `s_i s_{i+1}`. Multiplying
`w` on the right by a block moves exactly one value to the right, past one or two values.
For a value `v` let `rightInv w v` be the number of larger values that stand before `v` in
`w(0), w(1), …`. One block raises `rightInv` only at the value it moves, and there by at most
`2`. So

  `blockLen w = Σ_v ⌈rightInv w v / 2⌉`

grows by at most `1` per block (`blockLen_mul_le`, `blockLen_mul_mul_le`). It vanishes at the
identity, and at the reversal it is `Σ_{r ≤ n} ⌈r/2⌉` (`blockLen_rev_eq_sum`). Conversely every
`w ≠ 1` ends in a block that lowers `blockLen` by at least `1` (`exists_block`), so `blockLen w`
is the least number of blocks whose product is `w`.

Pure combinatorics of `S_{n+1}`; no ring.
-/

set_option autoImplicit false

namespace QOU.BlockLength

open Equiv QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset

variable {n : ℕ}

/-- The number of larger values that stand before the value `v`. -/
def rightInv (w : Perm (Fin (n + 1))) (v : Fin (n + 1)) : ℕ :=
  (Finset.univ.filter fun y => v < y ∧ w.symm y < w.symm v).card

/-- `Σ_v ⌈rightInv w v / 2⌉`. -/
def blockLen (w : Perm (Fin (n + 1))) : ℕ := ∑ v, (rightInv w v + 1) / 2

theorem blockLen_one : blockLen (1 : Perm (Fin (n + 1))) = 0 := by
  refine Finset.sum_eq_zero fun v _ => ?_
  have : rightInv (1 : Perm (Fin (n + 1))) v = 0 := by
    refine Finset.card_eq_zero.mpr (Finset.filter_eq_empty_iff.mpr ?_)
    rintro y - ⟨h1, h2⟩
    exact absurd h1 (not_lt.mpr h2.le)
  simp [this]

theorem adjT_lt {i : Fin n} {a b : Fin (n + 1)} (h : adjT i a < adjT i b) :
    a < b ∨ (a = i.succ ∧ b = i.castSucc) := by
  by_cases ha : a = i.castSucc
  · subst ha
    left
    by_cases hb : b = i.succ
    · subst hb; exact (Fin.castSucc_lt_succ (i := i))
    · by_cases hb' : b = i.castSucc
      · subst hb'; exact absurd h (lt_irrefl _)
      · simp only [adjT, swap_apply_left, swap_apply_of_ne_of_ne hb' hb] at h
        exact lt_trans (Fin.castSucc_lt_succ (i := i)) h
  · by_cases ha' : a = i.succ
    · subst ha'
      by_cases hb' : b = i.castSucc
      · exact Or.inr ⟨rfl, hb'⟩
      · left
        by_cases hb : b = i.succ
        · subst hb; exact absurd h (lt_irrefl _)
        · simp only [adjT, swap_apply_right, swap_apply_of_ne_of_ne hb' hb] at h
          rw [Fin.lt_def] at h ⊢
          have : (b : ℕ) ≠ i + 1 := fun e => hb (Fin.ext (by simpa using e))
          simp at h ⊢; omega
    · left
      simp only [adjT, swap_apply_of_ne_of_ne ha ha'] at h
      by_cases hb' : b = i.castSucc
      · subst hb'
        rw [swap_apply_left, Fin.lt_def] at h
        have : (a : ℕ) ≠ i := fun e => ha (Fin.ext (by simpa using e))
        rw [Fin.lt_def]; simp at h ⊢; omega
      · by_cases hb : b = i.succ
        · subst hb
          rw [swap_apply_right] at h
          exact lt_trans h (Fin.castSucc_lt_succ (i := i))
        · rwa [swap_apply_of_ne_of_ne hb' hb] at h

/-- One transposition raises `rightInv` only at the value it moves to the right. -/
theorem rightInv_mul_le (w : Perm (Fin (n + 1))) (i : Fin n) (v : Fin (n + 1)) :
    rightInv (w * adjT i) v ≤ rightInv w v + if v = w i.castSucc then 1 else 0 := by
  have hs : ∀ y, (w * adjT i).symm y = adjT i (w.symm y) := fun y => by
    rw [Equiv.symm_apply_eq]; simp [adjT]
  unfold rightInv
  simp only [hs]
  split_ifs with hv
  · refine (Finset.card_le_card (t := insert (w i.succ) (Finset.univ.filter fun y =>
      v < y ∧ w.symm y < w.symm v)) ?_).trans (Finset.card_insert_le _ _)
    intro y hy
    obtain ⟨h1, h2⟩ := (Finset.mem_filter.mp hy).2
    rcases adjT_lt h2 with h | ⟨h, -⟩
    · exact Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, h⟩)
    · exact Finset.mem_insert.mpr (Or.inl ((Equiv.symm_apply_eq w).mp h))
  · rw [add_zero]
    refine Finset.card_le_card fun y hy => ?_
    obtain ⟨h1, h2⟩ := (Finset.mem_filter.mp hy).2
    rcases adjT_lt h2 with h | ⟨-, h⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, h⟩
    · exact absurd ((Equiv.symm_apply_eq w).mp h) hv

theorem blockLen_le_of {w w' : Perm (Fin (n + 1))} (x : Fin (n + 1))
    (h : ∀ v, rightInv w' v ≤ rightInv w v + if v = x then 2 else 0) :
    blockLen w' ≤ blockLen w + 1 := by
  calc blockLen w' ≤ ∑ v, ((rightInv w v + 1) / 2 + if v = x then 1 else 0) := by
        refine Finset.sum_le_sum fun v _ => ?_
        have := h v
        split_ifs at this ⊢ <;> omega
    _ = blockLen w + 1 := by
        rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ x]
        simp [blockLen]

/-- A single transposition raises `blockLen` by at most `1`. -/
theorem blockLen_mul_le (w : Perm (Fin (n + 1))) (i : Fin n) :
    blockLen (w * adjT i) ≤ blockLen w + 1 :=
  blockLen_le_of (w i.castSucc) fun v => (rightInv_mul_le w i v).trans (by split_ifs <;> omega)

/-- **An increasing pair raises `blockLen` by at most `1`**: both factors move the same
value. -/
theorem blockLen_mul_mul_le (w : Perm (Fin (n + 1))) (i j : Fin n) (hij : (j : ℕ) = i + 1) :
    blockLen (w * adjT i * adjT j) ≤ blockLen w + 1 := by
  refine blockLen_le_of (w i.castSucc) fun v => ?_
  have h1 := rightInv_mul_le w i v
  have h2 := rightInv_mul_le (w * adjT i) j v
  have hx : (w * adjT i) j.castSucc = w i.castSucc := by
    have : j.castSucc = i.succ := Fin.ext (by simp [hij])
    rw [this, Perm.mul_apply, adjT, swap_apply_right]
  rw [hx] at h2
  split_ifs at h1 h2 ⊢ <;> omega

/-- At the reversal, `blockLen` is the staircase sum. -/
theorem blockLen_rev_eq_sum :
    blockLen (Fin.revPerm : Perm (Fin (n + 1))) = ∑ r ∈ Finset.range (n + 1), (r + 1) / 2 := by
  have h : ∀ v : Fin (n + 1), rightInv Fin.revPerm v = n - v := by
    intro v
    have : (Finset.univ.filter fun y : Fin (n + 1) => v < y ∧
        (Fin.revPerm : Perm (Fin (n + 1))).symm y < (Fin.revPerm : Perm (Fin (n + 1))).symm v)
        = Finset.Ioi v := by
      ext y; simp
    rw [rightInv, this, Fin.card_Ioi]; omega
  rw [blockLen, ← Finset.sum_range_reflect, ← Fin.sum_univ_eq_sum_range
    (fun j => (n + 1 - 1 - j + 1) / 2)]
  exact Finset.sum_congr rfl fun v _ => by rw [h]; congr 1

/-! ## Lowering the block length by one block -/

/-- At a descent, a transposition lowers `rightInv` of the smaller value and raises none. -/
theorem rightInv_mul_of_gt (w : Perm (Fin (n + 1))) (i : Fin n)
    (h : w i.succ < w i.castSucc) (v : Fin (n + 1)) :
    rightInv (w * adjT i) v + (if v = w i.succ then 1 else 0) ≤ rightInv w v := by
  have hs : ∀ y, (w * adjT i).symm y = adjT i (w.symm y) := fun y => by
    rw [Equiv.symm_apply_eq]; simp [adjT]
  unfold rightInv
  simp only [hs]
  have hsub : (Finset.univ.filter fun y => v < y ∧ adjT i (w.symm y) < adjT i (w.symm v)) ⊆
      Finset.univ.filter fun y => v < y ∧ w.symm y < w.symm v := by
    intro y hy
    obtain ⟨h1, h2⟩ := (Finset.mem_filter.mp hy).2
    rcases adjT_lt h2 with h' | ⟨ha, hb⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, h'⟩
    · rw [Equiv.symm_apply_eq] at ha hb
      rw [ha, hb] at h1
      exact absurd h1 (not_lt.mpr h.le)
  split_ifs with hv
  · refine Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, fun e => ?_⟩)
    have hmem : w i.castSucc ∈ Finset.univ.filter fun y =>
        v < y ∧ w.symm y < w.symm v := by
      subst hv
      simpa using h
    rw [← e] at hmem
    obtain ⟨-, h2⟩ := (Finset.mem_filter.mp hmem).2
    subst hv
    simp only [symm_apply_apply, adjT, swap_apply_left, swap_apply_right] at h2
    exact absurd h2 (not_lt.mpr (Fin.castSucc_lt_succ (i := i)).le)
  · rw [add_zero]; exact Finset.card_le_card hsub

theorem blockLen_lt_of {w w' : Perm (Fin (n + 1))} (x : Fin (n + 1))
    (h : ∀ v, rightInv w' v ≤ rightInv w v)
    (hx : rightInv w' x + 2 ≤ rightInv w x ∨ rightInv w' x = 0 ∧ rightInv w x = 1) :
    blockLen w' + 1 ≤ blockLen w := by
  have h1 : ∀ v ∈ Finset.univ, (rightInv w' v + 1) / 2 ≤ (rightInv w v + 1) / 2 := fun v _ => by
    have := h v
    omega
  have h2 : (rightInv w' x + 1) / 2 < (rightInv w x + 1) / 2 := by omega
  exact Finset.sum_lt_sum h1 ⟨x, Finset.mem_univ _, h2⟩

theorem eq_one_of_rightInv (w : Perm (Fin (n + 1))) (h : ∀ v, rightInv w v = 0) : w = 1 := by
  have hm : StrictMono w.symm := by
    intro a b hab
    refine lt_of_le_of_ne (not_lt.mp fun hlt => ?_) (w.symm.injective.ne hab.ne)
    exact Finset.filter_eq_empty_iff.mp (Finset.card_eq_zero.mp (h a)) (Finset.mem_univ b)
      ⟨hab, hlt⟩
  have : (w.symm : Fin (n + 1) → Fin (n + 1)) = id := by
    have h2 := Subsingleton.elim (hm.orderIsoOfSurjective _ w.symm.surjective) (OrderIso.refl _)
    funext v
    exact congrArg (fun e : Fin (n + 1) ≃o Fin (n + 1) => e v) h2
  ext v
  have h3 := congrFun this (w v)
  simp only [symm_apply_apply, id_eq] at h3
  rw [← h3]; rfl

/-- Let `x` be the least value with a larger value before it, and `y > x` a value before `x`
that is not among the `c` values just before `x`; then the value `c + 1` places before `x` is
larger than `x`. -/
theorem gt_of_before {w : Perm (Fin (n + 1))} {x : Fin (n + 1)}
    (hmin : ∀ u, u < x → rightInv w u = 0) {y p : Fin (n + 1)} (hxy : x < y)
    (hy : w.symm y ≤ p) (hp : p < w.symm x) : x < w p := by
  refine lt_of_le_of_ne (not_lt.mp fun hlt => ?_) fun e => ?_
  · have hne : w.symm y ≠ p := fun e => by
      rw [← e, apply_symm_apply] at hlt; exact absurd hlt (not_lt.mpr hxy.le)
    refine Finset.filter_eq_empty_iff.mp (Finset.card_eq_zero.mp (hmin _ hlt))
      (Finset.mem_univ y) ⟨hlt.trans hxy, ?_⟩
    rw [symm_apply_apply]; exact lt_of_le_of_ne hy hne
  · rw [e, symm_apply_apply] at hp; exact lt_irrefl _ hp

/-- **Every permutation other than `1` ends in a block that lowers `blockLen`.** Either
`w = w' s_i` or `w = w' s_i s_{i+1}`, with ascents at every step. -/
theorem exists_block {w : Perm (Fin (n + 1))} (hw : w ≠ 1) :
    (∃ i : Fin n, w i.succ < w i.castSucc ∧ blockLen (w * adjT i) + 1 ≤ blockLen w) ∨
    (∃ i j : Fin n, (j : ℕ) = i + 1 ∧ w j.succ < w j.castSucc ∧
      (w * adjT j) i.succ < (w * adjT j) i.castSucc ∧
      blockLen (w * adjT j * adjT i) + 1 ≤ blockLen w) := by
  have hex : (Finset.univ.filter fun v => rightInv w v ≠ 0).Nonempty := by
    by_contra hne
    refine hw (eq_one_of_rightInv w fun v => ?_)
    by_contra hv
    exact hne ⟨v, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hv⟩⟩
  obtain ⟨x, hx, hxmin⟩ := Finset.exists_min_image _ id hex
  have hx0 : rightInv w x ≠ 0 := (Finset.mem_filter.mp hx).2
  have hmin : ∀ u, u < x → rightInv w u = 0 := fun u hu => by
    by_contra h
    exact absurd (hxmin u (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)) (not_le.mpr hu)
  obtain ⟨y, hy⟩ := Finset.card_pos.mp (Nat.pos_of_ne_zero hx0)
  obtain ⟨hxy, hyx⟩ := (Finset.mem_filter.mp hy).2
  have hyx' : (w.symm y : ℕ) < w.symm x := hyx
  have hlt := (w.symm x).isLt
  -- the place just before `x`
  let j : Fin n := ⟨w.symm x - 1, by omega⟩
  have hjs : j.succ = w.symm x := Fin.ext (by simp [j]; omega)
  have hwj : w j.succ = x := by rw [hjs, apply_symm_apply]
  have hjc : x < w j.castSucc := gt_of_before hmin hxy
    (by rw [Fin.le_def]; show (w.symm y : ℕ) ≤ w.symm x - 1; omega)
    (by rw [Fin.lt_def]; show (w.symm x : ℕ) - 1 < w.symm x; omega)
  have hd1 : w j.succ < w j.castSucc := by rw [hwj]; exact hjc
  have h1 := rightInv_mul_of_gt w j hd1
  rw [hwj] at h1
  by_cases hr : rightInv w x = 1
  · left
    refine ⟨j, hd1, blockLen_lt_of x (fun v => (Nat.le_add_right _ _).trans (h1 v)) (Or.inr ⟨?_, hr⟩)⟩
    have := h1 x
    rw [if_pos rfl] at this; omega
  · right
    -- a second larger value before `x`
    obtain ⟨z, hz, hzj⟩ := Finset.exists_mem_ne (s := Finset.univ.filter fun y =>
      x < y ∧ w.symm y < w.symm x) (by change 1 < rightInv w x; omega) (w j.castSucc)
    obtain ⟨hxz, hzx⟩ := (Finset.mem_filter.mp hz).2
    have hzx' : (w.symm z : ℕ) < w.symm x := hzx
    have hzne : (w.symm z : ℕ) ≠ w.symm x - 1 := fun e => hzj (by
      rw [← (Equiv.symm_apply_eq w)]; exact Fin.ext (by simpa [j] using e))
    let i : Fin n := ⟨w.symm x - 2, by omega⟩
    have hij : (j : ℕ) = i + 1 := by simp [i, j]; omega
    have hic : x < w i.castSucc := gt_of_before hmin hxz
      (by rw [Fin.le_def]; show (w.symm z : ℕ) ≤ w.symm x - 2; omega)
      (by rw [Fin.lt_def]; show (w.symm x : ℕ) - 2 < w.symm x; omega)
    have hisj : i.succ = j.castSucc := Fin.ext (by simp [hij])
    have hw1 : (w * adjT j) i.succ = x := by
      rw [hisj, Perm.mul_apply, adjT, swap_apply_left, hwj]
    have hw2 : (w * adjT j) i.castSucc = w i.castSucc := by
      rw [Perm.mul_apply, adjT, swap_apply_of_ne_of_ne]
      · intro e; have := congrArg Fin.val e; simp at this; omega
      · intro e; have := congrArg Fin.val e; simp at this; omega
    have hd2 : (w * adjT j) i.succ < (w * adjT j) i.castSucc := by rw [hw1, hw2]; exact hic
    have h2 := rightInv_mul_of_gt (w * adjT j) i hd2
    rw [hw1] at h2
    refine ⟨i, j, hij, hd1, hd2, blockLen_lt_of x (fun v => ?_) (Or.inl ?_)⟩
    · have a := h1 v; have b := h2 v; omega
    · have a := h1 x; have b := h2 x
      rw [if_pos rfl] at a b; omega

end QOU.BlockLength
