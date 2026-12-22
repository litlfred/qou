import MathlibExt.SchenstedInsertion
import Mathlib.Data.Finset.Prod
import Mathlib.Order.ConditionallyCompleteLattice.Finset
import Mathlib.Data.Nat.Lattice

/-!
# QOU.Mathlib.SchenstedSymmetry — inverting a permutation exchanges `P` and `Q`

A word is read as a finite set `S` of points `(t, x)`: the letter `x` is inserted at time `t`, no
two points sharing a time or a letter. Swapping the coordinates of `S` inverts the word. The
theorem (`tabP_swap`) is that the swap exchanges the insertion tableau and the recording tableau.

The proof follows Viennot. A cell of a row keeps the smallest letter that reached it; a letter
larger than the current one is passed to the next cell, a smaller one replaces it, and the old
letter is bumped to the next row. So the first cell is visited by the points of `S` with no point
of `S` below and to the left (`mins S`), and

* its final letter is the smallest letter, its recorded time the smallest time;
* if `p`, `p'` are consecutive points of `mins S`, the letter of `p` is bumped at the time of `p'`
  (`corners S`);
* the points of `S \ mins S` go on to the next cell of the row.

Each of these descriptions is symmetric under swapping coordinates. Repeating it along the row
(`rowOf`, `timesOf`, `bumps`) and then down the rows (`tabP`, `tabQ`) gives the theorem. That the
description agrees with Schensted insertion is proved by adding the points in the order of time
(`rowInsert_rowOf`, `insertRec_tab`).

All recursions carry a bound `k` on their depth; any `k` above the number of points gives the same
result as insertion.

Pure combinatorics on `ℕ`.

