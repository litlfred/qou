import BraidKnotOctonion.BrokenRimHook
import BraidKnotOctonion.RossoJonesForm

/-!
# The power sum is the signed sum of the hook Schur functions

`x₁^r + … + x_N^r = ∑_{j < r} (−1)^j s_{(r−j, 1^j)}(x)` over every commutative ring, for every number `N` of
variables (`powerSum_eq_hooks`). The left side is the character of the Adams operation `ψ^r` on the
fundamental representation, with the characters `s_λ` of the irreducible polynomial representations. So `(−1)^j`
is the coefficient of the hook `(r−j, 1^j)` in `ψ^r`, and the coefficients of all other partitions are `0`.

It is the rule for broken rim hooks at `a = b = 1` and the empty partition. There the weight of a broken
rim hook with two or more components is `0`, and the broken rim hooks that start at the empty partition are the hooks.

-- Ref: [rosso-jones1993] M. Rosso, V. Jones, *On the invariants of torus knots derived from quantum groups*,
-- J. Knot Theory Ramifications 2 (1993), 97–112.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.PowerSumHooks

open Finset QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk QOU.Mathlib.AlternantDiagram QOU.Mathlib.RSSYTSchur
open QOU.SchurWeyl.HeckeFrobenius QOU.SchurWeyl.BrokenRimHook QOU.SchurWeyl.RossoJonesForm

variable {R : Type*} [CommRing R]

theorem schur_zero_eq_one : ∀ (N : ℕ) (x : Fin N → R), schur N (fun _ => 0) x = 1
  | 0, _ => rfl
  | N + 1, x => by
    rw [schur, sum_eq_single (fun _ => 0)]
    · have h := schur_zero_eq_one N (Fin.tail x)
      simpa using h
    · exact fun k _ hk => absurd (funext fun j => Fin.ext (by have := (k j).2; simp only [Fin.val_zero]; omega)) hk
    · exact fun h => absurd (mem_univ _) h

/-- At `a = b = 1` only the powers of one variable are left. -/
theorem ramPoly_one_one {N : ℕ} (n : ℕ) (x : Fin N → R) : ramPoly 1 1 (n + 1) x = ∑ i, x i ^ (n + 1) := by
  have hs : ∀ i : Fin N, supp (Pi.single i (n + 1)) = {i} := fun i => by
    ext j
    rcases eq_or_ne j i with rfl | h
    · simp [supp]
    · simp [supp, h]
  have hinj : Function.Injective fun i : Fin N => (Pi.single i (n + 1) : Fin N → ℕ) := fun i j h => by
    by_contra hne
    have := congrFun h i
    simp only [Pi.single_eq_same, Pi.single_eq_of_ne hne] at this
    omega
  rw [ramPoly, ← sum_subset (s₁ := univ.map ⟨_, hinj⟩)]
  · rw [sum_map]
    refine sum_congr rfl fun i _ => ?_
    simp only [Function.Embedding.coeFn_mk]
    rw [hs, card_singleton, Nat.sub_self, pow_zero, one_pow, one_mul, one_mul, prod_eq_single i]
    · rw [Pi.single_eq_same]
    · exact fun j _ h => by rw [Pi.single_eq_of_ne h, pow_zero]
    · exact fun h => absurd (mem_univ i) h
  · intro κ hκ
    obtain ⟨i, -, rfl⟩ := mem_map.mp hκ
    exact mem_piAntidiag.mpr ⟨by simp, fun _ _ => mem_univ _⟩
  · intro κ hκ hn
    have h1 := (mem_piAntidiag.mp hκ).1
    have h2 : 1 < (supp κ).card := by
      by_contra hc
      obtain ⟨i, hi⟩ | h0 := (Nat.lt_or_eq_of_le (not_lt.mp hc)).symm.imp card_eq_one.mp fun h =>
        card_eq_zero.mp (Nat.lt_one_iff.mp h)
      · refine hn (mem_map.mpr ⟨i, mem_univ _, ?_⟩)
        have h3 : ∀ j, j ≠ i → κ j = 0 := fun j hj => by
          by_contra h4
          have h5 : j ∈ supp κ := mem_filter.mpr ⟨mem_univ _, h4⟩
          rw [hi] at h5
          exact hj (mem_singleton.mp h5)
        have h4 : κ i = n + 1 := by
          rw [← h1]; exact (sum_eq_single i (fun j _ hj => h3 j hj) fun h => absurd (mem_univ i) h).symm
        funext j
        simp only [Function.Embedding.coeFn_mk]
        rcases eq_or_ne j i with rfl | hj
        · rw [Pi.single_eq_same, h4]
        · rw [Pi.single_eq_of_ne hj, h3 j hj]
      · have h3 : ∑ j, κ j = 0 := sum_eq_zero fun j _ => by
          by_contra h4
          exact notMem_empty j (h0 ▸ mem_filter.mpr ⟨mem_univ _, h4⟩)
        exact absurd (h1.symm.trans h3) (Nat.succ_ne_zero n)
    rw [sub_self, zero_pow (by omega), mul_zero, zero_mul]

