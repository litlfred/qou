-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularMove
import BraidKnotOctonion.Topology.PL.Braiding.AngularRefine

set_option autoImplicit false

/-!
# Inserting a half-plane keeps the word of a braid in general position

Cut a sector from `A` to `C` at the place `t ∈ (0, 1)`, with the new half-plane
`B = (1 - t) A + t C`. A swap of the sector met before `t` is a swap of the first part, one met
after `t` a swap of the second, with the same letter: on the first part `pq` is `t` times that of the
sector and the height determinant `t` times its own, on the second both are `1 - t` times theirs.
So the word of the sector is the word of its first part followed by the word of its second
(`Sec.split_sector`). For angular closed braids in general position with several swaps in a
sector, a cut of the data and a cut of the data with an inserted half-plane read the same word
(`AngRead.word_insD_cut`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ}

/-- A sorted list splits at a value none of its keys takes. -/
lemma split_sorted {α : Type*} (f : α → 𝕜) (t : 𝕜) {l : List α}
    (hl : l.Pairwise fun a b => f a < f b) (ht : ∀ a ∈ l, f a ≠ t) :
    l = l.filter (fun a => f a < t) ++ l.filter (fun a => t < f a) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.pairwise_cons] at hl
    have ih := ih hl.2 fun b hb => ht b (List.mem_cons_of_mem _ hb)
    rcases lt_or_gt_of_ne (ht a (List.mem_cons_self ..)) with h | h
    · rw [List.filter_cons_of_pos (by simpa using h), List.filter_cons_of_neg (by simpa using h.le),
        List.cons_append, ← ih]
    · have h1 : l.filter (fun b => f b < t) = [] := by
        rw [List.filter_eq_nil_iff]; intro b hb hb'
        simp only [decide_eq_true_eq] at hb'
        linarith [hl.1 b hb]
      have h2 : l.filter (fun b => t < f b) = l := by
        rw [List.filter_eq_self]; intro b hb
        simp only [decide_eq_true_eq]; linarith [hl.1 b hb]
      rw [List.filter_cons_of_neg (by simpa using h.le), List.filter_cons_of_pos (by simpa using h),
        h1, h2, List.nil_append]

variable {A C : Fin (m + 1) → 𝕜 × 𝕜} {t : 𝕜}

/-- The half-plane at the place `t` of a sector. -/
def midH (A C : Fin (m + 1) → 𝕜 × 𝕜) (t : 𝕜) : Fin (m + 1) → 𝕜 × 𝕜 :=
  fun q => (1 - t) • A q + t • C q

lemma dd_midH (x : Pr m) : dd (midH A C t) x = (1 - t) * dd A x + t * dd C x := by
  simp only [dd, midH, Prod.fst_add, Prod.smul_fst, smul_eq_mul]; ring

lemma pq_midH_left (x y : Pr m) : pq A (midH A C t) x y = t * pq A C x y := by
  simp only [pq, dd_midH]; ring

lemma pq_midH_right (x y : Pr m) : pq (midH A C t) C x y = (1 - t) * pq A C x y := by
  simp only [pq, dd_midH]; ring