-- Ref: [sagan2001] §3.6 (Viennot's geometric construction); [stanley1999] §7.13
-/

namespace SchenstedSymmetry

open Finset
open Schensted (insertRec rowInsert rowInsert_cons insertWordRec insertWordRecAux)

/-- The points with no other point strictly below and to the left. -/
def mins (S : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) :=
  S.filter fun p => ∀ r ∈ S, ¬ (r.1 < p.1 ∧ r.2 < p.2)

/-- For consecutive points `p`, `p'` of `mins S`, the point (time of `p'`, letter of `p`). -/
def corners (S : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) :=
  ((mins S ×ˢ mins S).filter fun a => (a.1.1 < a.2.1 ∧ a.2.2 < a.1.2) ∧
    ∀ r ∈ mins S, ¬ ((a.1.1 < r.1 ∧ r.1 < a.2.1) ∧ (a.2.2 < r.2 ∧ r.2 < a.1.2))).image
    fun a => (a.2.1, a.1.2)

/-- The smallest letter. -/
noncomputable def minLetter (S : Finset (ℕ × ℕ)) : ℕ := sInf {y | ∃ p ∈ S, p.2 = y}

/-- The smallest time. -/
noncomputable def minTime (S : Finset (ℕ × ℕ)) : ℕ := sInf {y | ∃ p ∈ S, p.1 = y}

/-- The first row of the insertion tableau. -/
noncomputable def rowOf : ℕ → Finset (ℕ × ℕ) → List ℕ
  | 0, _ => []
  | k + 1, S => if S = ∅ then [] else minLetter S :: rowOf k (S \ mins S)

/-- The first row of the recording tableau. -/
noncomputable def timesOf : ℕ → Finset (ℕ × ℕ) → List ℕ
  | 0, _ => []
  | k + 1, S => if S = ∅ then [] else minTime S :: timesOf k (S \ mins S)

/-- The points handed to the next row: (time of the bump, bumped letter). -/
def bumps : ℕ → Finset (ℕ × ℕ) → Finset (ℕ × ℕ)
  | 0, _ => ∅
  | k + 1, S => corners S ∪ bumps k (S \ mins S)

/-- The insertion tableau of a set of points. -/
noncomputable def tabP : ℕ → ℕ → Finset (ℕ × ℕ) → List (List ℕ)
  | _, 0, _ => []
  | m, k + 1, S => if S = ∅ then [] else rowOf m S :: tabP m k (bumps m S)

/-- The recording tableau of a set of points. -/
noncomputable def tabQ : ℕ → ℕ → Finset (ℕ × ℕ) → List (List ℕ)
  | _, 0, _ => []
  | m, k + 1, S => if S = ∅ then [] else timesOf m S :: tabQ m k (bumps m S)

/-! ### Swapping the coordinates -/

/-- The set of points with coordinates exchanged. -/
def flip (S : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) := S.image Prod.swap

@[simp] theorem mem_flip {S : Finset (ℕ × ℕ)} {p : ℕ × ℕ} : p ∈ flip S ↔ p.swap ∈ S := by
  simp only [flip, mem_image]
  constructor
  · rintro ⟨q, hq, rfl⟩; simpa using hq
  · intro h; exact ⟨p.swap, h, Prod.swap_swap p⟩

@[simp] theorem flip_eq_empty {S : Finset (ℕ × ℕ)} : flip S = ∅ ↔ S = ∅ := by simp [flip]

theorem mem_mins {S : Finset (ℕ × ℕ)} {p : ℕ × ℕ} :
    p ∈ mins S ↔ p ∈ S ∧ ∀ r ∈ S, ¬ (r.1 < p.1 ∧ r.2 < p.2) := mem_filter

theorem mem_corners {S : Finset (ℕ × ℕ)} {c : ℕ × ℕ} :
    c ∈ corners S ↔ ∃ p ∈ mins S, ∃ p' ∈ mins S, (p.1 < p'.1 ∧ p'.2 < p.2) ∧
      (∀ r ∈ mins S, ¬ ((p.1 < r.1 ∧ r.1 < p'.1) ∧ (p'.2 < r.2 ∧ r.2 < p.2))) ∧
      c = (p'.1, p.2) := by
  simp only [corners, mem_image, mem_filter, mem_product]
  constructor
  · rintro ⟨⟨p, p'⟩, ⟨⟨hp, hp'⟩, h, hr⟩, rfl⟩; exact ⟨p, hp, p', hp', h, hr, rfl⟩
  · rintro ⟨p, hp, p', hp', h, hr, rfl⟩; exact ⟨(p, p'), ⟨⟨hp, hp'⟩, h, hr⟩, rfl⟩

theorem mins_flip (S : Finset (ℕ × ℕ)) : mins (flip S) = flip (mins S) := by
  ext ⟨a, b⟩
  simp only [mem_mins, mem_flip, Prod.swap_prod_mk]
  refine and_congr_right fun _ => ⟨fun h r hr hlt => ?_, fun h r hr hlt => ?_⟩
  · exact h r.swap (by simpa using hr) ⟨hlt.2, hlt.1⟩
  · exact h r.swap hr ⟨hlt.2, hlt.1⟩

theorem corners_flip (S : Finset (ℕ × ℕ)) : corners (flip S) = flip (corners S) := by
  have key : ∀ (S : Finset (ℕ × ℕ)) (c : ℕ × ℕ), c ∈ corners S → c.swap ∈ corners (flip S) := by
    intro S c hc
    obtain ⟨p, hp, p', hp', h, hr, rfl⟩ := mem_corners.mp hc
    refine mem_corners.mpr ⟨p'.swap, ?_, p.swap, ?_, ⟨h.2, h.1⟩, fun r hrm hlt => ?_, rfl⟩
    · rw [mins_flip]; simpa using hp'
    · rw [mins_flip]; simpa using hp
    · rw [mins_flip, mem_flip] at hrm
      exact hr r.swap hrm ⟨hlt.2, hlt.1⟩
  have hff : ∀ S : Finset (ℕ × ℕ), flip (flip S) = S := fun S => by ext p; simp
  ext c
  rw [mem_flip]
  refine ⟨fun h => ?_, fun h => by simpa using key S _ h⟩
  have := key (flip S) c h
  rwa [hff] at this

theorem sdiff_flip (S T : Finset (ℕ × ℕ)) : flip S \ flip T = flip (S \ T) := by
  ext p; simp

theorem minLetter_flip (S : Finset (ℕ × ℕ)) : minLetter (flip S) = minTime S := by
  unfold minLetter minTime
  congr 1
  ext y
  constructor
  · rintro ⟨p, hp, rfl⟩; exact ⟨p.swap, mem_flip.mp hp, rfl⟩
  · rintro ⟨p, hp, rfl⟩; exact ⟨p.swap, by simpa using hp, rfl⟩

theorem rowOf_flip : ∀ (k : ℕ) (S : Finset (ℕ × ℕ)), rowOf k (flip S) = timesOf k S
  | 0, _ => rfl
  | k + 1, S => by
      simp only [rowOf, timesOf, flip_eq_empty, minLetter_flip, mins_flip, sdiff_flip,
        rowOf_flip k]

theorem bumps_flip : ∀ (k : ℕ) (S : Finset (ℕ × ℕ)), bumps k (flip S) = flip (bumps k S)
  | 0, _ => by simp [bumps, flip]
  | k + 1, S => by
      simp only [bumps, corners_flip, mins_flip, sdiff_flip, bumps_flip k]
      ext p; simp

/-- **Symmetry.** Exchanging times and letters exchanges the two tableaux. -/
theorem tabP_flip : ∀ (m k : ℕ) (S : Finset (ℕ × ℕ)), tabP m k (flip S) = tabQ m k S
  | _, 0, _ => rfl
  | m, k + 1, S => by
      simp only [tabP, tabQ, flip_eq_empty, rowOf_flip, bumps_flip, tabP_flip m k]

/-! ### The description agrees with insertion -/

/-- No two points share a time, no two share a letter. -/
def IsWord (S : Finset (ℕ × ℕ)) : Prop :=
  (∀ p ∈ S, ∀ r ∈ S, p.1 = r.1 → p = r) ∧ ∀ p ∈ S, ∀ r ∈ S, p.2 = r.2 → p = r

theorem IsWord.subset {S T : Finset (ℕ × ℕ)} (h : IsWord S) (hT : T ⊆ S) : IsWord T :=
  ⟨fun p hp r hr => h.1 p (hT hp) r (hT hr), fun p hp r hr => h.2 p (hT hp) r (hT hr)⟩

theorem IsWord.flip {S : Finset (ℕ × ℕ)} (h : IsWord S) : IsWord (flip S) := by
  refine ⟨fun p hp r hr e => ?_, fun p hp r hr e => ?_⟩
  · exact Prod.swap_injective (h.2 _ (mem_flip.mp hp) _ (mem_flip.mp hr) e)
  · exact Prod.swap_injective (h.1 _ (mem_flip.mp hp) _ (mem_flip.mp hr) e)

theorem minLetter_mem {S : Finset (ℕ × ℕ)} (h : S.Nonempty) : ∃ p ∈ S, p.2 = minLetter S := by
  obtain ⟨p, hp⟩ := h
  exact Nat.sInf_mem (s := {y | ∃ p ∈ S, p.2 = y}) ⟨p.2, p, hp, rfl⟩

theorem minLetter_le {S : Finset (ℕ × ℕ)} {p : ℕ × ℕ} (h : p ∈ S) : minLetter S ≤ p.2 :=
  Nat.sInf_le ⟨p, h, rfl⟩

theorem minTime_mem {S : Finset (ℕ × ℕ)} (h : S.Nonempty) : ∃ p ∈ S, p.1 = minTime S := by
  obtain ⟨p, hp⟩ := h
  exact Nat.sInf_mem (s := {y | ∃ p ∈ S, p.1 = y}) ⟨p.1, p, hp, rfl⟩

theorem minTime_le {S : Finset (ℕ × ℕ)} {p : ℕ × ℕ} (h : p ∈ S) : minTime S ≤ p.1 :=
  Nat.sInf_le ⟨p, h, rfl⟩

theorem mins_subset (S : Finset (ℕ × ℕ)) : mins S ⊆ S := filter_subset _ _

/-- The point with the smallest letter is in `mins S`. -/
theorem mem_mins_of_minLetter {S : Finset (ℕ × ℕ)} {p : ℕ × ℕ} (hp : p ∈ S)
    (h : p.2 = minLetter S) : p ∈ mins S :=
  mem_mins.mpr ⟨hp, fun r hr hlt => by have := minLetter_le hr; omega⟩

theorem card_sdiff_mins_lt {S : Finset (ℕ × ℕ)} (h : S.Nonempty) : (S \ mins S).card < S.card := by
  obtain ⟨p, hp, hpm⟩ := minLetter_mem h
  exact card_lt_card ⟨sdiff_subset, fun hs => (mem_sdiff.mp (hs hp)).2 (mem_mins_of_minLetter hp hpm)⟩

/-- A bumped point has the time of a point of `S` and the letter of an earlier point. -/
theorem bumps_spec : ∀ (k : ℕ) (S : Finset (ℕ × ℕ)) (c : ℕ × ℕ), c ∈ bumps k S →
    (∃ p' ∈ S, p'.1 = c.1) ∧ ∃ p ∈ S, p.2 = c.2 ∧ p.1 < c.1
  | 0, _, _, h => by simp [bumps] at h
  | k + 1, S, c, h => by
      rcases mem_union.mp h with h | h
      · obtain ⟨p, hp, p', hp', hlt, _, rfl⟩ := mem_corners.mp h
        exact ⟨⟨p', mins_subset S hp', rfl⟩, p, mins_subset S hp, rfl, hlt.1⟩
      · obtain ⟨⟨p', hp', e⟩, p, hp, e'⟩ := bumps_spec k _ c h
        exact ⟨⟨p', (mem_sdiff.mp hp').1, e⟩, p, (mem_sdiff.mp hp).1, e'⟩

theorem mins_anti {S : Finset (ℕ × ℕ)} (hS : IsWord S) {p r : ℕ × ℕ} (hp : p ∈ mins S)
    (hr : r ∈ mins S) (h : p.1 < r.1) : r.2 < p.2 := by
  have h1 := (mem_mins.mp hr).2 p (mins_subset S hp)
  have h2 : p.2 ≠ r.2 := fun e => by
    rw [hS.2 p (mins_subset S hp) r (mins_subset S hr) e] at h; omega
  omega

theorem bumps_time_inj : ∀ (k : ℕ) (S : Finset (ℕ × ℕ)), IsWord S →
    ∀ c ∈ bumps k S, ∀ d ∈ bumps k S, c.1 = d.1 → c = d
  | 0, _, _ => fun c h => by simp [bumps] at h
  | k + 1, S, hS => by
      have mixed : ∀ c ∈ corners S, ∀ d ∈ bumps k (S \ mins S), c.1 ≠ d.1 := by
        intro c hc d hd e
        obtain ⟨p, hp, p', hp', _, _, rfl⟩ := mem_corners.mp hc
        obtain ⟨⟨r, hr, hre⟩, _⟩ := bumps_spec k _ d hd
        have hr' := mem_sdiff.mp hr
        have := hS.1 p' (mins_subset S hp') r hr'.1 (e.trans hre.symm)
        exact hr'.2 (this ▸ hp')
      intro c hc d hd e
      rcases mem_union.mp hc with hc | hc <;> rcases mem_union.mp hd with hd | hd
      · obtain ⟨p, hp, p', hp', h, hb, rfl⟩ := mem_corners.mp hc
        obtain ⟨r, hr, r', hr', h', hb', rfl⟩ := mem_corners.mp hd
        have e1 : p' = r' := hS.1 _ (mins_subset S hp') _ (mins_subset S hr') e
        subst e1
        have hpr : p = r := by
          refine hS.1 _ (mins_subset S hp) _ (mins_subset S hr) ?_
          rcases Nat.lt_trichotomy p.1 r.1 with hlt | heq | hlt
          · exact absurd ⟨⟨hlt, h'.1⟩, h'.2, mins_anti hS hp hr hlt⟩ (hb r hr)
          · exact heq
          · exact absurd ⟨⟨hlt, h.1⟩, h.2, mins_anti hS hr hp hlt⟩ (hb' p hp)
        rw [hpr]
      · exact absurd e (mixed c hc d hd)
      · exact absurd e.symm (mixed d hd c hc)
      · exact bumps_time_inj k _ (hS.subset sdiff_subset) c hc d hd e

theorem IsWord.bumps {S : Finset (ℕ × ℕ)} (hS : IsWord S) (k : ℕ) : IsWord (bumps k S) := by
  refine ⟨bumps_time_inj k S hS, fun c hc d hd e => ?_⟩
  refine Prod.swap_injective (bumps_time_inj k _ hS.flip c.swap ?_ d.swap ?_ e) <;>
    rw [bumps_flip, mem_flip] <;> simpa

theorem card_bumps_lt {S : Finset (ℕ × ℕ)} (hS : IsWord S) (h : S.Nonempty) (k : ℕ) :
    (bumps k S).card < S.card := by
  obtain ⟨m, hm, hmt⟩ := minTime_mem h
  have h1 : (SchenstedSymmetry.bumps k S).image Prod.fst ⊆ (S.image Prod.fst).erase m.1 := by
    intro t ht
    obtain ⟨c, hc, rfl⟩ := mem_image.mp ht
    obtain ⟨⟨p', hp', e⟩, p, hp, _, hlt⟩ := bumps_spec k S c hc
    refine mem_erase.mpr ⟨?_, mem_image.mpr ⟨p', hp', e⟩⟩
    have := minTime_le hp
    omega
  have h2 : ((SchenstedSymmetry.bumps k S).image Prod.fst).card = (SchenstedSymmetry.bumps k S).card :=
    card_image_of_injOn fun c hc d hd e => bumps_time_inj k S hS c hc d hd e
  have h3 := card_le_card h1
  rw [h2, card_erase_of_mem (mem_image_of_mem _ hm)] at h3
  have h4 : (S.image Prod.fst).card ≤ S.card := card_image_le
  have h5 : 0 < S.card := h.card_pos
  omega

section Step

variable {S : Finset (ℕ × ℕ)} {t x : ℕ}

theorem minTime_insert (h : S.Nonempty) (ht : ∀ p ∈ S, p.1 < t) :
    minTime (insert (t, x) S) = minTime S := by
  obtain ⟨m, hm, hmt⟩ := minTime_mem h
  obtain ⟨r, hr, hrt⟩ := minTime_mem (insert_nonempty (t, x) S)
  have h1 := minTime_le (mem_insert_of_mem (b := (t, x)) hm)
  rcases mem_insert.mp hr with rfl | hr
  · have := ht m hm; simp only at hrt; omega
  · have := minTime_le hr; omega

theorem minLetter_insert_lt (hx : x < minLetter S) : minLetter (insert (t, x) S) = x := by
  obtain ⟨r, hr, hrt⟩ := minLetter_mem (insert_nonempty (t, x) S)
  have h1 := minLetter_le (mem_insert_self (t, x) S)
  rcases mem_insert.mp hr with rfl | hr
  · exact hrt.symm
  · have := minLetter_le hr; simp only at h1; omega

theorem minLetter_insert_gt (h : S.Nonempty) (hx : minLetter S < x) :
    minLetter (insert (t, x) S) = minLetter S := by
  obtain ⟨m, hm, hmt⟩ := minLetter_mem h
  obtain ⟨r, hr, hrt⟩ := minLetter_mem (insert_nonempty (t, x) S)
  have h1 := minLetter_le (mem_insert_of_mem (b := (t, x)) hm)
  rcases mem_insert.mp hr with rfl | hr
  · simp only at hrt; omega
  · have := minLetter_le hr; omega

theorem mins_insert_lt (ht : ∀ p ∈ S, p.1 < t) (hx : ∀ p ∈ S, x < p.2) :
    mins (insert (t, x) S) = insert (t, x) (mins S) := by
  ext p
  simp only [mem_mins, mem_insert]
  constructor
  · rintro ⟨rfl | hp, h⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨hp, fun r hr => h r (Or.inr hr)⟩
  · rintro (rfl | ⟨hp, h⟩)
    · refine ⟨Or.inl rfl, ?_⟩
      rintro r (rfl | hr) hlt
      · exact lt_irrefl _ hlt.1
      · have := hx r hr; simp only at hlt; omega
    · refine ⟨Or.inr hp, ?_⟩
      rintro r (rfl | hr) hlt
      · have := ht p hp; simp only at hlt; omega
      · exact h r hr hlt

theorem mins_insert_gt (ht : ∀ p ∈ S, p.1 < t) (hx : ∃ p ∈ S, p.2 < x) :
    mins (insert (t, x) S) = mins S := by
  obtain ⟨m, hm, hmx⟩ := hx
  ext p
  simp only [mem_mins, mem_insert]
  constructor
  · rintro ⟨rfl | hp, h⟩
    · exact absurd ⟨ht m hm, hmx⟩ (h m (Or.inr hm))
    · exact ⟨hp, fun r hr => h r (Or.inr hr)⟩
  · rintro ⟨hp, h⟩
    refine ⟨Or.inr hp, ?_⟩
    rintro r (rfl | hr) hlt
    · have := ht p hp; simp only at hlt; omega
    · exact h r hr hlt

theorem corners_insert_gt (ht : ∀ p ∈ S, p.1 < t) (hx : ∃ p ∈ S, p.2 < x) :
    corners (insert (t, x) S) = corners S := by
  ext c; simp only [mem_corners, mins_insert_gt ht hx]

/-- A new smallest letter bumps the previous smallest letter. -/
theorem corners_insert_lt (hS : IsWord S) (h : S.Nonempty) (ht : ∀ p ∈ S, p.1 < t)
    (hx : ∀ p ∈ S, x < p.2) :
    corners (insert (t, x) S) = insert (t, minLetter S) (corners S) := by
  obtain ⟨m, hm, hml⟩ := minLetter_mem h
  have hmm := mem_mins_of_minLetter hm hml
  ext c
  rw [mem_insert, mem_corners, mem_corners, mins_insert_lt ht hx]
  constructor
  · rintro ⟨p, hp, p', hp', hlt, hb, rfl⟩
    rcases mem_insert.mp hp with rfl | hp
    · exfalso
      rcases mem_insert.mp hp' with rfl | hp'
      · exact lt_irrefl _ hlt.1
      · have := ht p' (mins_subset S hp'); have := hlt.1; simp only at this; omega
    rcases mem_insert.mp hp' with rfl | hp'
    · left
      have hpS := mins_subset S hp
      have hle := minLetter_le hpS
      rcases Nat.lt_or_ge (minLetter S) p.2 with hlt' | hge
      · exfalso
        refine hb m (mem_insert_of_mem hmm) ⟨⟨?_, ht m hm⟩, hx m hm, by omega⟩
        rcases Nat.lt_trichotomy p.1 m.1 with h1 | h1 | h1
        · exact h1
        · have := hS.1 p hpS m hm h1; subst this; omega
        · exact absurd ⟨h1, by omega⟩ ((mem_mins.mp hp).2 m hm)
      · exact Prod.ext rfl (by simp only; omega)
    · exact Or.inr ⟨p, hp, p', hp', hlt, fun r hr => hb r (mem_insert_of_mem hr), rfl⟩
  · rintro (rfl | ⟨p, hp, p', hp', hlt, hb, rfl⟩)
    · refine ⟨m, mem_insert_of_mem hmm, (t, x), mem_insert_self _ _, ⟨ht m hm, hx m hm⟩, ?_,
        by rw [hml]⟩
      intro r hr hlt
      rcases mem_insert.mp hr with rfl | hr
      · exact lt_irrefl _ hlt.1.2
      · have := minLetter_le (mins_subset S hr); omega
    · refine ⟨p, mem_insert_of_mem hp, p', mem_insert_of_mem hp', hlt, ?_, rfl⟩
      intro r hr hlt'
      rcases mem_insert.mp hr with rfl | hr
      · have := ht p' (mins_subset S hp'); have := hlt'.1.2; simp only at this; omega
      · exact hb r hr hlt'

