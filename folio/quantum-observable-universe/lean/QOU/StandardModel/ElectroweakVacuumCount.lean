import Mathlib.Tactic
import HeckeTemperleyLieb.TLRectGenerators

/-!
# `QOU.StandardModel.ElectroweakVacuumCount` — admissible planar matchings of the carrier object

Towards `dim Hom(𝟙, V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇) = 2` in `Karoubi (TLCat K δ)` at generic `q`
(owner card 2026-12-14, "Yes, as a separate PR"; plan `docs/audits/2026-12-14-vacuum-hom-plan.md`).

A morphism `𝟙 ⟶ p_{a₁} ⊗ ⋯ ⊗ p_{a_k}` is a planar matching of `a₁ + ⋯ + a_k` points followed by
the Jones–Wenzl projectors. A cap joining two points of one block is killed by that block's
projector, so only matchings with no arc inside a block survive (*admissible* matchings). This
file counts them, combinatorially: for the blocks `(1, 3, 5, 7)` there are exactly two, for
`(3, 5, 7)` none.

`admissibleCount fuel l` counts the planar perfect matchings of the points labelled by `l` in which
no arc joins two equal labels: the first point is matched to a later point at odd offset with a
different label, splitting the rest into an inside and an outside that are matched separately.

## Not proved here
That the admissible matchings, composed with the projectors, form a basis of the Hom space (the
spanning half uses the planar-matching basis of `TLRect` and the projector's cap-killing; the
independence half a nondegenerate Gram pairing at generic `q`). Those are the next milestones.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakVacuumCount

/-- Planar perfect matchings of the labelled points with no arc between equal labels; `fuel`
bounds the recursion depth (any `fuel ≥ l.length` gives the true count). -/
def admissibleCount : ℕ → List ℕ → ℕ
  | 0, _ => 0
  | _ + 1, [] => 1
  | f + 1, a :: t =>
      ((List.range t.length).map fun j =>
        if j % 2 = 0 ∧ t.getD j a ≠ a then
          admissibleCount f (t.take j) * admissibleCount f (t.drop (j + 1))
        else 0).sum

/-- The labels of blocks of sizes `bs`: block `i` contributes `bs[i]` points labelled `i`. -/
def blockLabels (bs : List ℕ) : List ℕ :=
  ((List.range bs.length).map fun i => List.replicate (bs.getD i 0) i).flatten

/-- **Two admissible matchings** for the carrier object `V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` (16 points). -/
theorem carrier_admissible_two : admissibleCount 16 (blockLabels [1, 3, 5, 7]) = 2 := by
  decide

/-- **None** without the Hopf carrier: `V₃ ⊗ V₅ ⊗ V₇` (15 points, odd). -/
theorem three_carrier_admissible_zero : admissibleCount 15 (blockLabels [3, 5, 7]) = 0 := by
  decide

/-- Sanity: `V₁ ⊗ V₁` has one (the cup), `V₁^{⊗4}` has two (the Catalan number `C₂`). -/
theorem admissible_small :
    admissibleCount 2 (blockLabels [1, 1]) = 1 ∧ admissibleCount 4 (blockLabels [1, 1, 1, 1]) = 2 := by
  decide

/-! ### H2a: an arc inside a block forces an adjacent arc inside that block

The general fact, *an innermost arc is adjacent*, is on main as
`QOU.HeckeTemperleyLieb.TLRect.exists_adj`: inside an arc `(p, π p)` of a non-crossing matching the
partner of `p + 1` lies strictly inside, so the arc at `p + 1` is shorter, and strong induction on the
arc length ends at an arc `(P, P + 1)`. Since that arc lies inside `[p, π p]`, it lies in any block
containing both ends of the original arc. -/

open RTL.Assoc in
/-- **H2a.** If an arc of a non-crossing fixed-point-free involution of `[0, T)` has both ends in
the block `[lo, hi)`, then some arc joins two adjacent points of that block. -/
theorem block_adj_of_arc {T : ℕ} {π : ℕ → ℕ} (hI : IsInvol T π) (hX : NonCross T π)
    {lo hi p : ℕ} (hp : p < T) (hlt : p < π p) (hlo : lo ≤ p) (hhi : π p < hi) :
    ∃ P, lo ≤ P ∧ P + 1 < hi ∧ π P = P + 1 := by
  obtain ⟨P, h1, h2, h3⟩ :=
    QOU.HeckeTemperleyLieb.TLRect.exists_adj hI hX (π p - p) p hp hlt rfl
  exact ⟨P, by omega, by omega, h3⟩

