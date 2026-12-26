-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorCross

set_option autoImplicit false

/-!
# Near a wall, the word of a moving sector splits by meeting places

Let a sector move one strand, and fix a wall `z`. Near `z`, a pair that swaps either swaps at `z`,
or ties at one end at `z` (`Rel`). Group the swaps by where they are met at `z`: at a place `v`
inside the sector, at its start `0` or at its end `1`. Two swaps met at different places at `z` are
met in that order near `z`, so the list of swaps near `z` is the list of these groups, place by
place (`split_near`). The groups at places inside the sector are crossed by `group_cross`.

## What is a DEFINITION here

* `Sec.Rel` — the pairs that can swap near `z`.
* `Sec.vals` — the places, inside the sector, where swaps are met at `z`, in order.

## What is a THEOREM here

* `Sec.eq_flatMap_groups` — a list ordered by a key is the list of its groups, key by key.
* `Sec.split_near` — **near a wall, the swaps are read group by group.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Set Filter Topology Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ}

/-- **A list ordered by a key is its groups, key by key.** -/
lemma eq_flatMap_groups {α : Type*} (κ : α → 𝕜) :
    ∀ (V : List 𝕜) (l : List α), l.Pairwise (fun a b => κ a ≤ κ b) → V.Pairwise (· < ·) →
      (∀ a ∈ l, κ a ∈ V) → l = V.flatMap fun v => l.filter fun a => κ a = v
  | [], l, _, _, hV => by
    rw [List.flatMap_nil, List.eq_nil_iff_forall_not_mem]
    exact fun a ha => absurd (hV a ha) (by simp)
  | v :: V, l, hl, hs, hV => by
    rw [List.pairwise_cons] at hs
    have hmin : ∀ a ∈ l, v ≤ κ a := fun a ha => by
      rcases List.mem_cons.1 (hV a ha) with e | e
      · exact e.symm.le
      · exact (hs.1 _ e).le
    -- the members with key `v` come first
    have split : ∀ l' : List α, l'.Pairwise (fun a b => κ a ≤ κ b) → (∀ a ∈ l', v ≤ κ a) →
        l' = l'.filter (fun a => κ a = v) ++ l'.filter (fun a => ¬ κ a = v) := by
      intro l'
      induction l' with
      | nil => intro _ _; rfl
      | cons a t ih =>
        intro hl' hm
        rw [List.pairwise_cons] at hl'
        by_cases ha : κ a = v
        · rw [List.filter_cons_of_pos (by simpa using ha),
            List.filter_cons_of_neg (by simpa using ha), List.cons_append]
          exact congrArg _ (ih hl'.2 fun b hb => hm b (List.mem_cons_of_mem _ hb))
        · have hlt : v < κ a := lt_of_le_of_ne (hm a (by simp)) (Ne.symm ha)
          have h1 : t.filter (fun b => κ b = v) = [] := by
            rw [List.filter_eq_nil_iff]
            intro b hb
            have := hl'.1 b hb
            simp only [decide_eq_true_eq]; intro e; linarith
          have h2 : t.filter (fun b => ¬ κ b = v) = t := by
            rw [List.filter_eq_self]
            intro b hb
            have := hl'.1 b hb
            simp only [decide_eq_true_eq]; intro e; linarith
          rw [List.filter_cons_of_neg (by simpa using ha),
            List.filter_cons_of_pos (by simpa using ha), h1, h2]; rfl
    have hl' : (l.filter fun a => ¬ κ a = v).Pairwise (fun a b => κ a ≤ κ b) :=
      hl.sublist List.filter_sublist
    have hV' : ∀ a ∈ l.filter (fun a => ¬ κ a = v), κ a ∈ V := by
      intro a ha
      rw [List.mem_filter] at ha
      rcases List.mem_cons.1 (hV a ha.1) with e | e
      · exact absurd e (by simpa using ha.2)
      · exact e
    have ih := eq_flatMap_groups κ V _ hl' hs.2 hV'
    rw [List.flatMap_cons]
    conv_lhs => rw [split l hl hmin]
    congr 1
    rw [ih]
    refine List.flatMap_congr fun w hw => ?_
    rw [List.filter_filter]
    congr 1; ext a
    have hwv : w ≠ v := fun e => lt_irrefl v (e ▸ hs.1 w hw)
    by_cases h : κ a = w
    · simp [h, hwv]
    · simp [h]

variable [TopologicalSpace 𝕜] [OrderTopology 𝕜]

variable {A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜} {p : Fin (m + 1)}

/-- **The pairs that can swap near `z`**: swaps at `z`, and pairs tied at one end at `z`. -/
def Rel (A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜) (z : 𝕜) (g : Pr m) : Prop :=
  SW (A z) (B z) g ∨ (0 < dd (A z) g ∧ dd (B z) g = 0) ∨ (dd (A z) g = 0 ∧ dd (B z) g < 0)

lemma Rel.den {z : 𝕜} {g : Pr m} (h : Rel A B z g) : dd (A z) g - dd (B z) g ≠ 0 := by
  rcases h with h | h | h
  · exact h.den_pos.ne'
  · rw [h.2, sub_zero]; exact h.1.ne'
  · rw [h.1, zero_sub]; exact neg_ne_zero.2 h.2.ne

lemma Rel.mt_mem {z : 𝕜} {g : Pr m} (h : Rel A B z g) :
    (SW (A z) (B z) g ∧ 0 < mt (A z) (B z) g ∧ mt (A z) (B z) g < 1) ∨
      mt (A z) (B z) g = 1 ∨ mt (A z) (B z) g = 0 := by
  rcases h with h | h | h
  · exact Or.inl ⟨h, Sec.mt_mem h⟩
  · right; left; unfold mt; rw [h.2, sub_zero, div_self h.1.ne']
  · right; right; unfold mt; rw [h.1, zero_div]

/-- **Near `z`, a pair that swaps is one that can.** -/
lemma ev_rel (h : Mv A B p) (z : 𝕜) : ∀ᶠ s in 𝓝 z, ∀ g, SW (A s) (B s) g → Rel A B z g := by
  obtain ⟨hA, hB⟩ := h.cAt z
  rw [eventually_all]
  intro g
  by_cases hg : g.1 = g.2
  · exact Eventually.of_forall fun s hs => absurd hg hs.ne
  have hend := h.hend z g.1 g.2 hg
  by_cases h1 : dd (A z) g = 0
  · have h2 : dd (B z) g ≠ 0 := hend.resolve_left (not_not.2 h1)
    rcases lt_or_gt_of_ne h2 with h2 | h2
    · exact Eventually.of_forall fun _ _ => Or.inr (Or.inr ⟨h1, h2⟩)
    · filter_upwards [ev_pos (cAt_dd hB g) h2] with s hs hsw
      exact absurd hsw.2 (not_lt.2 hs.le)
  by_cases h2 : dd (B z) g = 0
  · rcases lt_or_gt_of_ne h1 with h1 | h1
    · filter_upwards [ev_neg (cAt_dd hA g) h1] with s hs hsw
      exact absurd hsw.1 (not_lt.2 hs.le)
    · exact Eventually.of_forall fun _ _ => Or.inr (Or.inl ⟨h1, h2⟩)
  by_cases hz : SW (A z) (B z) g
  · exact Eventually.of_forall fun _ _ => Or.inl hz
  filter_upwards [ev_not_SW hA hB h1 h2 hz] with s hs hsw using absurd hsw hs

/-- **Near `z`, pairs met in one order at `z` are met in that order.** -/
lemma ev_order (h : Mv A B p) (z : 𝕜) : ∀ᶠ s in 𝓝 z, ∀ e f, Rel A B z e → Rel A B z f →
    mt (A z) (B z) e < mt (A z) (B z) f → mt (A s) (B s) e < mt (A s) (B s) f := by
  obtain ⟨hA, hB⟩ := h.cAt z
  rw [eventually_all]; intro e
  rw [eventually_all]; intro f
  by_cases he : Rel A B z e
  swap
  · exact Eventually.of_forall fun _ h' => absurd h' he
  by_cases hf : Rel A B z f
  swap
  · exact Eventually.of_forall fun _ _ h' => absurd h' hf
  by_cases hlt : mt (A z) (B z) e < mt (A z) (B z) f
  swap
  · exact Eventually.of_forall fun _ _ _ h' => absurd h' hlt
  filter_upwards [ev_mt_lt hA hB he.den hf.den hlt] with s hs _ _ _ using hs

/-- **The places inside the sector where swaps are met at `z`**, in order. -/
noncomputable def vals (A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜) (z : 𝕜) : List 𝕜 :=
  ((Finset.univ.filter fun g : Pr m => SW (A z) (B z) g).image (mt (A z) (B z))).sort (· ≤ ·)

lemma mem_vals {z v : 𝕜} : v ∈ vals A B z ↔ ∃ g, SW (A z) (B z) g ∧ mt (A z) (B z) g = v := by
  unfold vals
  rw [Finset.mem_sort, Finset.mem_image]
  simp

lemma vals_sorted (z : 𝕜) : (vals A B z).Pairwise (· < ·) := by
  have := List.sortedLT_iff_pairwise.mp <| Finset.sortedLT_sort (((Finset.univ.filter fun g : Pr m => SW (A z) (B z) g).image
    (mt (A z) (B z))))
  unfold vals
  convert this

/-- **Near a wall, the swaps are read group by group**: those met at the start at `z`, then those
met at each place inside, then those met at the end. -/
theorem split_near (h : Mv A B p) (z : 𝕜) : ∀ᶠ s in 𝓝 z, ∀ l : List (Pr m), IsEv (A s) (B s) l →
    l = l.filter (fun g => mt (A z) (B z) g = 0) ++
      (vals A B z).flatMap (fun v => l.filter fun g => mt (A z) (B z) g = v) ++
        l.filter (fun g => mt (A z) (B z) g = 1) := by
  filter_upwards [ev_rel h z, ev_order h z] with s hr ho
  intro l hl
  have hkey : l.Pairwise fun a b => mt (A z) (B z) a ≤ mt (A z) (B z) b := by
    refine hl.1.imp_of_mem fun {a b} ha hb hab => ?_
    by_contra hn; push_neg at hn
    exact lt_asymm hab (ho b a (hr b ((hl.2 b).1 hb)) (hr a ((hl.2 a).1 ha)) hn)
  have hV : (0 :: (vals A B z ++ [1])).Pairwise (· < ·) := by
    rw [List.pairwise_cons, List.pairwise_append]
    refine ⟨fun v hv => ?_, vals_sorted z, List.pairwise_singleton _ _, fun a ha b hb => ?_⟩
    · rcases List.mem_append.1 hv with hv | hv
      · obtain ⟨g, hg, rfl⟩ := mem_vals.1 hv; exact (mt_mem hg).1
      · rw [List.mem_singleton.1 hv]; exact one_pos
    · obtain ⟨g, hg, rfl⟩ := mem_vals.1 ha
      rw [List.mem_singleton.1 hb]; exact (mt_mem hg).2
  have hin : ∀ a ∈ l, mt (A z) (B z) a ∈ 0 :: (vals A B z ++ [1]) := by
    intro a ha
    rcases (hr a ((hl.2 a).1 ha)).mt_mem with ⟨hg, -, -⟩ | e | e
    · exact List.mem_cons_of_mem _ (List.mem_append_left _ (mem_vals.2 ⟨a, hg, rfl⟩))
    · rw [e]; simp
    · rw [e]; simp
  conv_lhs => rw [eq_flatMap_groups _ _ l hkey hV hin]
  simp [List.flatMap_cons, List.flatMap_append, List.append_assoc]

end Sec

end QOU.MathlibExt.PL
