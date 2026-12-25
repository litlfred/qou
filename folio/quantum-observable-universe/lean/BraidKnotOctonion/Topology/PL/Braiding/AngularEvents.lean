-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularCuts

set_option autoImplicit false

/-!
# The word of a closed braid in general position does not depend on the cuts

An angular closed braid may have several swaps in one sector. When the swaps of each sector meet at
distinct places, cut every sector at places that separate them: the cut braid is generic and reads
a word. **Any two such cuts read the same word.** In a cut sector, the swap of each new sector is
a swap of the old one, met inside the new sector; each swap of the old sector is met in exactly one
new sector. So the swaps read in a sector are the swaps of the old sector, in the order of the
places where they are met, whatever the cuts. The letter of a swap is its letter at the place where
it is met: the strands inside the inner strand there, and the sign of the swap.

## What is a DEFINITION here

* `AngRead.meet M σ D i p q` — the place of sector `i` where strands `p` and `q` meet in `Y`.
* `AngRead.rankAt M σ D i t p` — the number of strands inside strand `p` at the place `t`.
* `AngRead.cutEvent` — the swap read in a new sector.

## What is a THEOREM here

* `AngRead.sub_eq_meet` — the difference of the `Y` vanishes at the place of the meeting.
* `AngRead.cut_events_eq` — any two cuts read the swaps of a sector in the same order.
* `AngRead.word_cut_eq` — **any two cuts read the same word.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

/-- The place of sector `i` where the `Y` of strands `p` and `q` are equal. -/
noncomputable def meet (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)
    (i : ℕ) (p q : Fin (m + 1)) : 𝕜 :=
  ((D p i).1 - (D q i).1) /
    (((D p i).1 - (D q i).1) - ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1))

/-- The number of strands inside strand `p` at the place `t` of sector `i`. -/
noncomputable def rankAt (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)
    (i : ℕ) (t : 𝕜) (p : Fin (m + 1)) : ℕ :=
  (Finset.univ.filter fun r => (secAt M σ D p i t).1 < (secAt M σ D r i t).1).card

/-- **The difference of the `Y` is a multiple of the distance to the place of the meeting.** -/
lemma sub_eq_meet (i : ℕ) (p q : Fin (m + 1)) (t : 𝕜)
    (h : ((D p i).1 - (D q i).1) - ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1) ≠ 0) :
    (secAt M σ D p i t).1 - (secAt M σ D q i t).1 =
      (((D p i).1 - (D q i).1) - ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1)) *
        (meet M σ D i p q - t) := by
  have hx := mul_div_cancel₀ ((D p i).1 - (D q i).1) h
  rw [secAt_fst_sub, meet]
  linear_combination (-1 : 𝕜) * hx

/-- An affine function with the same strict sign at the ends of an interval has it inside. -/
lemma aff_between {f : 𝕜 → 𝕜} (hf : ∀ s t u : 𝕜, f ((1 - u) * s + u * t) = (1 - u) * f s + u * f t)
    {a b τ : 𝕜} (h1 : a < τ) (h2 : τ < b) : (0 < f a → 0 < f b → 0 < f τ) ∧
      (f a < 0 → f b < 0 → f τ < 0) := by
  set u := (τ - a) / (b - a)
  have hu0 : 0 < u := div_pos (by linarith) (by linarith)
  have hu1 : u < 1 := (div_lt_one (by linarith)).2 (by linarith)
  have hu : u * (b - a) = τ - a := div_mul_cancel₀ _ (by linarith)
  have e : (1 - u) * a + u * b = τ := by
    calc (1 - u) * a + u * b = a + u * (b - a) := by ring
      _ = τ := by rw [hu]; ring
  rw [← e, hf]
  exact ⟨fun ha hb => by nlinarith, fun ha hb => by nlinarith⟩