open RTL RTL.Assoc in
/-- **H2a for diagrams.** For a Temperley–Lieb diagram `d : 0 → N` (a planar matching of `N`
points), an arc with both ends in `[lo, hi)` forces an arc `(P, P + 1)` inside `[lo, hi)`. -/
theorem diagram_block_adj_of_arc {N : ℕ} (d : RTL.TLDiagram 0 N) {lo hi p : ℕ} (hp : p < N)
    (hlt : p < partner d.w p) (hlo : lo ≤ p) (hhi : partner d.w p < hi) :
    ∃ P, lo ≤ P ∧ P + 1 < hi ∧ partner d.w P = P + 1 := by
  have hI := QOU.HeckeTemperleyLieb.TLRect.isInvol_d d
  have hX := QOU.HeckeTemperleyLieb.TLRect.nonCross_d d
  exact block_adj_of_arc hI hX (by omega) hlt hlo hhi

/-! ### H2d: the admissible matchings of the carrier object

In the boundary positions of a diagram `0 → 16` (top points right to left) the blocks of
`V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` are `[0, 7)`, `[7, 12)`, `[12, 15)`, `[15, 16)`. A matching is *admissible*
when no arc has both ends in one block. The argument:

* every point of `[0, 7)` is joined to the right, and their partners decrease;
* so exactly 7 points of `[7, 16)` are joined to the left (the partner map is a bijection from
  `[0, 7)`), and the other 2 are joined to each other;
* every point under that arc is joined inside it (`inside_iff`), so it joins two adjacent points,
  in different blocks: `(11, 12)` or `(14, 15)`;
* the 7 decreasing partners then fill what is left, so the matching is one of two. -/

/-- The block of a boundary position of a diagram `0 → 16`, for the blocks of sizes 7, 5, 3, 1. -/
def carrierBlock (p : ℕ) : ℕ := if p < 7 then 0 else if p < 12 then 1 else if p < 15 then 2 else 3

/-- The admissible matching with the arc `(14, 15)`: `V₁` joined to `V₃`. -/
def carrierPi1 (p : ℕ) : ℕ := if p < 14 then 13 - p else if p = 14 then 15 else 14

/-- The admissible matching with the arc `(11, 12)`: `V₃` joined to `V₅`. -/
def carrierPi2 (p : ℕ) : ℕ :=
  if p < 3 then 15 - p else if p < 11 then 13 - p else if p = 11 then 12 else if p = 12 then 11
  else 15 - p