/-! ## The hooks -/

variable {M : ℕ}

/-- The increasing sequence of the parts of `(d + 1, 1^j)`, with `M + 1` entries. -/
def hookSeq (M j : ℕ) (d : ℤ) (i : Fin (M + 1)) : ℤ :=
  (if M ≤ (i : ℕ) + j then 1 else 0) + if (i : ℕ) = M then d else 0

theorem card_top {j : ℕ} (hj : j ≤ M) : (univ.filter fun i : Fin (M + 1) => M ≤ (i : ℕ) + j).card = j + 1 := by
  rw [← card_range (j + 1)]
  refine card_nbij' (fun i => M - (i : ℕ)) (fun k => ⟨M - k, by omega⟩) ?_ ?_ ?_ ?_
  · intro i hi
    have := (mem_filter.mp hi).2
    exact mem_range.mpr (by simp only; omega)
  · intro k hk
    have := mem_range.mp hk
    exact mem_filter.mpr ⟨mem_univ _, by simp only; omega⟩
  · intro i _
    exact Fin.ext (by have := i.2; simp only; omega)
  · intro k hk
    have := mem_range.mp hk
    simp only; omega

theorem sum_hookSeq {j : ℕ} (hj : j ≤ M) (d : ℤ) : ∑ i, hookSeq M j d i = j + 1 + d := by
  have h1 : ∑ i : Fin (M + 1), (if M ≤ (i : ℕ) + j then (1 : ℤ) else 0) = j + 1 := by
    rw [sum_boole, card_top hj]; push_cast; rfl
  have h2 : ∑ i : Fin (M + 1), (if (i : ℕ) = M then d else 0) = d := by
    rw [sum_eq_single (Fin.last M)]
    · rw [if_pos (Fin.val_last M)]
    · exact fun i _ hi => if_neg fun h => hi (Fin.ext h)
    · exact fun h => absurd (mem_univ _) h
  simp only [hookSeq, sum_add_distrib, h1, h2]

theorem hookSeq_mem {n j : ℕ} (hj : j ≤ M) (hn : j ≤ n) : hookSeq M j (n - j) ∈ hooks 0 (n + 1) := by
  refine mem_hooks.mpr ⟨fun i i' h => ?_, ⟨fun i => ?_, fun i hi => ?_⟩, ?_⟩
  · have h1 : (i : ℕ) ≤ i' := h
    have h2 := i'.2
    unfold hookSeq
    split_ifs <;> omega
  · unfold hookSeq
    simp only [Pi.zero_apply]
    split_ifs <;> omega
  · unfold hookSeq
    simp only [Pi.zero_apply]
    split_ifs <;> omega
  · simp only [Pi.zero_apply, sub_zero]
    rw [sum_hookSeq hj]; push_cast; ring