/-- Two lists ordered strictly by a key, with the same members, are equal. -/
lemma eq_of_pairwise_key {α : Type*} (f : α → 𝕜) :
    ∀ {l₁ l₂ : List α}, l₁.Pairwise (fun x y => f x < f y) → l₂.Pairwise (fun x y => f x < f y) →
      (∀ x, x ∈ l₁ ↔ x ∈ l₂) → l₁ = l₂
  | [], [], _, _, _ => rfl
  | [], b :: _, _, _, h => absurd ((h b).2 (by simp)) (by simp)
  | a :: _, [], _, _, h => absurd ((h a).1 (by simp)) (by simp)
  | a :: t₁, b :: t₂, h₁, h₂, h => by
    rw [List.pairwise_cons] at h₁ h₂
    have hab : a = b := by
      by_contra hne
      have ha : a ∈ t₂ := by
        rcases List.mem_cons.1 ((h a).1 (by simp)) with e | e
        · exact absurd e hne
        · exact e
      have hb : b ∈ t₁ := by
        rcases List.mem_cons.1 ((h b).2 (by simp)) with e | e
        · exact absurd e.symm hne
        · exact e
      exact lt_asymm (h₁.1 b hb) (h₂.1 a ha)
    subst hab
    rw [eq_of_pairwise_key f h₁.2 h₂.2 fun x => ?_]
    have hx1 : x ∈ t₁ → x ≠ a := fun hx e => lt_irrefl _ (e ▸ h₁.1 x hx)
    have hx2 : x ∈ t₂ → x ≠ a := fun hx e => lt_irrefl _ (e ▸ h₂.1 x hx)
    constructor
    · intro hx
      rcases List.mem_cons.1 ((h x).1 (List.mem_cons_of_mem _ hx)) with e | e
      · exact absurd e (hx1 hx)
      · exact e
    · intro hx
      rcases List.mem_cons.1 ((h x).2 (List.mem_cons_of_mem _ hx)) with e | e
      · exact absurd e (hx2 hx)
      · exact e

lemma secAt_aff (p r : Fin (m + 1)) (i : ℕ) (s t u : 𝕜) :
    (secAt M σ D p i ((1 - u) * s + u * t)).1 - (secAt M σ D r i ((1 - u) * s + u * t)).1 =
      (1 - u) * ((secAt M σ D p i s).1 - (secAt M σ D r i s).1) +
        u * ((secAt M σ D p i t).1 - (secAt M σ D r i t).1) := by
  simp only [secAt_fst_sub]; ring

section cut

variable {N : ℕ} {c : ℕ → 𝕜} (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1)
  (hmono : ∀ a b, a < b → b ≤ N → c a < c b) (hG : Generic (M * N) σ (cutDat M N c σ D))

/-- **The swap read in a new sector**, if any. -/
noncomputable def cutEvent (M N : ℕ) (c : ℕ → 𝕜) (σ : Equiv.Perm (Fin (m + 1)))
    (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜) (i j : ℕ) : Option (Fin (m + 1) × Fin (m + 1)) :=
  if h : ∃ x : Fin (m + 1) × Fin (m + 1), Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) x.1 x.2
  then some h.choose else none

include hN in
lemma cut_lt {i j : ℕ} (hi : i < M) (hj : j < N) : N * i + j < M * N := by
  have := Nat.mul_le_mul_left N (show i + 1 ≤ M by omega)
  rw [Nat.mul_comm M N]; rw [Nat.mul_succ] at this; omega

include hN hG in
lemma cutEvent_eq_some {i j : ℕ} (hi : i < M) (hj : j < N) (x : Fin (m + 1) × Fin (m + 1)) :
    cutEvent M N c σ D i j = some x ↔ Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) x.1 x.2 := by
  unfold cutEvent
  constructor
  · intro h
    split_ifs at h with h'
    · cases h; exact h'.choose_spec
  · intro h
    rw [dif_pos ⟨x, h⟩]
    obtain ⟨e1, e2⟩ := hG.one _ (cut_lt hN hi hj) _ _ _ _ (⟨x, h⟩ : ∃ x : Fin (m + 1) × Fin (m + 1),
      Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) x.1 x.2).choose_spec h
    exact congrArg some (Prod.ext e1 e2)

