/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.SeifertSurface
import QOU.BraidsAndKnots.GenBraid.LinkTypes
import QOU.BraidsAndKnots.PositiveFullTwistCrossingNumber
import BraidKnotOctonion.Topology.PL.Braiding.UnrollGraded

set_option autoImplicit false

/-!
# Torus links: components, and a bound for the genus

The torus link `T(n + 1, k)` is the closure of `(σ₀ ⋯ σ_{n-1})^k`.
* `closurePerm_torus`: its permutation is the `k`-th power of the rotation of `n + 1` points.
* `card_cycleMins_rotate`: the `k`-th power of the rotation of `N` points has `gcd(N, k)` cycles.
* `components_torus`: **`T(n + 1, k)` has `gcd(n + 1, k)` components**.
* `seifertGenus_torus_le`: it bounds a connected Seifert surface of genus `g` with `2 g = n (k - 1) + 1 - gcd(n + 1, k)`; for a knot
  this is `n (k - 1) / 2`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- The Seifert genus of a type of links. -/
noncomputable def LinkClass.genus : GeomBraid.LinkClass → ℕ :=
  Quotient.lift seifertGenus fun _ _ h => seifertGenus_congr h

@[simp] lemma LinkClass.genus_mk (L : PolygonalLink ℝ (Fin 3 → ℝ)) : LinkClass.genus ⟦L⟧ = seifertGenus L := rfl

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure Equiv Equiv.Perm
open QOU.LinkCarrier (pos pos_length torusWord torusWord_length torusWord_add)

/-- The type of a closed braid, given by a word. -/
lemma braidLink_wordBraid {m : ℕ} (w : List (Fin m × Bool)) :
    braidLink m (QOU.LinkCarrier.wordBraid w) = ⟦closureLink (toBraidWord w)⟧ := by
  have hw : ∀ w : List (Fin m × Bool), QOU.LinkCarrier.wordBraid w = QuotientGroup.mk (FreeGroup.mk w) := by
    intro w
    induction w with
    | nil => rfl
    | cons l w ih =>
      obtain ⟨i, b⟩ := l
      have e : QOU.LinkCarrier.wordBraid ((i, b) :: w) = QOU.LinkCarrier.letterBraid (i, b) * QOU.LinkCarrier.wordBraid w := by
        simp [QOU.LinkCarrier.wordBraid]
      rw [e, ih]
      cases b <;> rfl
  rw [hw, braidLink_mk]

/-! ## The cycles of a power of the rotation -/

lemma finRotate_pow_card (N : ℕ) : finRotate N ^ N = 1 := by
  ext q
  rw [Unroll.finRotate_pow_val, Nat.add_mod_right, Nat.mod_eq_of_lt q.isLt]; rfl

lemma sameCycle_rotate {N k : ℕ} {r s : Fin N} (h : (finRotate N ^ k).SameCycle r s) :
    s.val % N.gcd k = r.val % N.gcd k := by
  obtain ⟨i, -, h⟩ := h.exists_pow_eq'
  rw [← h, ← pow_mul, Unroll.finRotate_pow_val, Nat.mod_mod_of_dvd _ (Nat.gcd_dvd_left N k)]
  exact (Nat.modEq_zero_iff_dvd.2 ((Nat.gcd_dvd_right N k).mul_right i)).add_left r.val

