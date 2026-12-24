-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularRefine

set_option autoImplicit false

/-!
# Cutting every sector at the same places does not change the word

Cut every sector of a generic angular closed braid at the places
`c 0 = 0 < c 1 < ⋯ < c N = 1`: sector `i` becomes the `N` sectors `N i + j`, `j < N`, from the data
`(1 - c j) • A + c j • B` to the data `(1 - c (j + 1)) • A + c (j + 1) • B`, for the data `A` at
the start and `B` at the end of sector `i`. When `Y` is injective on every new half-plane, the cut
braid is generic and reads the same word: in sector `i` the difference of the `Y` of two strands
is affine in the place, so a swap of the old sector falls in exactly one new sector, and a swap of
a new sector is one of the old sector; the strands inside the inner strand do not change before
the swap; and the sign of the swap is scaled by `c (j + 1) - c j > 0`.

## What is a DEFINITION here

* `AngRead.secAt M σ D p i t` — the data of strand `p` at the place `t` of sector `i`.
* `AngRead.cutDat M N c σ D` — the data of the cut braid.

## What is a THEOREM here

* `AngRead.generic_cutDat` — the cut braid is generic.
* `AngRead.word_cutDat` — **the cut braid reads the same word.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

/-- The data of strand `p` at the place `t` of sector `i`. -/
def secAt (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜) (p : Fin (m + 1))
    (i : ℕ) (t : 𝕜) : 𝕜 × 𝕜 :=
  (1 - t) • D p i + t • angDataNext M σ D p i

/-- **The data of the cut braid**: half-plane `N i + j` is the place `c j` of sector `i`. -/
def cutDat (M N : ℕ) (c : ℕ → 𝕜) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)
    (p : Fin (m + 1)) (k : ℕ) : 𝕜 × 𝕜 :=
  secAt M σ D p (k / N) (c (k % N))

lemma secAt_zero (p : Fin (m + 1)) (i : ℕ) : secAt M σ D p i 0 = D p i := by simp [secAt]

lemma secAt_one (p : Fin (m + 1)) (i : ℕ) : secAt M σ D p i 1 = angDataNext M σ D p i := by
  simp [secAt]

lemma secAt_fst_sub (p q : Fin (m + 1)) (i : ℕ) (t : 𝕜) :
    (secAt M σ D p i t).1 - (secAt M σ D q i t).1 =
      (1 - t) * ((D p i).1 - (D q i).1) +
        t * ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1) := by
  simp only [secAt, Prod.fst_add, Prod.smul_fst, smul_eq_mul]; ring

section cut

variable {N : ℕ} {c : ℕ → 𝕜} (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1)
  (hmono : ∀ a b, a < b → b ≤ N → c a < c b)

lemma cutDat_block (p : Fin (m + 1)) (i j : ℕ) (hj : j < N) :
    cutDat M N c σ D p (N * i + j) = secAt M σ D p i (c j) := by
  unfold cutDat
  rw [Nat.mul_add_div (by omega), Nat.div_eq_of_lt hj, Nat.add_zero, Nat.mul_add_mod,
    Nat.mod_eq_of_lt hj]

include hN hc0 hcN in
lemma cut_next (p : Fin (m + 1)) {i j : ℕ} (hi : i < M) (hj : j < N) :
    angDataNext (M * N) σ (cutDat M N c σ D) p (N * i + j) = secAt M σ D p i (c (j + 1)) := by
  unfold angDataNext
  by_cases hj1 : j + 1 < N
  · have h3 : N * i + j + 1 < M * N := by
      have := Nat.mul_le_mul_left N (show i + 1 ≤ M by omega)
      rw [Nat.mul_comm M N]; rw [Nat.mul_succ] at this; omega
    rw [if_pos h3, show N * i + j + 1 = N * i + (j + 1) by omega, cutDat_block p i _ hj1]
  · have hj2 : j + 1 = N := by omega
    rw [hj2, hcN, secAt_one]
    by_cases hi1 : i + 1 < M
    · have h3 : N * i + j + 1 < M * N := by
        have := Nat.mul_le_mul_left N (show i + 1 + 1 ≤ M by omega)
        rw [Nat.mul_comm M N]; rw [Nat.mul_succ, Nat.mul_succ] at this; omega
      rw [if_pos h3, show N * i + j + 1 = N * (i + 1) + 0 by rw [Nat.mul_succ]; omega,
        cutDat_block p _ _ (by omega), hc0, secAt_zero]
      unfold angDataNext; rw [if_pos hi1]
    · have h3 : ¬ N * i + j + 1 < M * N := by
        have : i + 1 = M := by omega
        rw [← this, Nat.mul_comm, Nat.add_mul, Nat.one_mul]; omega
      rw [if_neg h3, show 0 = N * 0 + 0 by rfl, cutDat_block _ _ _ (by omega), hc0, secAt_zero]
      unfold angDataNext; rw [if_neg hi1]