lemma cutEvent_eq_none {i j : ℕ} (h : cutEvent M N c σ D i j = none) (p q : Fin (m + 1)) :
    ¬ Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q := by
  intro hs
  unfold cutEvent at h
  rw [dif_pos ⟨(p, q), hs⟩] at h
  cases h

include hN hc0 hcN hmono in
/-- **The swap of a new sector is met inside it.** -/
lemma meet_mem {i j : ℕ} (hi : i < M) (hj : j < N) {p q : Fin (m + 1)}
    (h : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q) :
    c j < meet M σ D i p q ∧ meet M σ D i p q < c (j + 1) := by
  have hs := swaps_of_cut hN hc0 hcN hmono hi hj h
  rw [swaps_cut hN hc0 hcN i j hi hj] at h
  have hd : 0 < ((D p i).1 - (D q i).1) -
      ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1) := by linarith [hs.1, hs.2]
  have e1 := sub_eq_meet (M := M) (σ := σ) (D := D) i p q (c j) hd.ne'
  have e2 := sub_eq_meet (M := M) (σ := σ) (D := D) i p q (c (j + 1)) hd.ne'
  set X := ((D p i).1 - (D q i).1) - ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1)
  constructor
  · have : 0 < X * (meet M σ D i p q - c j) := by rw [← e1]; linarith [h.1]
    nlinarith
  · have : X * (meet M σ D i p q - c (j + 1)) < 0 := by rw [← e2]; linarith [h.2]
    nlinarith

/-- The swaps read in sector `i`, new sector by new sector. -/
noncomputable def evList (M N : ℕ) (c : ℕ → 𝕜) (σ : Equiv.Perm (Fin (m + 1)))
    (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜) (i : ℕ) : List (Fin (m + 1) × Fin (m + 1)) :=
  (List.range N).filterMap (cutEvent M N c σ D i)

include hN hc0 hcN hmono hG in
lemma mem_evList {i : ℕ} (hi : i < M) (x : Fin (m + 1) × Fin (m + 1)) :
    x ∈ evList M N c σ D i ↔ Swaps M σ D i x.1 x.2 := by
  unfold evList
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨j, hj, e⟩
    have hj' := List.mem_range.1 hj
    exact swaps_of_cut hN hc0 hcN hmono hi hj' ((cutEvent_eq_some hN hG hi hj' x).1 e)
  · intro h
    have hcut : ∀ i, i < M → ∀ j, j < N → ∀ p q,
        (secAt M σ D p i (c j)).1 = (secAt M σ D q i (c j)).1 → p = q := fun i hi j hj p q e =>
      hG.inj _ (cut_lt hN hi hj) p q (by rw [cutDat_block p i j hj, cutDat_block q i j hj]; exact e)
    obtain ⟨j, hj, hs⟩ := exists_cut_swaps hN hc0 hcN hcut hi h
    exact ⟨j, List.mem_range.2 hj, (cutEvent_eq_some hN hG hi hj x).2 hs⟩