/-- **The `k`-th power of the rotation of `N` points has `gcd(N, k)` cycles.** -/
theorem card_cycleMins_rotate {N : ℕ} (hN : 0 < N) (k : ℕ) : (cycleMins (finRotate N ^ k)).card = N.gcd k := by
  have hd : 0 < N.gcd k := Nat.gcd_pos_of_pos_left _ hN
  have hdN : N.gcd k ≤ N := Nat.gcd_le_left _ hN
  have e : cycleMins (finRotate N ^ k) = (Finset.univ : Finset (Fin (N.gcd k))).map (Fin.castLEEmb hdN) := by
    ext r
    rw [mem_cycleMins, Finset.mem_map]
    constructor
    · intro h
      by_contra hr
      have hr : N.gcd k ≤ r.val := by
        by_contra hlt
        exact hr ⟨⟨r.val, by omega⟩, Finset.mem_univ _, Fin.ext rfl⟩
      -- the point `r - d` is in the same cycle
      have h1 : (finRotate N ^ N.gcd k) ⟨r.val - N.gcd k, by omega⟩ = r := Fin.ext (by
        rw [Unroll.finRotate_pow_val]; simp only
        rw [Nat.sub_add_cancel hr, Nat.mod_eq_of_lt r.isLt])
      have h2 : finRotate N ^ N.gcd k = (finRotate N ^ k) ^ Nat.gcdB N k := by
        rw [← zpow_natCast, Nat.gcd_eq_gcd_ab, zpow_add, zpow_mul, zpow_natCast, finRotate_pow_card, one_zpow, one_mul, zpow_mul,
          zpow_natCast]
      have h3 : (finRotate N ^ k).SameCycle ⟨r.val - N.gcd k, by omega⟩ r := ⟨Nat.gcdB N k, by rw [← h2, h1]⟩
      have := h _ h3.symm
      have : r.val ≤ r.val - N.gcd k := this
      omega
    · rintro ⟨x, -, rfl⟩ s hs
      have := sameCycle_rotate hs
      rw [show (Fin.castLEEmb hdN x).val = x.val from rfl, Nat.mod_eq_of_lt x.isLt] at this
      show x.val ≤ s.val
      rw [← this]; exact Nat.mod_le _ _
  rw [e, Finset.card_map, Finset.card_univ, Fintype.card_fin]

/-! ## Torus links -/

lemma closurePerm_run (n : ℕ) : closurePerm (toBraidWord (pos (List.finRange n))) = finRotate (n + 1) := by
  have key : ∀ k ≤ n, ∀ x : Fin (n + 1), (closurePerm (toBraidWord (pos ((List.finRange n).take k))) x).val =
      if x.val < k then x.val + 1 else if x.val = k then 0 else x.val := by
    intro k
    induction k with
    | zero => intro _ x; simp [pos, toBraidWord]
    | succ k ih =>
      intro hk x
      have e : toBraidWord (pos ((List.finRange n).take (k + 1))) =
          toBraidWord (pos ((List.finRange n).take k)) ++ [letter (⟨k, hk⟩, true)] := by
        rw [List.take_succ, List.getElem?_eq_getElem (by simpa using hk)]
        simp [pos, toBraidWord]
      rw [e, closurePerm_append, closurePerm_cons, closurePerm_nil, mul_one, Equiv.Perm.mul_apply, ih (by omega)]
      have h1 : loIdx (letter ((⟨k, hk⟩ : Fin n), true)).gen = ⟨k, by omega⟩ := rfl
      have h2 : hiIdx (letter ((⟨k, hk⟩ : Fin n), true)).gen = ⟨k + 1, by omega⟩ := rfl
      unfold crossingSwap
      rw [h1, h2]
      by_cases a : x.val = k
      · have : x = ⟨k, by omega⟩ := Fin.ext a
        rw [this, swap_apply_left]; simp
      by_cases b : x.val = k + 1
      · have : x = ⟨k + 1, by omega⟩ := Fin.ext b
        rw [this, swap_apply_right]; simp
      · rw [swap_apply_of_ne_of_ne (fun h => a (congrArg Fin.val h)) (fun h => b (congrArg Fin.val h))]
        split_ifs <;> omega
  ext x
  have h := key n le_rfl x
  rw [List.take_of_length_le (by simp)] at h
  rw [h, ← pow_one (finRotate (n + 1)), Unroll.finRotate_pow_val]
  have := x.isLt
  split_ifs with h1 h2
  · rw [Nat.mod_eq_of_lt (by omega)]
  · rw [h2, Nat.mod_self]
  · omega