/-- The broken rim hooks that start at the empty partition are the hooks. -/
theorem exists_hookSeq {n : ℕ} {δ : Fin (M + 1) → ℤ} (h : δ ∈ hooks 0 (n + 1)) :
    ∃ j, j ≤ M ∧ j ≤ n ∧ hookSeq M j (n - j) = δ := by
  obtain ⟨hm, ⟨h0, h1⟩, hs⟩ := mem_hooks.mp h
  simp only [Pi.zero_apply, sub_zero, zero_add] at h0 h1 hs
  have hlast : 1 ≤ δ (Fin.last M) := by
    by_contra hc
    have : ∑ i, δ i ≤ 0 := sum_nonpos fun i _ => (hm (Fin.le_last i)).trans (by omega)
    push_cast at hs; omega
  have hex : ∃ m, ∃ hm : m < M + 1, 1 ≤ δ ⟨m, hm⟩ := ⟨M, Nat.lt_succ_self M, hlast⟩
  obtain ⟨m, ⟨hmM, hm1⟩, hmin⟩ : ∃ m, (∃ hm : m < M + 1, 1 ≤ δ ⟨m, hm⟩) ∧
      ∀ i, i < m → ¬ ∃ hm : i < M + 1, 1 ≤ δ ⟨i, hm⟩ :=
    ⟨_, Nat.find_spec hex, fun _ => Nat.find_min hex⟩
  have hδ : δ = hookSeq M (M - m) (δ (Fin.last M) - 1) := funext fun i => by
    have hi := i.2
    unfold hookSeq
    rcases lt_or_ge (i : ℕ) m with h2 | h2
    · have h3 : ¬ 1 ≤ δ i := fun h4 => hmin i h2 ⟨hi, h4⟩
      have h4 := h0 i
      rw [if_neg (by omega), if_neg (by omega)]; omega
    · have h3 : 1 ≤ δ i := hm1.trans (hm (show (⟨m, hmM⟩ : Fin (M + 1)) ≤ i from h2))
      rcases eq_or_ne (i : ℕ) M with h4 | h4
      · have h5 : i = Fin.last M := Fin.ext h4
        rw [if_pos (by omega), if_pos h4, h5]; ring
      · have h5 := h1 i (by omega)
        rw [if_pos (by omega), if_neg h4]; omega
  have h2 : ∑ i, δ i = ((M - m : ℕ) : ℤ) + 1 + (δ (Fin.last M) - 1) := by
    conv_lhs => rw [hδ]
    exact sum_hookSeq (Nat.sub_le _ _) _
  rw [h2] at hs
  push_cast at hs
  refine ⟨M - m, Nat.sub_le _ _, by omega, ?_⟩
  have h3 : (n : ℤ) - ((M - m : ℕ) : ℤ) = δ (Fin.last M) - 1 := by omega
  rw [h3]; exact hδ.symm

theorem weight_hookSeq {n j : ℕ} (hj : j ≤ M) (hn : j ≤ n) :
    weight (1 : R) 1 0 (hookSeq M j (n - j)) = (-1) ^ j := by
  have h1 : rows 0 (hookSeq M j (n - j)) = univ.filter fun i : Fin (M + 1) => M ≤ (i : ℕ) + j := by
    refine filter_congr fun i _ => ?_
    unfold hookSeq
    simp only [Pi.zero_apply]
    split_ifs <;> constructor <;> intro <;> omega
  have h2 : joined 0 (hookSeq M j (n - j))
      = (univ.filter fun i : Fin (M + 1) => M ≤ (i : ℕ) + j).erase (Fin.last M) := by
    ext i
    rw [mem_erase, mem_filter, joined, mem_filter]
    unfold hookSeq
    simp only [Pi.zero_apply, mem_univ, true_and, exists_prop, Fin.ext_iff, Fin.val_last, Ne]
    split_ifs <;> constructor <;> intro h <;> (try constructor) <;> omega
  have h3 : (joined 0 (hookSeq M j (n - j))).card = j := by
    rw [h2, card_erase_of_mem (mem_filter.mpr ⟨mem_univ _, by rw [Fin.val_last]; omega⟩), card_top hj]; rfl
  rw [weight, h3, h1, card_top hj, one_pow, mul_one, show j + 1 - j - 1 = 0 by omega, pow_zero, one_mul]