open RTL.Assoc in
/-- **H2d (combinatorial).** A non-crossing fixed-point-free involution of `[0, 16)` with no arc
inside a block of `(7, 5, 3, 1)` is `carrierPi1` or `carrierPi2`. -/
theorem carrier_matching {π : ℕ → ℕ} (hI : IsInvol 16 π) (hX : NonCross 16 π)
    (hA : ∀ p < 16, carrierBlock (π p) ≠ carrierBlock p) :
    (∀ p < 16, π p = carrierPi1 p) ∨ (∀ p < 16, π p = carrierPi2 p) := by
  have hlt : ∀ p < 16, π p < 16 := fun p hp => (hI p hp).1
  have hpp : ∀ p < 16, π (π p) = p := fun p hp => (hI p hp).2.2
  have hne : ∀ p < 16, π p ≠ p := fun p hp => (hI p hp).2.1
  -- every point of the 7-block goes right
  have hR : ∀ p < 7, 7 ≤ π p := fun p hp => by
    have := hA p (by omega); unfold carrierBlock at this; split_ifs at this <;> omega
  -- and the partners decrease
  have hdec : ∀ p, p + 1 < 7 → π (p + 1) < π p := fun p hp => by
    have h1 := hR p (by omega); have h2 := hR (p + 1) hp
    have hX' := hX p (by omega) (p + 1) (by omega) (by omega) (by omega)
    have hinj : π (p + 1) ≠ π p := fun h => by
      have := congrArg π h; rw [hpp _ (by omega), hpp _ (by omega)] at this; omega
    omega
  -- exactly 7 points of `[7, 16)` go left
  have himg : (Finset.range 7).image π = (Finset.Ico 7 16).filter (fun x => π x < 7) := by
    ext x
    simp only [Finset.mem_image, Finset.mem_range, Finset.mem_filter, Finset.mem_Ico]
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨⟨hR p hp, hlt p (by omega)⟩, by rw [hpp p (by omega)]; exact hp⟩
    · rintro ⟨⟨h1, h2⟩, h3⟩
      exact ⟨π x, h3, hpp x h2⟩
  have hcardL : ((Finset.Ico 7 16).filter (fun x => π x < 7)).card = 7 := by
    rw [← himg, Finset.card_image_of_injOn]
    · simp
    · intro p hp q hq h
      simp only [Finset.coe_range, Set.mem_Iio] at hp hq
      rw [← hpp p (by omega), ← hpp q (by omega), h]
  have hcardI : ((Finset.Ico 7 16).filter (fun x => ¬ π x < 7)).card = 2 := by
    have := Finset.filter_card_add_filter_neg_card_eq_card (s := Finset.Ico 7 16)
      (fun x => π x < 7)
    simp only [Nat.card_Ico] at this
    omega
  -- three inner points are impossible
  have hthree : ∀ a b c, a < b → b < c → 7 ≤ a → c < 16 → 7 ≤ π a → 7 ≤ π b → 7 ≤ π c →
      False := by
    intro a b c hab hbc ha hc h1 h2 h3
    have hsub : ({a, b, c} : Finset ℕ) ⊆ (Finset.Ico 7 16).filter (fun x => ¬ π x < 7) := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      simp only [Finset.mem_filter, Finset.mem_Ico]
      rcases hx with rfl | rfl | rfl <;> omega
    have h3c : ({a, b, c} : Finset ℕ).card = 3 := by
      rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]
    have := Finset.card_le_card hsub
    omega
  -- an inner arc `(a, π a)` with `a < π a`
  obtain ⟨x, hx⟩ : ((Finset.Ico 7 16).filter (fun x => ¬ π x < 7)).Nonempty := by
    rw [← Finset.card_pos, hcardI]; omega
  simp only [Finset.mem_filter, Finset.mem_Ico] at hx
  obtain ⟨⟨hx7, hx16⟩, hxin⟩ := hx
  obtain ⟨a, ha7, ha16, hain, hab, hbin⟩ : ∃ a, 7 ≤ a ∧ a < 16 ∧ 7 ≤ π a ∧ a < π a ∧
      7 ≤ π (π a) := by
    rcases Nat.lt_or_gt_of_ne (hne x hx16) with h | h
    · exact ⟨π x, by omega, hlt x hx16, by rw [hpp x hx16]; omega, by rw [hpp x hx16]; exact h,
        by rw [hpp x hx16]; omega⟩
    · exact ⟨x, hx7, hx16, by omega, h, by rw [hpp x hx16]; omega⟩
  -- it joins adjacent points
  have hadj : π a = a + 1 := by
    by_contra hc
    have hin := (RTL.Assoc.Line.inside_iff hI hX ha16 (show a + 1 < 16 by have := hlt a ha16; omega)
      hab (by omega) (Ne.symm hc)).1 ⟨by omega, by omega⟩
    exact hthree a (a + 1) (π a) (by omega) (by omega) ha7 (hlt a ha16) hain (by omega) hbin
  -- in different blocks
  have hblk := hA a ha16
  rw [hadj] at hblk
  have ha : a = 11 ∨ a = 14 := by unfold carrierBlock at hblk; split_ifs at hblk <;> omega
  have hpa1 : π (a + 1) = a := by rw [← hadj, hpp a ha16]
  -- every other point of `[7, 16)` goes left
  have hout : ∀ z, 7 ≤ z → z < 16 → z ≠ a → z ≠ a + 1 → π z < 7 := fun z h1 h2 h3 h4 => by
    by_contra hc
    rcases Nat.lt_or_gt_of_ne h3 with h | h
    · exact hthree z a (a + 1) h (by omega) h1 (by omega) (by omega) (by omega) (by omega)
    · rcases Nat.lt_or_gt_of_ne h4 with h' | h'
      · omega
      · exact hthree a (a + 1) z (by omega) h' ha7 h2 hain (by rw [hpa1]; omega) (by omega)
  -- the 7 partners avoid the inner pair
  have hav : ∀ p < 7, π p ≠ a ∧ π p ≠ a + 1 := fun p hp => by
    constructor
    · intro h; have := hpp p (by omega); rw [h, hadj] at this; omega
    · intro h; have := hpp p (by omega); rw [h, hpa1] at this; omega
  have d0 : π 1 < π 0 := hdec 0 (by omega)
  have d1 : π 2 < π 1 := hdec 1 (by omega)
  have d2 : π 3 < π 2 := hdec 2 (by omega)
  have d3 : π 4 < π 3 := hdec 3 (by omega)
  have d4 : π 5 < π 4 := hdec 4 (by omega)
  have d5 : π 6 < π 5 := hdec 5 (by omega)
  have r6 := hR 6 (by omega); have l0 := hlt 0 (by omega)
  have v0 := hav 0 (by omega); have v1 := hav 1 (by omega); have v2 := hav 2 (by omega)
  have v3 := hav 3 (by omega); have v4 := hav 4 (by omega); have v5 := hav 5 (by omega)
  have v6 := hav 6 (by omega)
  rcases ha with rfl | rfl
  · -- the arc `(11, 12)`
    right
    have hlow : ∀ p < 7, π p = carrierPi2 p := fun p hp => by
      unfold carrierPi2; interval_cases p <;> simp <;> omega
    intro p hp
    by_cases h7 : p < 7
    · exact hlow p h7
    by_cases h11 : p = 11
    · subst h11; rw [hadj]; rfl
    by_cases h12 : p = 12
    · subst h12; rw [hpa1]; rfl
    have hq := hout p (by omega) hp h11 h12
    have hv := hlow (π p) hq
    rw [hpp p hp] at hv
    unfold carrierPi2 at hv ⊢
    split_ifs at hv ⊢ <;> omega
  · -- the arc `(14, 15)`
    left
    have hlow : ∀ p < 7, π p = carrierPi1 p := fun p hp => by
      unfold carrierPi1; interval_cases p <;> simp <;> omega
    intro p hp
    by_cases h7 : p < 7
    · exact hlow p h7
    by_cases h14 : p = 14
    · subst h14; rw [hadj]; rfl
    by_cases h15 : p = 15
    · subst h15; rw [hpa1]; rfl
    have hq := hout p (by omega) hp h14 h15
    have hv := hlow (π p) hq
    rw [hpp p hp] at hv
    unfold carrierPi1 at hv ⊢
    split_ifs at hv ⊢ <;> omega