include hN hc0 hcN hmono hG in
lemma evList_sorted {i : ℕ} (hi : i < M) :
    (evList M N c σ D i).Pairwise fun x y => meet M σ D i x.1 x.2 < meet M σ D i y.1 y.2 := by
  unfold evList
  rw [List.pairwise_filterMap]
  refine (List.pairwise_lt_range (n := N)).imp_of_mem fun {j j'} hj hj' hlt x hx y hy => ?_
  have hj1 := List.mem_range.1 hj
  have hj2 := List.mem_range.1 hj'
  have h1 := meet_mem hN hc0 hcN hmono hi hj1 ((cutEvent_eq_some hN hG hi hj1 x).1 hx)
  have h2 := meet_mem hN hc0 hcN hmono hi hj2 ((cutEvent_eq_some hN hG hi hj2 y).1 hy)
  have hle : c (j + 1) ≤ c j' := by
    rcases eq_or_lt_of_le (show j + 1 ≤ j' by omega) with e | e
    · rw [e]
    · exact (hmono _ _ e hj2.le).le
  linarith [h1.2, h2.1]

include hN hc0 hcN hmono hG in
/-- **The letter of a new sector is read at the place where its swap is met.** -/
lemma rank_cut_meet {i j : ℕ} (hi : i < M) (hj : j < N) {p q : Fin (m + 1)}
    (h : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p q) :
    rank (cutDat M N c σ D) (N * i + j) p = rankAt M σ D i (meet M σ D i p q) p := by
  have hk := cut_lt hN hi hj
  obtain ⟨hm1, hm2⟩ := meet_mem hN hc0 hcN hmono hi hj h
  have hs := swaps_of_cut hN hc0 hcN hmono hi hj h
  have hd : ((D p i).1 - (D q i).1) - ((angDataNext M σ D p i).1 - (angDataNext M σ D q i).1) ≠ 0 :=
    by linarith [hs.1, hs.2]
  have hzero : (secAt M σ D p i (meet M σ D i p q)).1 = (secAt M σ D q i (meet M σ D i p q)).1 := by
    have := sub_eq_meet (M := M) (σ := σ) (D := D) i p q (meet M σ D i p q) hd
    rw [sub_self, mul_zero] at this; linarith
  have hcj := hmono j (j + 1) (by omega) (by omega)
  have hsw := (swaps_cut hN hc0 hcN i j hi hj p q).1 h
  unfold rank rankAt
  simp only [cutDat_block _ i j hj]
  congr 1; ext r
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  by_cases hrq : r = q
  · subst hrq
    rw [hzero]
    exact ⟨fun e => absurd e (lt_asymm hsw.1), fun e => absurd e (lt_irrefl _)⟩
  by_cases hrp : r = p
  · subst hrp; simp
  have hf := fun s t u => secAt_aff (M := M) (σ := σ) (D := D) p r i s t u
  have hab := aff_between (f := fun t => (secAt M σ D p i t).1 - (secAt M σ D r i t).1) hf
    (a := c j) (b := c (j + 1)) hm1 hm2
  have hn : ∀ x : Fin (m + 1), (secAt M σ D x i (c (j + 1))).1 =
      (angDataNext (M * N) σ (cutDat M N c σ D) x (N * i + j)).1 := fun x => by
    rw [cut_next hN hc0 hcN x hi hj]
  rcases lt_trichotomy (secAt M σ D p i (c j)).1 (secAt M σ D r i (c j)).1 with e | e | e
  · -- `r` does not swap inwards past `p` in the new sector
    have hB : (secAt M σ D p i (c (j + 1))).1 < (secAt M σ D r i (c (j + 1))).1 := by
      rw [hn p, hn r]
      rcases lt_trichotomy (angDataNext (M * N) σ (cutDat M N c σ D) p (N * i + j)).1
        (angDataNext (M * N) σ (cutDat M N c σ D) r (N * i + j)).1 with f | f | f
      · exact f
      · exact absurd (hG.next_inj hk f).symm hrp
      · have hsw' : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) r p :=
          ⟨by rw [cutDat_block p i j hj, cutDat_block r i j hj]; exact e, f⟩
        exact absurd (hG.one _ hk _ _ _ _ h hsw').1 (Ne.symm hrp)
    simp only [e, true_iff]
    have := hab.2 (by linarith) (by linarith)
    (try simp only at this); linarith
  · exact absurd (hG.inj _ hk _ _
      (by rw [cutDat_block p i j hj, cutDat_block r i j hj]; exact e)).symm hrp
  · have hB : (secAt M σ D r i (c (j + 1))).1 < (secAt M σ D p i (c (j + 1))).1 := by
      rw [hn p, hn r]
      rcases lt_trichotomy (angDataNext (M * N) σ (cutDat M N c σ D) r (N * i + j)).1
        (angDataNext (M * N) σ (cutDat M N c σ D) p (N * i + j)).1 with f | f | f
      · exact f
      · exact absurd (hG.next_inj hk f) hrp
      · have hsw' : Swaps (M * N) σ (cutDat M N c σ D) (N * i + j) p r :=
          ⟨by rw [cutDat_block p i j hj, cutDat_block r i j hj]; exact e, f⟩
        exact absurd (hG.one _ hk _ _ _ _ h hsw').2 (Ne.symm hrq)
    simp only [lt_asymm e, false_iff, not_lt]
    have := hab.1 (by linarith) (by linarith)
    (try simp only at this); linarith

/-- **The letter of a swap**: the strands inside the inner strand where it is met, and its sign. -/
noncomputable def evLetter (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)
    (i : ℕ) (x : Fin (m + 1) × Fin (m + 1)) : Option (Fin m × Bool) :=
  if h : rankAt M σ D i (meet M σ D i x.1 x.2) x.1 < m then
    some (⟨_, h⟩, innerOver M σ D i x.1 x.2) else none

include hN hc0 hcN hmono hG in
lemma letter_cut {i j : ℕ} (hi : i < M) (hj : j < N) :
    letter (M := M * N) (σ := σ) (D := cutDat M N c σ D) (N * i + j) =
      (cutEvent M N c σ D i j).bind (evLetter M σ D i) := by
  have hk := cut_lt hN hi hj
  cases hx : cutEvent M N c σ D i j with
  | none => exact letter_of_not _ (cutEvent_eq_none hx)
  | some x =>
    have h := (cutEvent_eq_some hN hG hi hj x).1 hx
    have hr := rank_cut_meet hN hc0 hcN hmono hG hi hj h
    have hlt : rankAt M σ D i (meet M σ D i x.1 x.2) x.1 < m := hr ▸ rank_lt h
    rw [letter_of_swaps hG hk h, Option.some_bind, evLetter, dif_pos hlt,
      innerOver_cut hN hc0 hcN hmono hi hj]
    simp only [hr]

include hN hc0 hcN hmono hG in
lemma sector_word_cut {i : ℕ} (hi : i < M) :
    (List.range N).filterMap (fun j => letter (M := M * N) (σ := σ) (D := cutDat M N c σ D)
      (N * i + j)) = (evList M N c σ D i).filterMap (evLetter M σ D i) := by
  unfold evList
  rw [List.filterMap_filterMap]
  exact List.filterMap_congr fun j hj => letter_cut hN hc0 hcN hmono hG hi (List.mem_range.1 hj)

end cut

/-- **Any two cuts read the swaps of a sector in the same order.** -/
theorem cut_events_eq {N N' : ℕ} {c c' : ℕ → 𝕜} (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1)
    (hmono : ∀ a b, a < b → b ≤ N → c a < c b) (hG : Generic (M * N) σ (cutDat M N c σ D))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b) (hG' : Generic (M * N') σ (cutDat M N' c' σ D))
    {i : ℕ} (hi : i < M) : evList M N c σ D i = evList M N' c' σ D i :=
  eq_of_pairwise_key _ (evList_sorted hN hc0 hcN hmono hG hi)
    (evList_sorted hN' hc0' hcN' hmono' hG' hi) fun x =>
      (mem_evList hN hc0 hcN hmono hG hi x).trans (mem_evList hN' hc0' hcN' hmono' hG' hi x).symm

end AngRead

end QOU.MathlibExt.PL

namespace QOU.MathlibExt.PL.AngRead

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

/-- **Any two cuts read the same word.** -/
theorem word_cut_eq {N N' : ℕ} {c c' : ℕ → 𝕜} (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1)
    (hmono : ∀ a b, a < b → b ≤ N → c a < c b) (hG : Generic (M * N) σ (cutDat M N c σ D))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b) (hG' : Generic (M * N') σ (cutDat M N' c' σ D)) :
    word (M * N) σ (cutDat M N c σ D) = word (M * N') σ (cutDat M N' c' σ D) := by
  unfold word
  rw [filterMap_range_mul, filterMap_range_mul]
  refine List.flatMap_congr fun i hi => ?_
  have hi' := List.mem_range.1 hi
  rw [sector_word_cut hN hc0 hcN hmono hG hi', sector_word_cut hN' hc0' hcN' hmono' hG' hi',
    cut_events_eq hN hc0 hcN hmono hG hN' hc0' hcN' hmono' hG' hi']

end QOU.MathlibExt.PL.AngRead
