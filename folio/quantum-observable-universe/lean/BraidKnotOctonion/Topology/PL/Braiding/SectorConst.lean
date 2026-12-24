-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorWord

set_option autoImplicit false

/-!
# The word of a moving sector is constant between walls

Let the ends of the segments of a sector move with a parameter `s`. While the sector stays in
general position, no sign of the word changes, when the functions whose signs it reads keep their
signs on an interval where they do not vanish (`KeepsSign`). Affine functions do so over every
ordered field, and continuous ones over the reals. So **the word is constant on an interval of
general position** (`word_const`).

The walls, where general position fails, are then crossed one at a time: if the word does not change
across each wall, nor between walls, it is the same at the two ends (`chain`).

## What is a THEOREM here

* `Sec.sign_const_affine` — an affine function without zeros on an interval keeps its sign, over
  every ordered field.
* `Sec.sign_const` — over the reals, a continuous function without zeros does.
* `Sec.word_const` — **the word is constant on an interval of general position.**
* `Sec.chain` — a relation that holds between walls and across each of finitely many walls
  holds from end to end.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Set Filter Topology

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ}

/-- **A continuous function without zeros on an interval keeps its sign.** -/
lemma sign_const {g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hg : ContinuousOn g (Icc a b))
    (hne : ∀ s ∈ Icc a b, g s ≠ 0) : 0 < g a ↔ 0 < g b := by
  constructor
  · intro ha
    by_contra hb; push_neg at hb
    obtain ⟨c, hc, e⟩ := intermediate_value_Icc' hab hg ⟨hb, ha.le⟩
    exact hne c hc e
  · intro hb
    by_contra ha; push_neg at ha
    obtain ⟨c, hc, e⟩ := intermediate_value_Icc hab hg ⟨ha, hb.le⟩
    exact hne c hc e