end Step

theorem mins_singleton (p : ℕ × ℕ) : mins {p} = {p} := by
  ext r
  simp only [mem_mins, mem_singleton]
  constructor
  · exact fun h => h.1
  · rintro rfl; exact ⟨rfl, by rintro _ rfl h; exact lt_irrefl _ h.1⟩

theorem corners_singleton (p : ℕ × ℕ) : corners {p} = ∅ := by
  refine eq_empty_of_forall_notMem fun c hc => ?_
  obtain ⟨a, ha, b, hb, h, _⟩ := mem_corners.mp hc
  rw [mins_singleton, mem_singleton] at ha hb
  subst ha; subst hb; exact lt_irrefl _ h.1

theorem rowOf_empty (k : ℕ) : rowOf k ∅ = [] := by cases k <;> simp [rowOf]
theorem timesOf_empty (k : ℕ) : timesOf k ∅ = [] := by cases k <;> simp [timesOf]
theorem rowOf_succ (k : ℕ) {S : Finset (ℕ × ℕ)} (h : S ≠ ∅) :
    rowOf (k + 1) S = minLetter S :: rowOf k (S \ mins S) := if_neg h
theorem timesOf_succ (k : ℕ) {S : Finset (ℕ × ℕ)} (h : S ≠ ∅) :
    timesOf (k + 1) S = minTime S :: timesOf k (S \ mins S) := if_neg h