/-! ### Swaps in a cut sector -/

include hN hc0 hcN in
lemma swaps_cut (i j : ℕ) (hi : i < M) (hj : j < N) (p q : Fin (m + 1)) :
    Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q ↔
      (secAt M σ D q i (c j)).1 < (secAt M σ D p i (c j)).1 ∧
        (secAt M σ D p i (c (j + 1))).1 < (secAt M σ D q i (c (j + 1))).1 := by
  unfold Swaps; rw [cutDat_block p i j hj, cutDat_block q i j hj, cut_next hN hc0 hcN p hi hj,
    cut_next hN hc0 hcN q hi hj]

/-- An affine function positive at `a` and negative at `b > a` in `[0, 1]` is positive at `0`
and negative at `1`. -/
lemma aff_sign {f0 f1 a b : 𝕜} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1)
    (h1 : 0 < (1 - a) * f0 + a * f1) (h2 : (1 - b) * f0 + b * f1 < 0) : 0 < f0 ∧ f1 < 0 := by
  have hd : f1 < f0 := by nlinarith
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left hd.le ha]
  · nlinarith [mul_le_mul_of_nonneg_left hd.le (by linarith : (0 : 𝕜) ≤ 1 - b)]

include hN hc0 hcN hmono in
lemma swaps_of_cut {i j : ℕ} (hi : i < M) (hj : j < N) {p q : Fin (m + 1)}
    (h : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q) : Swaps M σ D i p q := by
  rw [swaps_cut hN hc0 hcN i j hi hj] at h
  have e1 := secAt_fst_sub (M := M) (σ := σ) (D := D) p q i (c j)
  have e2 := secAt_fst_sub (M := M) (σ := σ) (D := D) p q i (c (j + 1))
  have hc1 : 0 ≤ c j := by
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [hc0]
    · exact (hc0 ▸ hmono 0 j hj0 hj.le).le
  have hc2 : c (j + 1) ≤ 1 := by
    rcases eq_or_lt_of_le (show j + 1 ≤ N by omega) with e | e
    · rw [e, hcN]
    · exact (hcN ▸ hmono (j + 1) N e le_rfl).le
  obtain ⟨g1, g2⟩ := aff_sign (f0 := (D p i).1 - (D q i).1)
    (f1 := (angDataNext M σ D p i).1 - (angDataNext M σ D q i).1) hc1
    (hmono j (j + 1) (by omega) (by omega)) hc2
    (by linarith [h.1]) (by linarith [h.2])
  exact ⟨by linarith, by linarith⟩

include hc0 hcN hmono in
lemma c_mem {j : ℕ} (hj : j ≤ N) : 0 ≤ c j ∧ c j ≤ 1 := by
  constructor
  · rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [hc0]
    · exact (hc0 ▸ hmono 0 j hj0 hj).le
  · rcases eq_or_lt_of_le hj with e | e
    · rw [e, hcN]
    · exact (hcN ▸ hmono j N e le_rfl).le

variable (hcut : ∀ i, i < M → ∀ j, j < N → ∀ p q,
  (secAt M σ D p i (c j)).1 = (secAt M σ D q i (c j)).1 → p = q)