/-- `carrierPi1` is a non-crossing fixed-point-free involution of `[0, 16)` with no arc inside a
block. -/
theorem carrierPi1_valid : RTL.Assoc.IsInvol 16 carrierPi1 ∧ RTL.Assoc.NonCross 16 carrierPi1 ∧
    ∀ p < 16, carrierBlock (carrierPi1 p) ≠ carrierBlock p := by
  refine ⟨fun p hp => ?_, fun a ha b hb => ?_, fun p hp => ?_⟩
  · interval_cases p <;> simp [carrierPi1]
  · interval_cases a <;> interval_cases b <;> simp [carrierPi1]
  · interval_cases p <;> simp [carrierPi1, carrierBlock]

/-- `carrierPi2` is a non-crossing fixed-point-free involution of `[0, 16)` with no arc inside a
block. -/
theorem carrierPi2_valid : RTL.Assoc.IsInvol 16 carrierPi2 ∧ RTL.Assoc.NonCross 16 carrierPi2 ∧
    ∀ p < 16, carrierBlock (carrierPi2 p) ≠ carrierBlock p := by
  refine ⟨fun p hp => ?_, fun a ha b hb => ?_, fun p hp => ?_⟩
  · interval_cases p <;> simp [carrierPi2]
  · interval_cases a <;> interval_cases b <;> simp [carrierPi2]
  · interval_cases p <;> simp [carrierPi2, carrierBlock]

end QOU.StandardModel.ElectroweakVacuumCount