theorem corners_empty : corners ∅ = ∅ := rfl
theorem bumps_empty : ∀ k : ℕ, bumps k ∅ = ∅
  | 0 => rfl
  | k + 1 => by rw [bumps, corners_empty, empty_sdiff, bumps_empty k, empty_union]

/-- **One letter in one row.** Adding a point later than all the others inserts its letter into the
first row; either the row grows at that time, or the bumped letter becomes a new point for the next
row. -/
theorem rowInsert_rowOf : ∀ (k : ℕ) (S : Finset (ℕ × ℕ)) (t x : ℕ), IsWord S → S.card < k →
    (∀ p ∈ S, p.1 < t) → (∀ p ∈ S, p.2 ≠ x) →
    (rowInsert (rowOf k S) x).1 = rowOf k (insert (t, x) S) ∧
      (((rowInsert (rowOf k S) x).2 = none ∧
          timesOf k (insert (t, x) S) = timesOf k S ++ [t] ∧
          bumps k (insert (t, x) S) = bumps k S) ∨
        ∃ y, (rowInsert (rowOf k S) x).2 = some y ∧
          timesOf k (insert (t, x) S) = timesOf k S ∧
          bumps k (insert (t, x) S) = insert (t, y) (bumps k S))
  | 0, _, _, _, _, h, _, _ => absurd h (Nat.not_lt_zero _)
  | k + 1, S, t, x, hS, hk, ht, hx => by
      rcases S.eq_empty_or_nonempty with rfl | hne
      · have e : insert (t, x) (∅ : Finset (ℕ × ℕ)) = {(t, x)} := rfl
        have hl : minLetter {(t, x)} = x := by
          obtain ⟨r, hr, h⟩ := minLetter_mem (singleton_nonempty (t, x))
          rw [mem_singleton.mp hr] at h; exact h.symm
        have hm : minTime {(t, x)} = t := by
          obtain ⟨r, hr, h⟩ := minTime_mem (singleton_nonempty (t, x))
          rw [mem_singleton.mp hr] at h; exact h.symm
        rw [e, rowOf_empty, timesOf_empty, bumps_empty]
        refine ⟨?_, Or.inl ⟨rfl, ?_, ?_⟩⟩
        · rw [rowOf, if_neg (singleton_ne_empty _), hl, mins_singleton, sdiff_self, bot_eq_empty, rowOf_empty]
          rfl
        · rw [timesOf, if_neg (singleton_ne_empty _), hm, mins_singleton, sdiff_self, bot_eq_empty,
            timesOf_empty]
          rfl
        · rw [bumps, corners_singleton, mins_singleton, sdiff_self, bot_eq_empty, bumps_empty, empty_union]
      · have hne0 : S ≠ ∅ := hne.ne_empty
        have hnotmem : (t, x) ∉ S := fun h => lt_irrefl _ (ht _ h)
        obtain ⟨m, hm, hml⟩ := minLetter_mem hne
        rw [rowOf_succ k hne0, rowOf_succ k (insert_ne_empty _ _), timesOf_succ k hne0,
          timesOf_succ k (insert_ne_empty _ _), bumps, bumps, minTime_insert hne ht,
          rowInsert_cons]
        rcases Nat.lt_or_ge x (minLetter S) with hlt | hge
        · have hlt' : ∀ p ∈ S, x < p.2 := fun p hp => lt_of_lt_of_le hlt (minLetter_le hp)
          have hrest : insert (t, x) S \ mins (insert (t, x) S) = S \ mins S := by
            rw [mins_insert_lt ht hlt']
            ext p
            simp only [mem_sdiff, mem_insert, not_or]
            constructor
            · rintro ⟨h1 | h1, h2, h3⟩
              · exact absurd h1 h2
              · exact ⟨h1, h3⟩
            · rintro ⟨h1, h2⟩
              exact ⟨Or.inr h1, fun e => hnotmem (e ▸ h1), h2⟩
          rw [if_pos hlt, hrest, minLetter_insert_lt hlt]
          exact ⟨rfl, Or.inr ⟨minLetter S, rfl, rfl, by
            rw [corners_insert_lt hS hne ht hlt', insert_union]⟩⟩
        · have hgt : minLetter S < x := lt_of_le_of_ne hge fun e => hx m hm (hml.trans e)
          have hgt' : ∃ p ∈ S, p.2 < x := ⟨m, hm, by omega⟩
          have hrest : insert (t, x) S \ mins (insert (t, x) S) = insert (t, x) (S \ mins S) := by
            rw [mins_insert_gt ht hgt', insert_sdiff_of_notMem _
              (fun h => hnotmem (mins_subset S h))]
          have hc := card_sdiff_mins_lt hne
          obtain ⟨h1, h2⟩ := rowInsert_rowOf k (S \ mins S) t x (hS.subset sdiff_subset) (by omega)
            (fun p hp => ht p (mem_sdiff.mp hp).1) (fun p hp => hx p (mem_sdiff.mp hp).1)
          rw [if_neg (by omega), hrest, minLetter_insert_gt hne hgt, corners_insert_gt ht hgt']
          refine ⟨by rw [h1], ?_⟩
          rcases h2 with ⟨h2, h3, h4⟩ | ⟨y, h2, h3, h4⟩
          · exact Or.inl ⟨h2, by rw [h3]; rfl, by rw [h4]⟩
          · exact Or.inr ⟨y, h2, by rw [h3], by rw [h4, union_insert]⟩

theorem tab_empty (m k : ℕ) : tabP m k ∅ = [] ∧ tabQ m k ∅ = [] := by
  cases k <;> simp [tabP, tabQ]

/-- **One letter in the whole tableau.** -/
theorem insertRec_tab (m : ℕ) : ∀ (k : ℕ) (S : Finset (ℕ × ℕ)) (t x : ℕ), IsWord S →
    S.card < k → S.card < m → (∀ p ∈ S, p.1 < t) → (∀ p ∈ S, p.2 ≠ x) →
    insertRec (tabP m k S) (tabQ m k S) x t
      = (tabP m k (insert (t, x) S), tabQ m k (insert (t, x) S))
  | 0, _, _, _, _, h, _, _, _ => absurd h (Nat.not_lt_zero _)
  | k + 1, S, t, x, hS, hk, hm, ht, hx => by
      obtain ⟨h1, h2⟩ := rowInsert_rowOf m S t x hS hm ht hx
      rcases S.eq_empty_or_nonempty with rfl | hne
      · rw [(tab_empty m (k + 1)).1, (tab_empty m (k + 1)).2, tabP, tabQ,
          if_neg (insert_ne_empty _ _), if_neg (insert_ne_empty _ _), ← h1]
        rw [rowOf_empty, timesOf_empty, bumps_empty] at h2
        rcases h2 with ⟨_, h3, h4⟩ | ⟨y, h3, _⟩
        · rw [h3, h4, (tab_empty m k).1, (tab_empty m k).2, rowOf_empty]
          rfl
        · simp at h3
      · have hc := card_bumps_lt hS hne m
        rw [tabP, tabQ, tabP, tabQ, if_neg hne.ne_empty, if_neg hne.ne_empty,
          if_neg (insert_ne_empty _ _), if_neg (insert_ne_empty _ _), insertRec, h1]
        rcases h2 with ⟨h2, h3, h4⟩ | ⟨y, h2, h3, h4⟩
        · rw [h2, h3, h4]; rfl
        · have ht' : ∀ p ∈ bumps m S, p.1 < t := fun p hp => by
            obtain ⟨⟨r, hr, e⟩, _⟩ := bumps_spec m S p hp
            exact e ▸ ht r hr
          have hx' : ∀ p ∈ bumps m S, p.2 ≠ y := fun p hp e => by
            have hw : IsWord (insert (t, x) S) := by
              refine ⟨fun a ha b hb e => ?_, fun a ha b hb e => ?_⟩ <;>
                rcases mem_insert.mp ha with rfl | ha <;> rcases mem_insert.mp hb with rfl | hb
              · rfl
              · exact absurd e.symm (ht b hb).ne
              · exact absurd e (ht a ha).ne
              · exact hS.1 a ha b hb e
              · rfl
              · exact absurd e.symm (hx b hb)
              · exact absurd e (hx a ha)
              · exact hS.2 a ha b hb e
            have := (hw.bumps m).2 p (h4 ▸ mem_insert_of_mem hp) (t, y)
              (h4 ▸ mem_insert_self _ _) e
            exact lt_irrefl t (by simpa [this] using ht' p hp)
          rw [h2, h3, h4]
          have ih := insertRec_tab m k (bumps m S) t y (hS.bumps m) (by omega) (by omega) ht' hx'
          simp only [List.headD_cons, List.tail_cons, ih]

/-- The points of a word whose letters are inserted at times `s, s + 1, …`. -/
def points : List ℕ → ℕ → Finset (ℕ × ℕ)
  | [], _ => ∅
  | x :: w, s => insert (s, x) (points w (s + 1))

theorem mem_points : ∀ (w : List ℕ) (s : ℕ) (p : ℕ × ℕ),
    p ∈ points w s ↔ ∃ i, w[i]? = some p.2 ∧ p.1 = s + i
  | [], s, p => by simp [points]
  | x :: w, s, p => by
      rw [points, mem_insert, mem_points w (s + 1) p]
      constructor
      · rintro (rfl | ⟨i, h, e⟩)
        · exact ⟨0, by simp, rfl⟩
        · exact ⟨i + 1, by simpa using h, by omega⟩
      · rintro ⟨i, h, e⟩
        cases i with
        | zero =>
            left
            simp only [List.getElem?_cons_zero, Option.some.injEq] at h
            exact Prod.ext (by simpa using e) h.symm
        | succ i => exact Or.inr ⟨i, by simpa using h, by omega⟩

theorem insertWordRecAux_tab (m : ℕ) : ∀ (w : List ℕ) (s : ℕ) (S : Finset (ℕ × ℕ)), IsWord S →
    S.card + w.length < m → (∀ p ∈ S, p.1 < s) → w.Nodup → (∀ p ∈ S, p.2 ∉ w) →
    insertWordRecAux w s (tabP m m S) (tabQ m m S)
      = (tabP m m (S ∪ points w s), tabQ m m (S ∪ points w s))
  | [], s, S, _, _, _, _, _ => by simp [insertWordRecAux, points]
  | x :: w, s, S, hS, hm, ht, hw, hx => by
      simp only [List.length_cons] at hm
      have hx' : ∀ p ∈ S, p.2 ≠ x := fun p hp e => hx p hp (e ▸ List.mem_cons_self)
      rw [insertWordRecAux, insertRec_tab m m S s x hS (by omega) (by omega) ht hx', points,
        union_insert, ← insert_union]
      refine insertWordRecAux_tab m w (s + 1) (insert (s, x) S) ?_ ?_ ?_ hw.of_cons ?_
      · refine ⟨fun a ha b hb e => ?_, fun a ha b hb e => ?_⟩ <;>
          rcases mem_insert.mp ha with rfl | ha <;> rcases mem_insert.mp hb with rfl | hb
        · rfl
        · exact absurd e.symm (ht b hb).ne
        · exact absurd e (ht a ha).ne
        · exact hS.1 a ha b hb e
        · rfl
        · exact absurd e.symm (hx' b hb)
        · exact absurd e (hx' a ha)
        · exact hS.2 a ha b hb e
      · have := card_insert_le (s, x) S; omega
      · intro p hp
        rcases mem_insert.mp hp with rfl | hp
        · exact Nat.lt_succ_self s
        · exact Nat.lt_succ_of_lt (ht p hp)
      · intro p hp
        rcases mem_insert.mp hp with rfl | hp
        · exact (List.nodup_cons.mp hw).1
        · exact fun h => hx p hp (List.mem_cons_of_mem _ h)

/-- Insertion of a word without repeated letters, in terms of its points. -/
theorem insertWordRec_eq_tab (w : List ℕ) (hw : w.Nodup) (m : ℕ) (hm : w.length < m) :
    insertWordRec w = (tabP m m (points w 0), tabQ m m (points w 0)) := by
  have h := insertWordRecAux_tab m w 0 ∅ ⟨by simp, by simp⟩ (by simpa using hm) (by simp) hw
    (by simp)
  rwa [(tab_empty m m).1, (tab_empty m m).2, empty_union] at h

/-- **Schützenberger's symmetry.** If two words without repeated letters are inverse to each other
(`x` is the letter of `w` at place `i` exactly when `i` is the letter of `w'` at place `x`), then
`P(w') = Q(w)` and `Q(w') = P(w)`. -/
theorem insertWordRec_inverse (w w' : List ℕ) (hw : w.Nodup) (hw' : w'.Nodup)
    (h : ∀ i x : ℕ, w[i]? = some x ↔ w'[x]? = some i) :
    insertWordRec w' = ((insertWordRec w).2, (insertWordRec w).1) := by
  set m := w.length + w'.length + 1
  have hp : points w' 0 = flip (points w 0) := by
    ext ⟨a, b⟩
    simp only [mem_flip, mem_points, Prod.swap_prod_mk, Nat.zero_add, exists_eq_right']
    exact (h b a).symm
  have hff : flip (flip (points w 0)) = points w 0 := by ext p; simp
  rw [insertWordRec_eq_tab w hw m (by omega), insertWordRec_eq_tab w' hw' m (by omega), hp,
    tabP_flip, ← tabP_flip m m (flip (points w 0)), hff]

end SchenstedSymmetry
