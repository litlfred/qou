-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularEvents

set_option autoImplicit false

/-!
# The word of one sector, from signs

A **sector** is a family of segments in the plane, from `A p` to `B p`, one for each strand `p`.
Order the strands by the first coordinate. A pair `x = (p, q)` **swaps** when `p` is outside `q` at
the start and inside it at the end; the two meet at the place `mt x`. Read the swaps in the order
of their meetings; each gives a letter, the number of strands outside the pair where it is met and
the sign of the swap.

Everything here is a sign. Write `dA x`, `dB x` for the differences of the first coordinates of the
pair at the ends, and `pq x y = dA x · dB y − dB x · dA y`. For swaps `x` and `y`:

* `x` is met before `y` exactly when `pq x y > 0`;
* where `x` is met, strand `r` is outside it exactly when `pq x (r, x.2) > 0`.

So two sectors with the same swaps and the same signs of `pq` and of the heights read the same
word (`word_eq_of_signs`). When every `pq` of distinct pairs is nonzero (`Gen`), the swaps are met
at distinct places, so they have a list in the order of their meetings (`exists_isEv`), and only
one (`IsEv.eq`).

## What is a DEFINITION here

* `Sec.SW`, `Sec.mt`, `Sec.pq`, `Sec.rk`, `Sec.ov`, `Sec.ltr` — swaps, meetings, the signs, the
  letter of a swap.
* `Sec.IsEv` — a list of the swaps in the order of their meetings; `Sec.Gen` — general position.

## What is a THEOREM here

* `Sec.mt_lt_iff`, `Sec.rk_meet` — the order of the meetings, and the letter, are signs of `pq`.
* `Sec.exists_isEv`, `Sec.IsEv.eq` — the list of swaps exists and is unique.
* `Sec.word_eq_of_signs` — **the same signs read the same word.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ}

/-- A pair of strands. -/
abbrev Pr (m : ℕ) := Fin (m + 1) × Fin (m + 1)

/-- The point of strand `p` at the place `t` of the sector. -/
def pt (A B : Fin (m + 1) → 𝕜 × 𝕜) (p : Fin (m + 1)) (t : 𝕜) : 𝕜 × 𝕜 := (1 - t) • A p + t • B p