/-- The row lengths of a hook. -/
theorem rowLen_hookYD (a b i : ℕ) :
    (hookYD a b).rowLen i = (if i ≤ b then 1 else 0) + if i = 0 then a else 0 := by
  refine eq_of_forall_lt_iff fun k => ?_
  rw [← YoungDiagram.mem_iff_lt_rowLen, mem_hookYD]
  split_ifs <;> omega

/-- **The power sum is the signed sum of the hook Schur functions.** Over every commutative ring, for every
number `N` of variables and every `r = n + 1`, `∑ x_i^r = ∑_{j < r} (−1)^j s_{(r−j, 1^j)}(x)`. -/
theorem powerSum_eq_hooks (n N : ℕ) (x : Fin N → R) :
    ∑ i, x i ^ (n + 1) = ∑ j ∈ range (n + 1), (-1) ^ j * bsum (hookYD (n - j) j) N x := by
  rcases N with _ | M
  · rw [Fin.sum_univ_zero, sum_eq_zero fun j _ => by
      rw [bsum_eq_ite, if_neg (by rw [rowLen_hookYD, if_pos (Nat.zero_le _)]; omega), mul_zero]]
  · have h := ramPoly_mul_schur (1 : R) 1 x (γ := 0) (e := 0) (fun _ => le_rfl) monotone_const n
    have h0 : schur (M + 1) (parts 0 (0 : Fin (M + 1) → ℤ)) x = 1 := schur_zero_eq_one (M + 1) x
    rw [h0, mul_one, ramPoly_one_one] at h
    rw [h, ← sum_filter_add_sum_filter_not (range (n + 1)) (· ≤ M), sum_eq_zero (s := filter (¬ · ≤ M) _), add_zero]
    · symm
      refine sum_bij (fun j _ => hookSeq M j (n - j)) (fun j hj => ?_) (fun j hj j' hj' he => ?_)
        (fun δ hδ => ?_) fun j hj => ?_
      · obtain ⟨h1, h2⟩ := mem_filter.mp hj
        exact hookSeq_mem h2 (Nat.lt_succ_iff.mp (mem_range.mp h1))
      · have h1 := congrFun he (Fin.last M)
        have h2 := mem_range.mp (mem_filter.mp hj).1
        have h3 := mem_range.mp (mem_filter.mp hj').1
        simp only [hookSeq, Fin.val_last, Nat.le_add_right, if_true] at h1
        omega
      · obtain ⟨j, h1, h2, h3⟩ := exists_hookSeq hδ
        exact ⟨j, mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le h2), h1⟩, h3⟩
      · obtain ⟨h1, h2⟩ := mem_filter.mp hj
        have h3 := Nat.lt_succ_iff.mp (mem_range.mp h1)
        rw [weight_hookSeq h2 h3, bsum_eq_ite, if_pos (by rw [rowLen_hookYD, if_neg (by omega), if_neg (Nat.succ_ne_zero M)])]
        congr 2
        funext i
        have hi := i.2
        change (hookYD (n - j) j).rowLen (M + 1 - 1 - i) = (hookSeq M j (n - j) i - 0).toNat
        rw [rowLen_hookYD, hookSeq]
        split_ifs <;> omega
    · intro j hj
      have h1 := (mem_filter.mp hj).2
      rw [bsum_eq_ite, if_neg (by rw [rowLen_hookYD]; split_ifs <;> omega), mul_zero]

end QOU.SchurWeyl.PowerSumHooks