lemma ov_midH_left (ht0 : 0 < t) (x : Pr m) : ov A (midH A C t) x = ov A C x := by
  unfold ov
  have : det2 ((A x.1).1 - (A x.2).1, (A x.1).2 - (A x.2).2)
      ((midH A C t x.1).1 - (midH A C t x.2).1, (midH A C t x.1).2 - (midH A C t x.2).2) =
      t * det2 ((A x.1).1 - (A x.2).1, (A x.1).2 - (A x.2).2)
        ((C x.1).1 - (C x.2).1, (C x.1).2 - (C x.2).2) := by
    simp only [det2, midH, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  rw [this, decide_eq_decide]
  exact ⟨fun h => (pos_iff_pos_of_mul_pos h).1 ht0, fun h => mul_pos ht0 h⟩

lemma ov_midH_right (ht1 : t < 1) (x : Pr m) : ov (midH A C t) C x = ov A C x := by
  unfold ov
  have : det2 ((midH A C t x.1).1 - (midH A C t x.2).1, (midH A C t x.1).2 - (midH A C t x.2).2)
      ((C x.1).1 - (C x.2).1, (C x.1).2 - (C x.2).2) =
      (1 - t) * det2 ((A x.1).1 - (A x.2).1, (A x.1).2 - (A x.2).2)
        ((C x.1).1 - (C x.2).1, (C x.1).2 - (C x.2).2) := by
    simp only [det2, midH, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  have h1 : 0 < 1 - t := by linarith
  rw [this, decide_eq_decide]
  exact ⟨fun h => (pos_iff_pos_of_mul_pos h).1 h1, fun h => mul_pos h1 h⟩

lemma lt_iff_mt (x : Pr m) (h : SW A C x) : dd (midH A C t) x < 0 ↔ mt A C x < t := by
  have hd := h.den_pos
  rw [dd_midH, mt, div_lt_iff₀ hd]
  constructor <;> intro h' <;> linarith

lemma gt_iff_mt (x : Pr m) (h : SW A C x) : 0 < dd (midH A C t) x ↔ t < mt A C x := by
  have hd := h.den_pos
  rw [dd_midH, mt, lt_div_iff₀ hd]
  constructor <;> intro h' <;> linarith

/-- **The word of a sector is the word of its two parts.** -/
theorem split_sector (ht0 : 0 < t) (ht1 : t < 1)
    (hB : ∀ p q : Fin (m + 1), p ≠ q → (midH A C t p).1 - (midH A C t q).1 ≠ 0)
    {l la lb : List (Pr m)} (hl : IsEv A C l) (hla : IsEv A (midH A C t) la)
    (hlb : IsEv (midH A C t) C lb) :
    l.filterMap (ltr A C) = la.filterMap (ltr A (midH A C t)) ++
      lb.filterMap (ltr (midH A C t) C) := by
  have h1t : 0 < 1 - t := by linarith
  -- a swap of a part is a swap of the sector
  have swA : ∀ x, SW A (midH A C t) x ↔ SW A C x ∧ mt A C x < t := fun x => by
    constructor
    · rintro ⟨h1, h2⟩
      have hC : dd C x < 0 := by
        rw [dd_midH] at h2; nlinarith
      exact ⟨⟨h1, hC⟩, (lt_iff_mt x ⟨h1, hC⟩).1 h2⟩
    · rintro ⟨h, h'⟩; exact ⟨h.1, (lt_iff_mt x h).2 h'⟩
  have swB : ∀ x, SW (midH A C t) C x ↔ SW A C x ∧ t < mt A C x := fun x => by
    constructor
    · rintro ⟨h1, h2⟩
      have hA : 0 < dd A x := by
        rw [dd_midH] at h1; nlinarith
      exact ⟨⟨hA, h2⟩, (gt_iff_mt x ⟨hA, h2⟩).1 h1⟩
    · rintro ⟨h, h'⟩; exact ⟨(gt_iff_mt x h).2 h', h.2⟩
  have hne : ∀ x ∈ l, mt A C x ≠ t := fun x hx e => by
    have h := (hl.2 x).1 hx
    have := hB _ _ h.ne
    have hlt := lt_iff_mt (t := t) x h
    have hgt := gt_iff_mt (t := t) x h
    change dd (midH A C t) x ≠ 0 at this
    rcases lt_or_gt_of_ne this with o | o
    · exact absurd e (hlt.1 o).ne
    · exact absurd e (hgt.1 o).ne'
  have ea : la = l.filter fun x => mt A C x < t := by
    refine hla.eq ⟨?_, fun x => ?_⟩
    · refine (hl.1.filter _).imp_of_mem fun {a b} ha hb hab => ?_
      have ha' := List.mem_filter.1 ha
      have hb' := List.mem_filter.1 hb
      simp only [decide_eq_true_eq] at ha' hb'
      have sa := (swA a).2 ⟨(hl.2 a).1 ha'.1, ha'.2⟩
      have sb := (swA b).2 ⟨(hl.2 b).1 hb'.1, hb'.2⟩
      rw [mt_lt_iff sa sb, pq_midH_left]
      exact mul_pos ht0 ((mt_lt_iff ((hl.2 a).1 ha'.1) ((hl.2 b).1 hb'.1)).1 hab)
    · rw [List.mem_filter, hl.2, swA]; simp only [decide_eq_true_eq]
  have eb : lb = l.filter fun x => t < mt A C x := by
    refine hlb.eq ⟨?_, fun x => ?_⟩
    · refine (hl.1.filter _).imp_of_mem fun {a b} ha hb hab => ?_
      have ha' := List.mem_filter.1 ha
      have hb' := List.mem_filter.1 hb
      simp only [decide_eq_true_eq] at ha' hb'
      have sa := (swB a).2 ⟨(hl.2 a).1 ha'.1, ha'.2⟩
      have sb := (swB b).2 ⟨(hl.2 b).1 hb'.1, hb'.2⟩
      rw [mt_lt_iff sa sb, pq_midH_right]
      exact mul_pos h1t ((mt_lt_iff ((hl.2 a).1 ha'.1) ((hl.2 b).1 hb'.1)).1 hab)
    · rw [List.mem_filter, hl.2, swB]; simp only [decide_eq_true_eq]
  rw [ea, eb]
  conv_lhs => rw [split_sorted (mt A C) t hl.1 hne]
  rw [List.filterMap_append]
  congr 1
  · refine List.filterMap_congr fun x hx => ?_
    have hx' := List.mem_filter.1 hx
    simp only [decide_eq_true_eq] at hx'
    have s := (hl.2 x).1 hx'.1
    have s' := (swA x).2 ⟨s, hx'.2⟩
    have hr : rkF A (midH A C t) x = rkF A C x := by
      unfold rkF; congr 1; ext r
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, pq_midH_left]
      exact ⟨fun h => (pos_iff_pos_of_mul_pos h).1 ht0, fun h => mul_pos ht0 h⟩
    rw [ltr_of_SW s, ltr_of_SW s']
    simp only [hr, ov_midH_left ht0]
  · refine List.filterMap_congr fun x hx => ?_
    have hx' := List.mem_filter.1 hx
    simp only [decide_eq_true_eq] at hx'
    have s := (hl.2 x).1 hx'.1
    have s' := (swB x).2 ⟨s, hx'.2⟩
    have hr : rkF (midH A C t) C x = rkF A C x := by
      unfold rkF; congr 1; ext r
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, pq_midH_right]
      exact ⟨fun h => (pos_iff_pos_of_mul_pos h).1 h1t, fun h => mul_pos h1t h⟩
    rw [ltr_of_SW s, ltr_of_SW s']
    simp only [hr, ov_midH_right ht1]

end Sec

namespace AngRead

open Sec

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

lemma flatMap_range_one {α : Type*} (f : ℕ → List α) (j n : ℕ) :
    (List.range (j + 1 + n)).flatMap f = (List.range j).flatMap f ++ f j ++
      (List.range n).flatMap fun i => f (j + 1 + i) := by
  induction n with
  | zero =>
    simp only [Nat.add_zero, List.range_succ, List.flatMap_append, List.flatMap_cons,
      List.flatMap_nil, List.append_nil, List.range_zero]
  | succ n ih =>
    rw [show j + 1 + (n + 1) = (j + 1 + n) + 1 by omega, List.range_succ, List.flatMap_append, ih,
      List.range_succ, List.flatMap_append]
    simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil, List.append_assoc]

variable {k₀ : ℕ} {t : 𝕜} {N N' : ℕ} {c c' : ℕ → 𝕜}

/-- **A cut of the data and a cut of the data with an inserted half-plane read the same word.** -/
theorem word_insD_cut (hk₀ : k₀ < M) (ht0 : 0 < t) (ht1 : t < 1)
    (hI : InGeneral (M + 1) σ (insD M k₀ t σ D))
    (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1) (hmono : ∀ a b, a < b → b ≤ N → c a < c b)
    (hG : Generic (M * N) σ (cutDat M N c σ D))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b)
    (hG' : Generic ((M + 1) * N') σ (cutDat (M + 1) N' c' σ (insD M k₀ t σ D))) :
    word (M * N) σ (cutDat M N c σ D) =
      word ((M + 1) * N') σ (cutDat (M + 1) N' c' σ (insD M k₀ t σ D)) := by
  rw [word_sectors hN hc0 hcN hmono hG, word_sectors hN' hc0' hcN' hmono' hG']
  set l := evList M N c σ D with hl
  set l' := evList (M + 1) N' c' σ (insD M k₀ t σ D) with hl'
  have E : ∀ i, i < M → IsEv (hp D i) (hpN M σ D i) (l i) := fun i hi =>
    isEv_evList hN hc0 hcN hmono hG hi
  have E' : ∀ i, i < M + 1 →
      IsEv (hp (insD M k₀ t σ D) i) (hpN (M + 1) σ (insD M k₀ t σ D) i) (l' i) := fun i hi =>
    isEv_evList hN' hc0' hcN' hmono' hG' hi
  obtain ⟨n, rfl⟩ : ∃ n, M = k₀ + 1 + n := ⟨M - (k₀ + 1), by omega⟩
  rw [flatMap_range_one, show k₀ + 1 + n + 1 = k₀ + 2 + n by omega, flatMap_range_mid]
  -- sectors before the inserted half-plane
  have hU : ((List.range k₀).flatMap fun i => (l' i).filterMap
      (ltr (hp (insD (k₀ + 1 + n) k₀ t σ D) i) (hpN (k₀ + 2 + n) σ (insD (k₀ + 1 + n) k₀ t σ D) i))) =
      (List.range k₀).flatMap fun i => (l i).filterMap (ltr (hp D i) (hpN (k₀ + 1 + n) σ D i)) :=
    List.flatMap_congr fun i hi => by
      have hi' := List.mem_range.1 hi
      have e1 : hp (insD (k₀ + 1 + n) k₀ t σ D) i = hp D i :=
        funext fun q => ins_le q (by omega)
      have e2 : hpN (k₀ + 2 + n) σ (insD (k₀ + 1 + n) k₀ t σ D) i = hpN (k₀ + 1 + n) σ D i :=
        funext fun q => by
          simp only [hpN]; rw [show k₀ + 2 + n = k₀ + 1 + n + 1 by omega]
          exact next_ins_lt hk₀ q hi'
      have e := E' i (by omega)
      rw [show k₀ + 1 + n + 1 = k₀ + 2 + n by omega, e1, e2] at e
      rw [e1, e2, e.eq (E i (by omega))]
  -- sectors after it
  have hV : ((List.range n).flatMap fun i => (l' (k₀ + 2 + i)).filterMap
      (ltr (hp (insD (k₀ + 1 + n) k₀ t σ D) (k₀ + 2 + i))
        (hpN (k₀ + 2 + n) σ (insD (k₀ + 1 + n) k₀ t σ D) (k₀ + 2 + i)))) =
      (List.range n).flatMap fun i => (l (k₀ + 1 + i)).filterMap
        (ltr (hp D (k₀ + 1 + i)) (hpN (k₀ + 1 + n) σ D (k₀ + 1 + i))) :=
    List.flatMap_congr fun i hi => by
      have hi' := List.mem_range.1 hi
      have e1 : hp (insD (k₀ + 1 + n) k₀ t σ D) (k₀ + 2 + i) = hp D (k₀ + 1 + i) :=
        funext fun q => by rw [hp, hp, ins_gt q (by omega)]; congr 1; omega
      have e2 : hpN (k₀ + 2 + n) σ (insD (k₀ + 1 + n) k₀ t σ D) (k₀ + 2 + i) =
          hpN (k₀ + 1 + n) σ D (k₀ + 1 + i) := funext fun q => by
        simp only [hpN]
        rw [show k₀ + 2 + n = k₀ + 1 + n + 1 by omega, next_ins_gt q (by omega) (by omega),
          show k₀ + 2 + i - 1 = k₀ + 1 + i by omega]
      have e := E' (k₀ + 2 + i) (by omega)
      rw [show k₀ + 1 + n + 1 = k₀ + 2 + n by omega, e1, e2] at e
      rw [e1, e2, e.eq (E (k₀ + 1 + i) (by omega))]
  rw [hU, hV]
  congr 2
  -- the cut sector
  have hM : k₀ + 2 + n = k₀ + 1 + n + 1 := by omega
  have a1 : hp (insD (k₀ + 1 + n) k₀ t σ D) k₀ = hp D k₀ := funext fun q => ins_le q le_rfl
  have a2 : hpN (k₀ + 2 + n) σ (insD (k₀ + 1 + n) k₀ t σ D) k₀ =
      midH (hp D k₀) (hpN (k₀ + 1 + n) σ D k₀) t := funext fun q => by
    simp only [hpN]; rw [hM, next_ins_k₀ hk₀]; rfl
  have b1 : hp (insD (k₀ + 1 + n) k₀ t σ D) (k₀ + 1) =
      midH (hp D k₀) (hpN (k₀ + 1 + n) σ D k₀) t := funext fun q => by
    simp only [hp]; rw [ins_mid]; rfl
  have b2 : hpN (k₀ + 2 + n) σ (insD (k₀ + 1 + n) k₀ t σ D) (k₀ + 1) =
      hpN (k₀ + 1 + n) σ D k₀ := funext fun q => by
    simp only [hpN]; rw [hM, next_ins_mid hk₀]
  have ea := E' k₀ (by omega)
  have eb := E' (k₀ + 1) (by omega)
  rw [show k₀ + 1 + n + 1 = k₀ + 2 + n by omega] at ea eb
  rw [a1, a2] at ea
  rw [b1, b2] at eb
  rw [a1, a2, b1, b2]
  refine split_sector ht0 ht1 (fun p q hpq => ?_) (E k₀ hk₀) ea eb
  have := hI.start (k₀ + 1) (by omega) p q hpq
  rw [ins_mid, ins_mid] at this
  exact this

end AngRead

end QOU.MathlibExt.PL