/-- The difference of the first coordinates of a pair. -/
def dd (A : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : 𝕜 := (A x.1).1 - (A x.2).1

/-- **The pair swaps**: its first strand is outside at the start and inside at the end. -/
def SW (A B : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : Prop := 0 < dd A x ∧ dd B x < 0

noncomputable instance (A B : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : Decidable (SW A B x) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- **The place where the pair meets.** -/
noncomputable def mt (A B : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : 𝕜 := dd A x / (dd A x - dd B x)

/-- **The sign of two pairs**: positive when, both swapping, the first is met first. -/
def pq (A B : Fin (m + 1) → 𝕜 × 𝕜) (x y : Pr m) : 𝕜 := dd A x * dd B y - dd B x * dd A y

/-- The number of strands outside strand `p` at the place `t`. -/
noncomputable def rk (A B : Fin (m + 1) → 𝕜 × 𝕜) (t : 𝕜) (p : Fin (m + 1)) : ℕ :=
  (univ.filter fun r => (pt A B p t).1 < (pt A B r t).1).card

/-- **The sign of a swap**: the first strand passes over. -/
noncomputable def ov (A B : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : Bool :=
  decide (0 < det2 ((A x.1).1 - (A x.2).1, (A x.1).2 - (A x.2).2)
    ((B x.1).1 - (B x.2).1, (B x.1).2 - (B x.2).2))

/-- **The letter of a swap.** -/
noncomputable def ltr (A B : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : Option (Fin m × Bool) :=
  if h : rk A B (mt A B x) x.1 < m then some (⟨_, h⟩, ov A B x) else none

/-- **The swaps in the order of their meetings.** -/
def IsEv (A B : Fin (m + 1) → 𝕜 × 𝕜) (l : List (Pr m)) : Prop :=
  l.Pairwise (fun x y => mt A B x < mt A B y) ∧ ∀ x, x ∈ l ↔ SW A B x

/-- **General position**: distinct first coordinates at both ends, no two strands at the same
point, and `pq` nonzero for pairs whose first strand is not in the other pair. -/
structure Gen (A B : Fin (m + 1) → 𝕜 × 𝕜) : Prop where
  startA : ∀ p q : Fin (m + 1), p ≠ q → (A p).1 - (A q).1 ≠ 0
  startB : ∀ p q : Fin (m + 1), p ≠ q → (B p).1 - (B q).1 ≠ 0
  height : ∀ p q : Fin (m + 1), p ≠ q →
    det2 ((A p).1 - (A q).1, (A p).2 - (A q).2) ((B p).1 - (B q).1, (B p).2 - (B q).2) ≠ 0
  pairs : ∀ x y : Pr m, x.1 ≠ x.2 → y.1 ≠ y.2 → x.1 ≠ y.1 → x.1 ≠ y.2 → pq A B x y ≠ 0

variable {A B A' B' : Fin (m + 1) → 𝕜 × 𝕜}

lemma pt_fst_sub (x : Pr m) (t : 𝕜) :
    (pt A B x.1 t).1 - (pt A B x.2 t).1 = (1 - t) * dd A x + t * dd B x := by
  simp only [pt, dd, Prod.fst_add, Prod.smul_fst, smul_eq_mul]; ring

lemma SW.den_pos {x : Pr m} (h : SW A B x) : 0 < dd A x - dd B x := by linarith [h.1, h.2]

lemma SW.ne {x : Pr m} (h : SW A B x) : x.1 ≠ x.2 := by
  intro e; have := h.1; simp only [dd, e, sub_self, lt_irrefl] at this

lemma SW.not_swap {x : Pr m} (h : SW A B x) : ¬ SW A B x.swap := by
  intro h'; have := h'.1; simp only [dd, Prod.fst_swap, Prod.snd_swap] at this
  have := h.1; simp only [dd] at this; linarith

lemma mt_mem {x : Pr m} (h : SW A B x) : 0 < mt A B x ∧ mt A B x < 1 := by
  have hd := h.den_pos
  refine ⟨div_pos h.1 hd, (div_lt_one hd).2 (by linarith [h.2])⟩

/-- **The first coordinates of a swap agree where it is met.** -/
lemma pt_meet {x : Pr m} (h : SW A B x) : (pt A B x.1 (mt A B x)).1 = (pt A B x.2 (mt A B x)).1 := by
  have hd := h.den_pos
  have e := pt_fst_sub (A := A) (B := B) x (mt A B x)
  have hm : mt A B x * (dd A x - dd B x) = dd A x := div_mul_cancel₀ _ hd.ne'
  have : (1 - mt A B x) * dd A x + mt A B x * dd B x = 0 := by linear_combination -hm
  linarith

/-- The difference of the meetings of two swaps. -/
lemma mt_sub {x y : Pr m} (hx : SW A B x) (hy : SW A B y) :
    mt A B x - mt A B y = - pq A B x y / ((dd A x - dd B x) * (dd A y - dd B y)) := by
  have hx' := hx.den_pos.ne'
  have hy' := hy.den_pos.ne'
  rw [mt, mt, div_sub_div _ _ hx' hy']
  congr 1
  unfold pq; ring

/-- **The order of the meetings is the sign of `pq`.** -/
lemma mt_lt_iff {x y : Pr m} (hx : SW A B x) (hy : SW A B y) :
    mt A B x < mt A B y ↔ 0 < pq A B x y := by
  have hd := mul_pos hx.den_pos hy.den_pos
  rw [← sub_neg, mt_sub hx hy, neg_div, neg_lt_zero]
  exact div_pos_iff_of_pos_right hd

lemma mt_eq_iff {x y : Pr m} (hx : SW A B x) (hy : SW A B y) :
    mt A B x = mt A B y ↔ pq A B x y = 0 := by
  have hd := mul_pos hx.den_pos hy.den_pos
  rw [← sub_eq_zero, mt_sub hx hy, neg_div, neg_eq_zero, div_eq_zero_iff]
  exact ⟨fun h => h.resolve_right hd.ne', Or.inl⟩

/-- **Where a swap is met, strand `r` is outside it exactly when `pq x (r, x.2) > 0`.** -/
lemma lt_meet_iff {x : Pr m} (h : SW A B x) (r : Fin (m + 1)) :
    (pt A B x.1 (mt A B x)).1 < (pt A B r (mt A B x)).1 ↔ 0 < pq A B x (r, x.2) := by
  have hd := h.den_pos
  have hm : mt A B x * (dd A x - dd B x) = dd A x := div_mul_cancel₀ _ hd.ne'
  have e := pt_fst_sub (A := A) (B := B) (r, x.2) (mt A B x)
  rw [pt_meet h]
  have key : ((pt A B r (mt A B x)).1 - (pt A B x.2 (mt A B x)).1) * (dd A x - dd B x) =
      pq A B x (r, x.2) := by
    simp only at e
    rw [e]; unfold pq; linear_combination (dd B (r, x.2) - dd A (r, x.2)) * hm
  constructor
  · intro hl; rw [← key]; exact mul_pos (by linarith) hd
  · intro hl; rw [← key] at hl; have := (pos_iff_pos_of_mul_pos hl).2 hd; linarith

/-- The number of strands outside a swap where it is met, from signs. -/
noncomputable def rkF (A B : Fin (m + 1) → 𝕜 × 𝕜) (x : Pr m) : ℕ :=
  (univ.filter fun r => 0 < pq A B x (r, x.2)).card

lemma rk_meet {x : Pr m} (h : SW A B x) : rk A B (mt A B x) x.1 = rkF A B x := by
  unfold rk rkF
  congr 1; ext r
  simp only [mem_filter, mem_univ, true_and]
  exact lt_meet_iff h r

lemma pq_swap_left (x y : Pr m) : pq A B x.swap y = - pq A B x y := by
  simp only [pq, dd, Prod.fst_swap, Prod.snd_swap]; ring

lemma pq_swap_right (x y : Pr m) : pq A B x y.swap = - pq A B x y := by
  simp only [pq, dd, Prod.fst_swap, Prod.snd_swap]; ring

/-- **Distinct pairs have nonzero `pq`** in general position. -/
lemma Gen.pq_ne (hG : Gen A B) {x y : Pr m} (hx : x.1 ≠ x.2) (hy : y.1 ≠ y.2) (hxy : x ≠ y)
    (hxy' : x ≠ y.swap) : pq A B x y ≠ 0 := by
  by_cases h1 : x.1 = y.1
  · have h2 : x.2 ≠ y.2 := fun e => hxy (Prod.ext h1 e)
    rw [← neg_ne_zero, ← pq_swap_left]
    exact hG.pairs _ _ (Ne.symm hx) hy (by simp only [Prod.fst_swap]; rw [← h1]; exact Ne.symm hx)
      (by simpa using h2)
  by_cases h3 : x.1 = y.2
  · have h4 : x.2 ≠ y.1 := fun e => hxy' (Prod.ext (by simpa using h3) (by simpa using e))
    rw [← neg_ne_zero, ← pq_swap_left]
    exact hG.pairs _ _ (Ne.symm hx) hy (by simpa using h4)
      (by simp only [Prod.fst_swap]; rw [← h3]; exact Ne.symm hx)
  exact hG.pairs _ _ hx hy h1 h3

/-- **Swaps of a sector in general position are met at distinct places.** -/
lemma Gen.mt_inj (hG : Gen A B) {x y : Pr m} (hx : SW A B x) (hy : SW A B y)
    (e : mt A B x = mt A B y) : x = y := by
  by_contra hne
  have hs : x ≠ y.swap := by
    rintro rfl; exact hy.not_swap (by simpa using hx)
  exact hG.pq_ne hx.ne hy.ne hne hs ((mt_eq_iff hx hy).1 e)

/-- **The list of swaps exists** in general position. -/
lemma exists_isEv (hG : Gen A B) : ∃ l, IsEv A B l := by
  have key : ∀ S : Finset (Pr m), (∀ x ∈ S, SW A B x) →
      ∃ l : List (Pr m), l.Pairwise (fun x y => mt A B x < mt A B y) ∧ ∀ x, x ∈ l ↔ x ∈ S := by
    intro S
    induction S using Finset.induction_on_max_value (mt A B) with
    | empty => exact fun _ => ⟨[], List.Pairwise.nil, by simp⟩
    | insert a s ha hmax ih =>
      intro hS
      obtain ⟨l, hl, hmem⟩ := ih fun x hx => hS x (mem_insert_of_mem hx)
      refine ⟨l ++ [a], ?_, fun x => by simp [hmem, or_comm]⟩
      rw [List.pairwise_append]
      refine ⟨hl, List.pairwise_singleton _ _, fun x hx y hy => ?_⟩
      rw [List.mem_singleton] at hy; subst hy
      have hxs := (hmem x).1 hx
      rcases lt_or_eq_of_le (hmax x hxs) with h | h
      · exact h
      · exact absurd (hG.mt_inj (hS x (mem_insert_of_mem hxs)) (hS _ (mem_insert_self _ _)) h ▸
          hxs) ha
  obtain ⟨l, hl, hmem⟩ := key (univ.filter (SW A B)) fun x hx => (mem_filter.1 hx).2
  exact ⟨l, hl, fun x => by rw [hmem]; simp⟩

/-- **The list of swaps is unique.** -/
lemma IsEv.eq {l l' : List (Pr m)} (h : IsEv A B l) (h' : IsEv A B l') : l = l' :=
  AngRead.eq_of_pairwise_key _ h.1 h'.1 fun x => (h.2 x).trans (h'.2 x).symm

/-- **The same signs read the same word**: two sectors with the same swaps, the same signs of
`pq` from each swap, and the same signs of the swaps. -/
theorem word_eq_of_signs {l l' : List (Pr m)} (h : IsEv A B l) (h' : IsEv A' B' l')
    (hS : ∀ x, SW A B x ↔ SW A' B' x)
    (hP : ∀ x y, SW A B x → (0 < pq A B x y ↔ 0 < pq A' B' x y))
    (hO : ∀ x, SW A B x → ov A B x = ov A' B' x) :
    l.filterMap (ltr A B) = l'.filterMap (ltr A' B') := by
  have hl : l = l' := by
    refine AngRead.eq_of_pairwise_key (mt A' B') ?_ h'.1 fun x => (h.2 x).trans ((hS x).trans
      (h'.2 x).symm)
    exact h.1.imp_of_mem fun {x y} hx hy hxy => by
      have sx := (h.2 x).1 hx
      have sy := (h.2 y).1 hy
      rw [mt_lt_iff sx sy] at hxy
      exact (mt_lt_iff ((hS x).1 sx) ((hS y).1 sy)).2 ((hP x y sx).1 hxy)
  subst hl
  refine List.filterMap_congr fun x hx => ?_
  have sx := (h.2 x).1 hx
  have sx' := (hS x).1 sx
  have hr : rk A B (mt A B x) x.1 = rk A' B' (mt A' B' x) x.1 := by
    rw [rk_meet sx, rk_meet sx']
    unfold rkF; congr 1; ext r
    simp only [mem_filter, mem_univ, true_and]
    exact hP x _ sx
  unfold ltr
  simp only [hr, hO x sx]

end Sec

end QOU.MathlibExt.PL