/-- **An affine function without zeros on an interval keeps its sign.** -/
lemma sign_const_affine {u v a b : 𝕜} (hab : a ≤ b)
    (hne : ∀ s ∈ Icc a b, (1 - s) * u + s * v ≠ 0) :
    0 < (1 - a) * u + a * v ↔ 0 < (1 - b) * u + b * v := by
  -- the zero of an affine function with values `x` at `a` and `y` at `b` of opposite signs
  have key : ∀ x y : 𝕜, x = (1 - a) * u + a * v → y = (1 - b) * u + b * v →
      0 < x - y ∧ 0 ≤ x ∧ y ≤ 0 ∨ x - y < 0 ∧ x ≤ 0 ∧ 0 ≤ y → False := by
    intro x y hx hy h
    have hd : x - y ≠ 0 := by rcases h with h | h; exacts [h.1.ne', h.1.ne]
    have h0 : 0 ≤ x / (x - y) := by
      rcases h with h | h
      exacts [div_nonneg h.2.1 h.1.le, div_nonneg_of_nonpos h.2.1 h.1.le]
    have h1 : x / (x - y) ≤ 1 := by
      rcases h with h | h
      · rw [div_le_one h.1]; linarith
      · rw [div_le_one_of_neg h.1]; linarith
    refine hne (a + x / (x - y) * (b - a)) ⟨by nlinarith, by nlinarith⟩ ?_
    have e : x / (x - y) * (x - y) = x := div_mul_cancel₀ x hd
    rw [hx, hy] at e ⊢
    linear_combination -e
  have ha := hne a ⟨le_rfl, hab⟩
  have hb := hne b ⟨hab, le_rfl⟩
  constructor
  · intro h
    by_contra h'; push_neg at h'
    exact key _ _ rfl rfl (Or.inl ⟨by linarith, h.le, h'⟩)
  · intro h
    by_contra h'; push_neg at h'
    exact key _ _ rfl rfl (Or.inr ⟨by linarith, h', h.le⟩)

variable {A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜} {a b : 𝕜}

/-- A function of the parameter keeps its sign on `[a, b]` when it has no zero there. -/
def KeepsSign (a b : 𝕜) (g : 𝕜 → 𝕜) : Prop := (∀ s ∈ Icc a b, g s ≠ 0) → (0 < g a ↔ 0 < g b)

lemma keepsSign_affine (hab : a ≤ b) {g : 𝕜 → 𝕜} (u v : 𝕜) (hg : ∀ s, g s = (1 - s) * u + s * v) :
    KeepsSign a b g := fun hne => by
  rw [hg, hg]; exact sign_const_affine hab fun s hs => by rw [← hg]; exact hne s hs

lemma dd_self {C : Fin (m + 1) → 𝕜 × 𝕜} {x : Pr m} (h : x.1 = x.2) : dd C x = 0 := by
  simp [dd, h]

/-- **The word is constant on an interval of general position**, when the functions whose signs it
reads keep their signs where they have no zero. -/
theorem word_const (hab : a ≤ b) (kA : ∀ x, KeepsSign a b fun s => dd (A s) x)
    (kB : ∀ x, KeepsSign a b fun s => dd (B s) x)
    (kP : ∀ x y, KeepsSign a b fun s => pq (A s) (B s) x y)
    (kH : ∀ x : Pr m, KeepsSign a b fun s =>
      det2 ((A s x.1).1 - (A s x.2).1, (A s x.1).2 - (A s x.2).2)
        ((B s x.1).1 - (B s x.2).1, (B s x.1).2 - (B s x.2).2))
    (hG : ∀ s ∈ Icc a b, Gen (A s) (B s)) {l l' : List (Pr m)} (hl : IsEv (A a) (B a) l)
    (hl' : IsEv (A b) (B b) l') :
    l.filterMap (ltr (A a) (B a)) = l'.filterMap (ltr (A b) (B b)) := by
  have ha : a ∈ Icc a b := ⟨le_rfl, hab⟩
  have hb : b ∈ Icc a b := ⟨hab, le_rfl⟩
  have hSA : ∀ x : Pr m, x.1 ≠ x.2 → (0 < dd (A a) x ↔ 0 < dd (A b) x) := fun x hx =>
    kA x fun s hs => (hG s hs).startA _ _ hx
  have hSB : ∀ x : Pr m, x.1 ≠ x.2 → (0 < dd (B a) x ↔ 0 < dd (B b) x) := fun x hx =>
    kB x fun s hs => (hG s hs).startB _ _ hx
  refine word_eq_of_signs hl hl' (fun x => ?_) (fun x y hx => ?_) (fun x hx => ?_)
  · by_cases hx : x.1 = x.2
    · simp [SW, dd_self hx]
    · have e1 := hSA x hx
      have e2 := hSB x hx
      have n1 := (hG a ha).startB _ _ hx
      have n2 := (hG b hb).startB _ _ hx
      unfold SW
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨e1.1 h1, lt_of_le_of_ne ?_ n2⟩
        by_contra h; push_neg at h; exact absurd (e2.2 h) (not_lt.2 h2.le)
      · rintro ⟨h1, h2⟩
        refine ⟨e1.2 h1, lt_of_le_of_ne ?_ n1⟩
        by_contra h; push_neg at h; exact absurd (e2.1 h) (not_lt.2 h2.le)
  · have hx' := hx.ne
    by_cases hy : y.1 = y.2
    · simp [pq, dd_self hy]
    by_cases e : y = x
    · subst e; simp [pq, mul_comm]
    by_cases e' : y = x.swap
    · subst e'; simp only [pq, dd, Prod.fst_swap, Prod.snd_swap]; constructor <;> intro h <;>
        linarith
    exact kP x y fun s hs =>
      (hG s hs).pq_ne hx' hy (Ne.symm e) (fun h => e' (by rw [h]; rfl))
  · have hx' := hx.ne
    unfold ov
    have := kH x fun s hs => (hG s hs).height _ _ hx'
    simp only [this]

/-- **Crossing finitely many walls one at a time**: a transitive relation that holds on every
interval without walls, and across each wall between points near it, holds between any two points
off the walls. -/
theorem chain [TopologicalSpace 𝕜] [OrderTopology 𝕜] {R : 𝕜 → 𝕜 → Prop} (Z : Finset 𝕜)
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (hconst : ∀ x y, x ≤ y → (∀ s ∈ Icc x y, s ∉ Z) → R x y)
    (hwall : ∀ z ∈ Z, ∀ᶠ x in 𝓝[<] z, ∀ᶠ y in 𝓝[>] z, R x y) :
    ∀ a b, a ≤ b → a ∉ Z → b ∉ Z → R a b := by
  intro a b hab
  induction hn : (Z.filter fun z => a < z ∧ z < b).card using Nat.strong_induction_on
    generalizing a with
  | _ n ih =>
    intro ha hb
    by_cases hE : (Z.filter fun z => a < z ∧ z < b) = ∅
    · refine hconst a b hab fun s hs hsZ => ?_
      rcases eq_or_lt_of_le hs.1 with e | e
      · exact ha (e ▸ hsZ)
      rcases eq_or_lt_of_le hs.2 with e' | e'
      · exact hb (e' ▸ hsZ)
      have : s ∈ Z.filter fun z => a < z ∧ z < b := Finset.mem_filter.2 ⟨hsZ, e, e'⟩
      rw [hE] at this; exact Finset.notMem_empty _ this
    obtain ⟨z, hz, hmin⟩ := Finset.exists_min_image _ id (Finset.nonempty_iff_ne_empty.2 hE)
    obtain ⟨hzZ, haz, hzb⟩ := Finset.mem_filter.1 hz
    -- points near `z` off the walls
    have hfin : ∀ᶠ s in 𝓝 z, s ∉ Z.erase z := by
      have hc : IsClosed ((Z.erase z : Finset 𝕜) : Set 𝕜) := (Z.erase z).finite_toSet.isClosed
      exact hc.compl_mem_nhds (by simp)
    have hoff : ∀ᶠ s in 𝓝[≠] z, s ∉ Z := by
      filter_upwards [nhdsWithin_le_nhds hfin, self_mem_nhdsWithin] with s h1 h2 h3
      exact h1 (Finset.mem_erase.2 ⟨h2, h3⟩)
    have hL : ∀ᶠ x in 𝓝[<] z, (a < x ∧ x < z) ∧ x ∉ Z ∧ ∀ᶠ y in 𝓝[>] z, R x y := by
      filter_upwards [hwall z hzZ, nhdsWithin_mono _ (fun s (h : s < z) => ne_of_lt h) hoff,
        Ioo_mem_nhdsLT haz] with x h1 h2 h3
      exact ⟨h3, h2, h1⟩
    obtain ⟨x, ⟨hax, hxz⟩, hxZ, hR⟩ := hL.exists
    have hR' : ∀ᶠ y in 𝓝[>] z, R x y ∧ y ∉ Z ∧ z < y ∧ y < b := by
      filter_upwards [hR, nhdsWithin_mono _ (fun s (h : z < s) => ne_of_gt h) hoff,
        Ioo_mem_nhdsGT hzb] with y h1 h2 h3
      exact ⟨h1, h2, h3.1, h3.2⟩
    obtain ⟨y, hxy, hyZ, hzy, hyb⟩ := hR'.exists
    have hax' : R a x := hconst a x hax.le fun s hs hsZ => by
      rcases eq_or_lt_of_le hs.1 with e | e
      · exact ha (e ▸ hsZ)
      have := hmin s (Finset.mem_filter.2 ⟨hsZ, e, by linarith [hs.2]⟩)
      simp only [id] at this; linarith [hs.2]
    have hlt : (Z.filter fun w => y < w ∧ w < b).card < n := by
      rw [← hn]
      refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset fun w hw => ?_).2
        ⟨z, hz, fun h => by linarith [(Finset.mem_filter.1 h).2.1]⟩)
      obtain ⟨h1, h2, h3⟩ := Finset.mem_filter.1 hw
      exact Finset.mem_filter.2 ⟨h1, by linarith, h3⟩
    exact htrans _ _ _ hax' (htrans _ _ _ hxy (ih _ hlt y hyb.le rfl hyZ hb))

end Sec

end QOU.MathlibExt.PL