include hN hc0 hcN hcut in
/-- **A swap of an old sector is a swap of one of its new sectors.** -/
lemma exists_cut_swaps {i : ℕ} (hi : i < M) {p q : Fin (m + 1)}
    (h : Swaps M σ D i p q) : ∃ j, j < N ∧ Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q := by
  have hP : ∃ j, (secAt M σ D p i (c (j + 1))).1 < (secAt M σ D q i (c (j + 1))).1 :=
    ⟨N - 1, by rw [show N - 1 + 1 = N by omega, hcN, secAt_one, secAt_one]; exact h.2⟩
  have hle : Nat.find hP ≤ N - 1 :=
    Nat.find_min' hP (by rw [show N - 1 + 1 = N by omega, hcN, secAt_one, secAt_one]; exact h.2)
  refine ⟨Nat.find hP, by omega,
    (swaps_cut hN hc0 hcN i _ hi (by omega) p q).2 ⟨?_, Nat.find_spec hP⟩⟩
  rcases Nat.eq_zero_or_pos (Nat.find hP) with e | e
  · rw [e, hc0, secAt_zero, secAt_zero]; exact h.1
  · have hn := Nat.find_min hP (show Nat.find hP - 1 < Nat.find hP by omega)
    rw [show Nat.find hP - 1 + 1 = Nat.find hP by omega] at hn
    push_neg at hn
    rcases eq_or_lt_of_le hn with e' | e'
    · exact absurd (hcut i hi _ (by omega) _ _ e') h.ne.symm
    · exact e'

/-- An affine function decreasing from `a` to `b` is no larger at `s ≥ t`. -/
lemma aff_anti {f0 f1 t s : 𝕜} (hd : f1 < f0) (hts : t ≤ s) :
    (1 - s) * f0 + s * f1 ≤ (1 - t) * f0 + t * f1 := by nlinarith

include hN hc0 hcN hmono in
/-- **A swap falls in only one new sector.** -/
lemma cut_swaps_unique {i j j' : ℕ} (hi : i < M) (hj : j < N) (hj' : j' < N) {p q : Fin (m + 1)}
    (h : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q)
    (h' : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j') p q) : j = j' := by
  rw [swaps_cut hN hc0 hcN i _ hi hj] at h
  rw [swaps_cut hN hc0 hcN i _ hi hj'] at h'
  have e := fun t => secAt_fst_sub (M := M) (σ := σ) (D := D) p q i t
  have hs := swaps_of_cut hN hc0 hcN hmono hi hj
    ((swaps_cut hN hc0 hcN i _ hi hj p q).2 h)
  have hd : (angDataNext M σ D p i).1 - (angDataNext M σ D q i).1 < (D p i).1 - (D q i).1 := by
    linarith [hs.1, hs.2]
  have key : ∀ a b, a < b → b < N → (secAt M σ D q i (c a)).1 < (secAt M σ D p i (c a)).1 →
      (secAt M σ D p i (c (a + 1))).1 < (secAt M σ D q i (c (a + 1))).1 →
      (secAt M σ D q i (c b)).1 < (secAt M σ D p i (c b)).1 → False := by
    intro a b hab hb _ h2 h3
    have hle : c (a + 1) ≤ c b := by
      rcases eq_or_lt_of_le (show a + 1 ≤ b by omega) with e' | e'
      · rw [e']
      · exact (hmono _ _ e' hb.le).le
    have := aff_anti hd hle
    linarith [e (c (a + 1)), e (c b)]
  rcases lt_trichotomy j j' with hl | hl | hl
  · exact (key j j' hl hj' h.1 h.2 h'.1).elim
  · exact hl
  · exact (key j' j hl hj h'.1 h'.2 h.1).elim

include hN hc0 hcN hmono in
/-- **The strands inside the inner strand do not change before the swap.** -/
lemma rank_cut (hG : Generic M σ D) {i j : ℕ} (hi : i < M) (hj : j < N) {p q : Fin (m + 1)}
    (h : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q) :
    rank (cutDat M N c σ D) (N * i + j) p = rank D i p := by
  have hs := swaps_of_cut hN hc0 hcN hmono hi hj h
  rw [swaps_cut hN hc0 hcN i _ hi hj] at h
  obtain ⟨hc1, hc2⟩ := c_mem hc0 hcN hmono (j := j) hj.le
  unfold rank
  simp only [cutDat_block _ i j hj]
  congr 1; ext r
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  have e := secAt_fst_sub (M := M) (σ := σ) (D := D) p r i (c j)
  by_cases hrq : r = q
  · subst hrq
    exact ⟨fun e' => absurd e' (lt_asymm h.1), fun e' => absurd e' (lt_asymm hs.1)⟩
  by_cases hrp : r = p
  · subst hrp; simp
  rcases lt_trichotomy (D p i).1 (D r i).1 with e1 | e1 | e1
  · have hB : (angDataNext M σ D p i).1 < (angDataNext M σ D r i).1 := by
      rcases lt_trichotomy (angDataNext M σ D p i).1 (angDataNext M σ D r i).1 with f | f | f
      · exact f
      · exact absurd (hG.next_inj hi f).symm hrp
      · exact absurd (hG.one i hi _ _ _ _ hs ⟨e1, f⟩).1 (Ne.symm hrp)
    simp only [e1, iff_true]
    nlinarith [mul_le_mul_of_nonneg_left e1.le (by linarith : (0 : 𝕜) ≤ 1 - c j),
      mul_le_mul_of_nonneg_left hB.le hc1]
  · exact absurd (hG.inj i hi _ _ e1).symm hrp
  · have hB : (angDataNext M σ D r i).1 < (angDataNext M σ D p i).1 := by
      rcases lt_trichotomy (angDataNext M σ D r i).1 (angDataNext M σ D p i).1 with f | f | f
      · exact f
      · exact absurd (hG.next_inj hi f) hrp
      · exact absurd (hG.one i hi _ _ _ _ hs ⟨e1, f⟩).2 (Ne.symm hrq)
    simp only [lt_asymm e1, iff_false, not_lt]
    nlinarith [mul_le_mul_of_nonneg_left e1.le (by linarith : (0 : 𝕜) ≤ 1 - c j),
      mul_le_mul_of_nonneg_left hB.le hc1]

include hN hc0 hcN hmono in
/-- **The sign of a swap is scaled by `c (j + 1) - c j > 0`.** -/
lemma innerOver_cut {i j : ℕ} (hi : i < M) (hj : j < N) (p q : Fin (m + 1)) :
    innerOver (M * N) σ (cutDat M N c σ D) (N * i + j) p q = innerOver M σ D i p q := by
  unfold innerOver
  rw [cutDat_block p i j hj, cutDat_block q i j hj, cut_next hN hc0 hcN p hi hj,
    cut_next hN hc0 hcN q hi hj]
  apply decide_eq_decide.2
  have hv := hmono j (j + 1) (by omega) (by omega)
  have e : ∀ a b : 𝕜 × 𝕜, det2 a b = a.1 * b.2 - a.2 * b.1 := fun _ _ => rfl
  simp only [e, secAt, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  have hv' : 0 < c (j + 1) - c j := sub_pos.2 hv
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

include hN hc0 hcN hmono hcut in
/-- **The cut braid is generic.** -/
theorem generic_cutDat (hG : Generic M σ D) : Generic (M * N) σ (cutDat M N c σ D) where
  inj k hk p q e := by
    have hi : k / N < M := Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm] at hk)
    exact hcut _ hi _ (Nat.mod_lt _ (by omega)) p q e
  one k hk p q p' q' h h' := by
    have hi : k / N < M := Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm] at hk)
    have hj : k % N < N := Nat.mod_lt _ (by omega)
    rw [← Nat.div_add_mod k N] at h h'
    exact hG.one _ hi _ _ _ _ (swaps_of_cut hN hc0 hcN hmono hi hj h)
      (swaps_of_cut hN hc0 hcN hmono hi hj h')

/-- A `filterMap` over `range N` that is `none` except at one place. -/
lemma filterMap_range_single {α : Type*} (g : ℕ → Option α) {N j₀ : ℕ} (hj₀ : j₀ < N)
    (h : ∀ j, j < N → j ≠ j₀ → g j = none) : (List.range N).filterMap g = (g j₀).toList := by
  induction N with
  | zero => omega
  | succ N ih =>
    rw [List.range_succ, List.filterMap_append]
    by_cases e : j₀ = N
    · subst e
      rw [List.filterMap_eq_nil_iff.2 fun j hj => h j (by simp at hj; omega)
        (by simp at hj; omega)]
      simp only [List.nil_append, List.filterMap_cons, List.filterMap_nil]
      cases g j₀ <;> rfl
    · rw [ih (by omega) fun j hj hne => h j (by omega) hne, List.filterMap_cons,
        h N (by omega) (Ne.symm e)]
      simp

/-- A `filterMap` over `range (M * N)` is the concatenation over `M` blocks of `N`. -/
lemma filterMap_range_mul {α : Type*} (g : ℕ → Option α) (M N : ℕ) :
    (List.range (M * N)).filterMap g =
      (List.range M).flatMap fun i => (List.range N).filterMap fun j => g (N * i + j) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [Nat.succ_mul, List.range_add, List.filterMap_append, ih, List.range_succ,
      List.flatMap_append, List.filterMap_map]
    simp only [Nat.mul_comm M N, List.flatMap_cons, List.flatMap_nil, List.append_nil]; rfl

lemma filterMap_eq_flatMap {α β : Type*} (g : α → Option β) (l : List α) :
    l.filterMap g = l.flatMap fun a => (g a).toList := by
  induction l with
  | nil => rfl
  | cons a l ih => cases h : g a <;> simp [h, ih]

include hN hc0 hcN hmono hcut in
/-- **The cut braid reads the same word.** -/
theorem word_cutDat (hG : Generic M σ D) : word (M * N) σ (cutDat M N c σ D) = word M σ D := by
  have hG' := generic_cutDat hN hc0 hcN hmono hcut hG
  unfold word
  rw [filterMap_range_mul, filterMap_eq_flatMap]
  refine List.flatMap_congr fun i hi => ?_
  have hi' := List.mem_range.1 hi
  have hk : ∀ j, j < N → N * i + j < M * N := fun j hj => by
    have := Nat.mul_le_mul_left N (show i + 1 ≤ M by omega)
    rw [Nat.mul_comm M N]; rw [Nat.mul_succ] at this; omega
  by_cases hs : ∃ p q, Swaps M σ D i p q
  · obtain ⟨p, q, hpq⟩ := hs
    obtain ⟨j₀, hj₀, h₀⟩ := exists_cut_swaps hN hc0 hcN hcut hi' hpq
    rw [filterMap_range_single _ hj₀ fun j hj hne => letter_of_not _ fun p' q' h' => hne ?_,
      letter_of_swaps hG' (hk j₀ hj₀) h₀, letter_of_swaps hG hi' hpq,
      innerOver_cut hN hc0 hcN hmono hi' hj₀]
    · simp only [Option.toList_some, List.cons.injEq, and_true, Prod.mk.injEq]
      exact Fin.ext (rank_cut hN hc0 hcN hmono hG hi' hj₀ h₀)
    · obtain ⟨rfl, rfl⟩ := hG.one i hi' _ _ _ _ hpq (swaps_of_cut hN hc0 hcN hmono hi' hj h')
      exact cut_swaps_unique hN hc0 hcN hmono hi' hj hj₀ h' h₀
  · rw [filterMap_range_single _ (show 0 < N by omega) fun j hj _ => letter_of_not _ fun p q h =>
      hs ⟨p, q, swaps_of_cut hN hc0 hcN hmono hi' hj h⟩,
      letter_of_not _ fun p q h => hs ⟨p, q, swaps_of_cut hN hc0 hcN hmono hi' (by omega) h⟩,
      letter_of_not _ fun p q h => hs ⟨p, q, h⟩]

end cut

end AngRead

end QOU.MathlibExt.PL
