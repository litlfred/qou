/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Thin
import BraidKnotOctonion.Topology.PL.Markov.IndepClass

set_option autoImplicit false

/-!
# The words of the three links of a skein triple

The word of data in general position is the product of the words of its sectors (`secWord`). For the three
links of a skein triple on half-planes close to the crossing, all sectors away from half-plane `0` have the
same word `w`, the sector after half-plane `0` has no letter, and the sector before it has the letter `σᵢ`
in the first link, `σᵢ⁻¹` in the second, and none in the third (`Tied.exists_word`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead Sec QOU.LinkCarrier MvPolynomial

variable {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

/-- **The class of data is the closure of the product of the words of the sectors.** -/
lemma ClassIs.exists_lists {β : BraidClosure} (h : ClassIs M σ D β) : ∃ l : ℕ → List (Pr n),
    (∀ i < M, IsEv (hp D i) (hpN M σ D i) (l i)) ∧ β = close (wordBraid ((List.range M).flatMap fun i =>
      (l i).filterMap (ltr (hp D i) (hpN M σ D i)))) := by
  obtain ⟨N, c, hc, hG, rfl⟩ := h
  exact ⟨fun i => evList M N c σ D i, fun i hi => isEv_evList hc.one hc.zero hc.last hc.mono hG hi, by
    rw [word_sectors hc.one hc.zero hc.last hc.mono hG]⟩

lemma isEv_nil {A B : Fin (n + 1) → ℝ × ℝ} {l : List (Pr n)} (h : IsEv A B l) (h' : ∀ x, ¬ SW A B x) :
    l = [] := h.eq ⟨List.Pairwise.nil, fun x => by simp [h' x]⟩

lemma isEv_single {A B : Fin (n + 1) → ℝ × ℝ} {l : List (Pr n)} {y : Pr n} (h : IsEv A B l)
    (h' : ∀ x, SW A B x ↔ x = y) : l = [y] := h.eq ⟨List.pairwise_singleton _ _, fun x => by simp [h' x]⟩

/-- The word of the sectors that do not touch half-plane `0`. -/
noncomputable def midWord (M : ℕ) (σ : Equiv.Perm (Fin (n + 1))) (E : Fin (n + 1) → ℕ → ℝ × ℝ)
    (l : ℕ → List (Pr n)) : List (Fin n × Bool) :=
  (List.range (M - 2)).flatMap fun i => (l (i + 1)).filterMap (ltr (hp E (i + 1)) (hpN M σ E (i + 1)))

lemma word_ends (hM : 3 ≤ M) (l : ℕ → List (Pr n)) (h0 : l 0 = []) :
    ((List.range M).flatMap fun i => (l i).filterMap (ltr (hp D i) (hpN M σ D i))) =
      midWord M σ D l ++ (l (M - 1)).filterMap (ltr (hp D (M - 1)) (hpN M σ D (M - 1))) := by
  obtain ⟨k, rfl⟩ : ∃ k, M = k + 2 := ⟨M - 2, by omega⟩
  rw [flatMap_range_ends, h0]
  simp [midWord]

/-! ## The three data near a crossing -/

variable (s) in
/-- The data with the height of the strand `s` on half-plane `0` changed by `δ`. -/
def bump (δ : ℝ) (E : Fin (n + 1) → ℕ → ℝ × ℝ) (p : Fin (n + 1)) (k : ℕ) : ℝ × ℝ :=
  if p = s ∧ k = 0 then ((E p k).1, (E p k).2 + δ) else E p k

lemma bump_fst {δ : ℝ} {E : Fin (n + 1) → ℕ → ℝ × ℝ} (p : Fin (n + 1)) (k : ℕ) :
    (bump s δ E p k).1 = (E p k).1 := by unfold bump; split_ifs <;> rfl

lemma bump_of {δ : ℝ} {E : Fin (n + 1) → ℕ → ℝ × ℝ} {p : Fin (n + 1)} {k : ℕ} (h : ¬ (p = s ∧ k = 0)) :
    bump s δ E p k = E p k := if_neg h

variable (M σ D s t) in
/-- **What data `E` near `D` have to satisfy** such that the letters at the crossing can be read off. -/
structure NearD (E : Fin (n + 1) → ℕ → ℝ × ℝ) : Prop where
  o0 : ∀ p q, (D p 0).1 < (D q 0).1 → (E p 0).1 < (E q 0).1
  o1 : ∀ p q, (D p 0).1 < (D q 0).1 → (E p 1).1 < (E q 1).1
  o2 : ∀ p q, (D (σ p) 0).1 < (D (σ q) 0).1 → (E p (M - 1)).1 < (E q (M - 1)).1
  out : (E t 1).1 < (E s 1).1
  inn : (E (σ.symm s) (M - 1)).1 < (E (σ.symm t) (M - 1)).1

lemma hp_app (E : Fin (n + 1) → ℕ → ℝ × ℝ) (i : ℕ) (p : Fin (n + 1)) : hp E i p = E p i := rfl

lemma hpN_app_zero (hM : 3 ≤ M) (E : Fin (n + 1) → ℕ → ℝ × ℝ) (p : Fin (n + 1)) :
    hpN M σ E 0 p = E p 1 := by unfold hpN angDataNext; rw [if_pos (by omega)]

lemma hpN_app_last (hM : 3 ≤ M) (E : Fin (n + 1) → ℕ → ℝ × ℝ) (p : Fin (n + 1)) :
    hpN M σ E (M - 1) p = E (σ p) 0 := by unfold hpN angDataNext; rw [if_neg (by omega)]

section core

variable {E : Fin (n + 1) → ℕ → ℝ × ℝ} (hM : 3 ≤ M) (st : s ≠ t) (hD : (D s 0).1 = (D t 0).1)
  (hi : ∀ p q, (D p 0).1 = (D q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t))
  (hE : NearD M σ D s t E) (hs : (E t 0).1 < (E s 0).1)
include hM st hD hi hE hs

/-- Behind the crossing no strands change their order. -/
lemma no_swap_first (x : Pr n) : ¬ SW (hp E 0) (hpN M σ E 0) x := by
  rintro ⟨h1, h2⟩
  simp only [dd, hp_app, hpN_app_zero hM] at h1 h2
  obtain ⟨p, q⟩ := x
  dsimp only at h1 h2
  rcases lt_trichotomy (D p 0).1 (D q 0).1 with h | h | h
  · linarith [hE.o0 p q h]
  · rcases hi p q h with rfl | ⟨rfl | rfl, rfl | rfl⟩
    · linarith
    · linarith
    · linarith [hE.out]
    · linarith
    · linarith
  · linarith [hE.o1 q p h]

omit st hD in
/-- Before the crossing only the two strands of the crossing change their order. -/
lemma swap_last (x : Pr n) :
    SW (hp E (M - 1)) (hpN M σ E (M - 1)) x ↔ x = (σ.symm t, σ.symm s) := by
  obtain ⟨p, q⟩ := x
  simp only [SW, dd, hp_app, hpN_app_last hM]
  constructor
  · rintro ⟨h1, h2⟩
    rcases lt_trichotomy (D (σ p) 0).1 (D (σ q) 0).1 with h | h | h
    · linarith [hE.o2 p q h]
    · rcases hi _ _ h with h3 | ⟨h3 | h3, h4 | h4⟩
      · rw [h3] at h2; linarith
      · rw [h3, h4] at h2; linarith
      · rw [h3, h4] at h2; linarith
      · rw [← h3, ← h4, Equiv.symm_apply_apply, Equiv.symm_apply_apply]
      · rw [h3, h4] at h2; linarith
    · linarith [hE.o0 _ _ h]
  · rintro h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply]
    exact ⟨by linarith [hE.inn], by linarith⟩

/-- With the strands exchanged, there is no change of order before the crossing. -/
lemma no_swap_smooth (x : Pr n) :
    ¬ SW (hp E (M - 1)) (hpN M (Equiv.swap s t * σ) E (M - 1)) x := by
  obtain ⟨p, q⟩ := x
  simp only [SW, dd, hp_app, hpN_app_last hM, Equiv.Perm.mul_apply]
  rintro ⟨h1, h2⟩
  have hw : ∀ r, (D (Equiv.swap s t r) 0).1 = (D r 0).1 := by
    intro r
    rcases eq_or_ne r s with rfl | h3
    · rw [Equiv.swap_apply_left, hD]
    · rcases eq_or_ne r t with rfl | h4
      · rw [Equiv.swap_apply_right, hD]
      · rw [Equiv.swap_apply_of_ne_of_ne h3 h4]
  rcases lt_trichotomy (D (σ p) 0).1 (D (σ q) 0).1 with h | h | h
  · linarith [hE.o2 p q h]
  · rcases hi _ _ h with h3 | ⟨h3 | h3, h4 | h4⟩
    · rw [h3] at h2; linarith
    · rw [h3, h4] at h2; linarith
    · have e1 : p = σ.symm s := by rw [← h3, Equiv.symm_apply_apply]
      have e2 : q = σ.symm t := by rw [← h4, Equiv.symm_apply_apply]
      rw [e1, e2] at h1; linarith [hE.inn]
    · rw [h3, h4, Equiv.swap_apply_left, Equiv.swap_apply_right] at h2; linarith
    · rw [h3, h4] at h2; linarith
  · have := hE.o0 (Equiv.swap s t (σ q)) (Equiv.swap s t (σ p)) (by rw [hw, hw]; exact h)
    linarith

omit st in
/-- The place of the letter: the number of strands inside of the crossing. -/
lemma rk_last : rk (hp E (M - 1)) (hpN M σ E (M - 1))
    (mt (hp E (M - 1)) (hpN M σ E (M - 1)) (σ.symm t, σ.symm s)) (σ.symm t) =
      (Finset.univ.filter fun r => (D s 0).1 < (D (σ r) 0).1).card := by
  have hS := (swap_last hM hi hE hs (σ.symm t, σ.symm s)).2 rfl
  have hm := mt_mem hS
  have he := pt_meet hS
  dsimp only at he
  generalize mt (hp E (M - 1)) (hpN M σ E (M - 1)) (σ.symm t, σ.symm s) = τ at hm he
  have low : ∀ p q, (D (σ p) 0).1 < (D (σ q) 0).1 →
      (Sec.pt (hp E (M - 1)) (hpN M σ E (M - 1)) p τ).1 <
        (Sec.pt (hp E (M - 1)) (hpN M σ E (M - 1)) q τ).1 := by
    intro p q hpq
    have h1 := hE.o2 p q hpq
    have h2 := hE.o0 _ _ hpq
    simp only [Sec.pt, Prod.fst_add, Prod.smul_fst, smul_eq_mul, hp_app, hpN_app_last hM]
    nlinarith [mul_pos hm.1 (sub_pos.2 h2), mul_pos (sub_pos.2 hm.2) (sub_pos.2 h1)]
  unfold rk
  congr 1; ext r
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  have ht : (D (σ (σ.symm t)) 0).1 = (D s 0).1 := by rw [Equiv.apply_symm_apply, hD]
  constructor
  · intro h
    rcases lt_trichotomy (D s 0).1 (D (σ r) 0).1 with h1 | h1 | h1
    · exact h1
    · rcases hi _ _ h1 with h2 | ⟨-, h2 | h2⟩
      · rw [show r = σ.symm s by rw [h2, Equiv.symm_apply_apply], he] at h; exact absurd h (lt_irrefl _)
      · rw [show r = σ.symm s by rw [← h2, Equiv.symm_apply_apply], he] at h; exact absurd h (lt_irrefl _)
      · rw [show r = σ.symm t by rw [← h2, Equiv.symm_apply_apply]] at h; exact absurd h (lt_irrefl _)
    · exact absurd h (not_lt.2 (low r _ (by rw [ht]; exact h1)).le)
  · intro h
    exact low _ r (by rw [ht]; exact h)

omit st in
/-- The number of strands inside of the crossing. -/
lemma place_lt : (Finset.univ.filter fun r => (D s 0).1 < (D (σ r) 0).1).card < n := by
  have hS := (swap_last hM hi hE hs (σ.symm t, σ.symm s)).2 rfl
  rw [← rk_last hM hD hi hE hs]
  exact (rk_meet hS).trans_lt (rkF_lt hS)

omit st in
/-- The letter of the crossing. -/
lemma ltr_last : ltr (hp E (M - 1)) (hpN M σ E (M - 1)) (σ.symm t, σ.symm s) =
    some (⟨_, place_lt hM hD hi hE hs⟩, decide (0 < det2 ((E (σ.symm t) (M - 1)).1 -
      (E (σ.symm s) (M - 1)).1, (E (σ.symm t) (M - 1)).2 - (E (σ.symm s) (M - 1)).2)
        ((E t 0).1 - (E s 0).1, (E t 0).2 - (E s 0).2))) := by
  have hr := rk_last hM hD hi hE hs
  unfold ltr
  rw [dif_pos (by rw [hr]; exact place_lt hM hD hi hE hs)]
  have ho : ov (hp E (M - 1)) (hpN M σ E (M - 1)) (σ.symm t, σ.symm s) =
      decide (0 < det2 ((E (σ.symm t) (M - 1)).1 -
      (E (σ.symm s) (M - 1)).1, (E (σ.symm t) (M - 1)).2 - (E (σ.symm s) (M - 1)).2)
        ((E t 0).1 - (E s 0).1, (E t 0).2 - (E s 0).2)) := by
    unfold ov
    simp only [hp_app, hpN_app_last hM, Equiv.apply_symm_apply]
  rw [ho]
  exact congrArg some (Prod.ext (Fin.ext hr) rfl)

omit hM st hD hi hs in
lemma NearD.bump {δ : ℝ} : NearD M σ D s t (bump s δ E) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hE
  constructor <;> simpa only [bump_fst]

/-- **The words of the three data at a crossing.** -/
theorem three_words {δ : ℝ} {lA lB lC : ℕ → List (Pr n)}
    (hA : ∀ i < M, IsEv (hp E i) (hpN M σ E i) (lA i))
    (hB : ∀ i < M, IsEv (hp (bump s δ E) i) (hpN M σ (bump s δ E) i) (lB i))
    (hC : ∀ i < M, IsEv (hp E i) (hpN M (Equiv.swap s t * σ) E i) (lC i))
    (pos : 0 < det2 ((E (σ.symm t) (M - 1)).1 - (E (σ.symm s) (M - 1)).1,
      (E (σ.symm t) (M - 1)).2 - (E (σ.symm s) (M - 1)).2)
        ((E t 0).1 - (E s 0).1, (E t 0).2 - (E s 0).2))
    (neg : det2 ((E (σ.symm t) (M - 1)).1 - (E (σ.symm s) (M - 1)).1,
      (E (σ.symm t) (M - 1)).2 - (E (σ.symm s) (M - 1)).2)
        ((E t 0).1 - (E s 0).1, (E t 0).2 - ((E s 0).2 + δ)) < 0) :
    ((List.range M).flatMap fun i => (lA i).filterMap (ltr (hp E i) (hpN M σ E i))) =
        midWord M σ E lA ++ [(⟨_, place_lt hM hD hi hE hs⟩, true)] ∧
      ((List.range M).flatMap fun i =>
          (lB i).filterMap (ltr (hp (bump s δ E) i) (hpN M σ (bump s δ E) i))) =
        midWord M σ E lA ++ [(⟨_, place_lt hM hD hi hE hs⟩, false)] ∧
      ((List.range M).flatMap fun i =>
          (lC i).filterMap (ltr (hp E i) (hpN M (Equiv.swap s t * σ) E i))) = midWord M σ E lA := by
  have hE' : NearD M σ D s t (bump s δ E) := hE.bump
  have hs' : (bump s δ E t 0).1 < (bump s δ E s 0).1 := by rw [bump_fst, bump_fst]; exact hs
  have nC : ∀ i, i + 1 < M → hpN M (Equiv.swap s t * σ) E i = hpN M σ E i := by
    intro i h; funext p; unfold hpN angDataNext; rw [if_pos h, if_pos h]
  have nB : ∀ i, i ≠ 0 → hp (bump s δ E) i = hp E i := by
    intro i h; funext p; exact bump_of fun e => h e.2
  have nB' : ∀ i, i + 1 < M → hpN M σ (bump s δ E) i = hpN M σ E i := by
    intro i h; funext p; unfold hpN angDataNext; rw [if_pos h, if_pos h]
    exact bump_of (by omega)
  refine ⟨?_, ?_, ?_⟩
  · rw [word_ends hM _ (isEv_nil (hA 0 (by omega)) (no_swap_first hM st hD hi hE hs)),
      isEv_single (hA (M - 1) (by omega)) (swap_last hM hi hE hs)]
    congr 1
    rw [List.filterMap_cons, ltr_last hM hD hi hE hs, decide_eq_true pos]; rfl
  · rw [word_ends hM _ (isEv_nil (hB 0 (by omega)) (no_swap_first hM st hD hi hE' hs')),
      isEv_single (hB (M - 1) (by omega)) (swap_last hM hi hE' hs')]
    congr 1
    · unfold midWord
      refine List.flatMap_congr fun i hi' => ?_
      have := List.mem_range.1 hi'
      have e := hB (i + 1) (by omega)
      rw [nB _ (by omega), nB' _ (by omega)] at e ⊢
      rw [e.eq (hA (i + 1) (by omega))]
    · rw [List.filterMap_cons, ltr_last hM hD hi hE' hs', bump_of (p := σ.symm t) (by omega),
        bump_of (p := σ.symm s) (by omega), bump_of (p := t) (fun e => st e.1.symm),
        show bump s δ E s 0 = ((E s 0).1, (E s 0).2 + δ) from if_pos ⟨rfl, rfl⟩,
        decide_eq_false (not_lt.2 neg.le)]
      rfl
  · rw [word_ends hM _ (by
        have e := hC 0 (by omega)
        rw [nC 0 (by omega)] at e
        exact isEv_nil e (no_swap_first hM st hD hi hE hs)),
      isEv_nil (hC (M - 1) (by omega)) (no_swap_smooth hM st hD hi hE hs), List.filterMap_nil, List.append_nil]
    unfold midWord
    refine List.flatMap_congr fun i hi' => ?_
    have := List.mem_range.1 hi'
    have e := hC (i + 1) (by omega)
    rw [nC _ (by omega)] at e ⊢
    rw [e.eq (hA (i + 1) (by omega))]

end core

end QOU.MathlibExt.PL