lemma toBraidWord_pos_append {n : ℕ} (u v : List (Fin n)) : toBraidWord (pos (u ++ v)) = toBraidWord (pos u) ++ toBraidWord (pos v) := by
  simp [toBraidWord, pos]

/-- **The permutation of a torus link** is a power of the rotation. -/
theorem closurePerm_torus (n k : ℕ) : closurePerm (toBraidWord (pos (torusWord n k))) = finRotate (n + 1) ^ k := by
  induction k with
  | zero => simp [torusWord, pos, toBraidWord]
  | succ k ih =>
    have e : torusWord n 1 = List.finRange n := by simp [torusWord]
    rw [torusWord_add, toBraidWord_pos_append, closurePerm_append, ih, e, closurePerm_run, pow_succ]

/-- **The torus link `T(n + 1, k)` has `gcd(n + 1, k)` components.** -/
theorem components_torus (n k : ℕ) : components (toBraidWord (pos (torusWord n k))) = (n + 1).gcd k := by
  rw [components, closurePerm_torus, ← card_cycleMins_rotate (Nat.succ_pos n) k, card_cycleMins, Fintype.card_fin]

theorem card_torus (n k : ℕ) : LinkClass.card (braidLink n (QOU.LinkCarrier.wordBraid (pos (torusWord n k)))) = (n + 1).gcd k := by
  rw [braidLink_wordBraid, LinkClass.card_mk, closureLink_k_eq_components, components_torus]

/-- The number is even: `n (k - 1) + 1 - gcd(n + 1, k)` is twice the genus of the surface. -/
lemma torus_genus_eq {n k : ℕ} (hk : 0 < k) : 2 * ((n * (k - 1) + 1 - (n + 1).gcd k) / 2) + (n + 1).gcd k = n * (k - 1) + 1 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [Nat.add_sub_cancel]
  set d := (n + 1).gcd (j + 1) with hd
  have h1 : d ≤ n * j + 1 := by
    have a : d ≤ j + 1 := Nat.gcd_le_right _ (Nat.succ_pos j)
    have b : d ≤ n + 1 := Nat.gcd_le_left _ (Nat.succ_pos n)
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · omega
    · nlinarith [Nat.mul_le_mul_right j hn]
  have h2 : (n * j + 1 - d) % 2 = 0 := by
    have : 2 ∣ d ↔ 2 ∣ n + 1 ∧ 2 ∣ j + 1 := Nat.dvd_gcd_iff
    have h3 : (n * j) % 2 = (n % 2) * (j % 2) % 2 := Nat.mul_mod _ _ _
    rcases Nat.mod_two_eq_zero_or_one n with a | a <;> rcases Nat.mod_two_eq_zero_or_one j with b | b <;> rw [a, b] at h3 <;> omega
  omega

/-- **A bound for the genus of the torus link `T(n + 1, k)`**: at most `(n (k - 1) + 1 - gcd(n + 1, k)) / 2`. -/
theorem seifertGenus_torus_le {n k : ℕ} (hk : 0 < k) :
    seifertGenus (closureLink (toBraidWord (pos (torusWord n k)))) ≤ (n * (k - 1) + 1 - (n + 1).gcd k) / 2 := by
  refine seifertGenus_closureLink_le _ (Nat.succ_pos n) (fun i => ?_) ?_
  · refine ⟨letter (⟨i.val, by have := i.isLt; omega⟩, true), ?_, rfl⟩
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
    refine List.mem_map_of_mem (List.mem_map_of_mem (f := fun i => (i, true)) ?_)
    simp [torusWord]
  · rw [components_torus]
    have h := torus_genus_eq (n := n) hk
    have h2 : (toBraidWord (pos (torusWord n k))).length = k * n := by
      rw [toBraidWord, List.length_map, pos_length, torusWord_length]
    rw [h2]
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
    rw [Nat.add_sub_cancel] at h ⊢
    have e : (j + Nat.succ 0) * n = n * j + n := by rw [Nat.succ_eq_add_one, zero_add]; ring
    rw [e]
    omega

end GeomBraid

end QOU.MathlibExt.PL
