/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLCrossTimes

/-!
# The sorted cut list on a strip (issue #8902, step 3d(iii))

Step 3d(iii) of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. The bend points of an edge track
at time `t` are the values `p.1 * t + p.2` of finitely many lines `p ∈ A` (a line as the pair of its
slope and intercept, so identical lines are one element). Add the lines `0` and `1`. On an open strip
of times containing no crossing time of these lines, sort the lines whose value at one time `t₀` lies
in `(0, 1)` by that value. At **every** time of the strip the list is then strictly increasing, lies in
`(0, 1)`, and contains every line of `A` whose value is in `(0, 1)`.

## What is a THEOREM here

* `cuts_pairwise_lt`, `cuts_mem_Ioo`, `mem_cuts_of_mem_Ioo` — the three properties above.

Over any ordered field.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The value of the line `p` at time `t`. -/
def lv (p : 𝕜 × 𝕜) (t : 𝕜) : 𝕜 := p.1 * t + p.2

/-- The lines of `A` together with the lines `0` and `1`. -/
def withBounds [DecidableEq 𝕜] (A : Finset (𝕜 × 𝕜)) : Finset (𝕜 × 𝕜) := insert (0, 0) (insert (0, 1) A)

/-- **The strip avoids the crossing times** of the lines `A'`. -/
def StripAvoids (A' : Finset (𝕜 × 𝕜)) (a b : 𝕜) : Prop :=
  ∀ p ∈ A', ∀ q ∈ A', p.1 ≠ q.1 → (q.2 - p.2) / (p.1 - q.1) ∉ Ioo a b

section

variable {A' : Finset (𝕜 × 𝕜)} {a b : 𝕜}

omit [IsStrictOrderedRing 𝕜] in
private theorem avoid_sub (h : StripAvoids A' a b) :
    ∀ x ∈ crossTimes (ι := A') (fun p => p.1.1) (fun p => p.1.2), x ∉ Ioo a b := by
  intro x hx
  simp only [crossTimes, Finset.mem_image, Finset.mem_filter] at hx
  obtain ⟨⟨p, q⟩, ⟨_, hpq⟩, rfl⟩ := hx
  exact h p.1 p.2 q.1 q.2 hpq

/-- Lines of the strip keep their order. -/
theorem lv_lt_iff (h : StripAvoids A' a b) {p q : 𝕜 × 𝕜} (hp : p ∈ A') (hq : q ∈ A') {t t' : 𝕜}
    (ht : t ∈ Ioo a b) (ht' : t' ∈ Ioo a b) : lv p t < lv q t ↔ lv p t' < lv q t' :=
  lt_iff_of_avoid (avoid_sub h) ⟨p, hp⟩ ⟨q, hq⟩ ht ht'

/-- Distinct lines of the strip never meet on it. -/
theorem lv_ne (h : StripAvoids A' a b) {p q : 𝕜 × 𝕜} (hp : p ∈ A') (hq : q ∈ A') (hpq : p ≠ q)
    {t : 𝕜} (ht : t ∈ Ioo a b) : lv p t ≠ lv q t := by
  by_cases hm : p.1 = q.1
  · intro he
    apply hpq
    have : p.2 = q.2 := by unfold lv at he; rw [hm] at he; linarith
    exact Prod.ext hm this
  · exact ne_of_avoid (avoid_sub h) (i := ⟨p, hp⟩) (j := ⟨q, hq⟩) hm ht

end

variable [DecidableEq 𝕜] (A : Finset (𝕜 × 𝕜)) (t₀ : 𝕜)

/-- **The cut list**: the lines of `A` with value in `(0, 1)` at `t₀`, sorted by that value. -/
noncomputable def cuts : List (𝕜 × 𝕜) :=
  ((A.filter fun p => 0 < lv p t₀ ∧ lv p t₀ < 1).toList).mergeSort
    fun p q => decide (lv p t₀ ≤ lv q t₀)

variable {A t₀} {a b : 𝕜}

omit [IsStrictOrderedRing 𝕜] [DecidableEq 𝕜] in
theorem mem_cuts {p : 𝕜 × 𝕜} : p ∈ cuts A t₀ ↔ p ∈ A ∧ 0 < lv p t₀ ∧ lv p t₀ < 1 := by
  simp [cuts]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
private theorem mem_withBounds {p : 𝕜 × 𝕜} (hp : p ∈ A) : p ∈ withBounds A := by
  simp [withBounds, hp]

private theorem zero_mem : ((0 : 𝕜), (0 : 𝕜)) ∈ withBounds A := by simp [withBounds]
private theorem one_mem : ((0 : 𝕜), (1 : 𝕜)) ∈ withBounds A := by simp [withBounds]

/-- Values in `(0, 1)` stay in `(0, 1)` across the strip. -/
theorem lv_mem_Ioo_iff (h : StripAvoids (withBounds A) a b) {p : 𝕜 × 𝕜} (hp : p ∈ A)
    {t t' : 𝕜} (ht : t ∈ Ioo a b) (ht' : t' ∈ Ioo a b) :
    (0 < lv p t ∧ lv p t < 1) ↔ (0 < lv p t' ∧ lv p t' < 1) := by
  have h0 := lv_lt_iff h zero_mem (mem_withBounds hp) ht ht'
  have h1 := lv_lt_iff h (mem_withBounds hp) one_mem ht ht'
  simp only [lv, zero_mul, add_zero] at h0 h1 ⊢
  simp only [zero_add] at h0 h1
  rw [h0, h1]

/-- **The cuts lie in `(0, 1)` at every time of the strip.** -/
theorem cuts_mem_Ioo (h : StripAvoids (withBounds A) a b) (ht₀ : t₀ ∈ Ioo a b) {t : 𝕜}
    (ht : t ∈ Ioo a b) {p : 𝕜 × 𝕜} (hp : p ∈ cuts A t₀) : 0 < lv p t ∧ lv p t < 1 := by
  rw [mem_cuts] at hp
  exact (lv_mem_Ioo_iff h hp.1 ht₀ ht).1 hp.2

/-- **Every line of `A` with value in `(0, 1)` is a cut**, at every time of the strip. -/
theorem mem_cuts_of_mem_Ioo (h : StripAvoids (withBounds A) a b) (ht₀ : t₀ ∈ Ioo a b) {t : 𝕜}
    (ht : t ∈ Ioo a b) {p : 𝕜 × 𝕜} (hp : p ∈ A) (hv : 0 < lv p t ∧ lv p t < 1) :
    p ∈ cuts A t₀ :=
  mem_cuts.2 ⟨hp, (lv_mem_Ioo_iff h hp ht ht₀).1 hv⟩

/-- **The cuts are strictly increasing** at every time of the strip. -/
theorem cuts_pairwise_lt (h : StripAvoids (withBounds A) a b) (ht₀ : t₀ ∈ Ioo a b) {t : 𝕜}
    (ht : t ∈ Ioo a b) : (cuts A t₀).Pairwise fun p q => lv p t < lv q t := by
  have hs : (cuts A t₀).Pairwise fun p q => decide (lv p t₀ ≤ lv q t₀) = true :=
    List.sorted_mergeSort (fun _ _ _ h1 h2 => by simp at h1 h2 ⊢; exact h1.trans h2)
      (fun p q => by simpa using le_total (lv p t₀) (lv q t₀)) _
  have hnd : (cuts A t₀).Nodup := (List.mergeSort_perm _ _).nodup_iff.2 (Finset.nodup_toList _)
  have hboth := hs.and hnd
  refine hboth.imp_of_mem fun {p q} hp hq hpq => ?_
  obtain ⟨hle, hne⟩ := hpq
  have hpA := (mem_cuts.1 hp).1
  have hqA := (mem_cuts.1 hq).1
  have hlt : lv p t₀ < lv q t₀ :=
    lt_of_le_of_ne (by simpa using hle)
      (lv_ne h (mem_withBounds hpA) (mem_withBounds hqA) hne ht₀)
  exact (lv_lt_iff h (mem_withBounds hpA) (mem_withBounds hqA) ht₀ ht).1 hlt

end QOU.MathlibExt.PL
