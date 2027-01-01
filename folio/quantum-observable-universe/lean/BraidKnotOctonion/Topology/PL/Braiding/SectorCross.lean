-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorGroup
import BraidKnotOctonion.Topology.PL.Braiding.WordRel

set_option autoImplicit false

/-!
# Crossing a wall: the swaps met at one place

A sector **moves one strand**: the ends of the segments move with a parameter `s`, continuously,
the ends of every strand but `p` stay put, one of the two ends of the sector stays put altogether,
`pq` is affine in `s`, the sector is in general position at `s = 0`, and no two strands are ever
at one point (`Mv`).

Fix a wall `z` and a place `v` inside the sector. The swaps met at `v` when `s = z` are classified
in `Sec.classify`. Just before and just after `z`, these are the swaps whose meeting is near `v`,
and they read words related by braid moves (`group_cross`):

* one swap, alone at its point: the same letter on both sides;
* two swaps at different points: the same two letters, at least two apart, in either order, which
  commute;
* the three swaps of a triple point: `pq` of the three is one number, affine in `s` and zero at `z`,
  so it changes sign at `z`; the three swaps are read in one order before `z` and the reverse after,
  and the two words are the two sides of a braid relation, with realisable signs.

## What is a DEFINITION here

* `Sec.Mv` — a sector that moves one strand.

## What is a THEOREM here

* `Sec.Mv.flip` — `pq` vanishing at `z` changes sign there.
* `Sec.group_cross` — **the swaps met near one place read related words on the two sides of a
  wall.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Set Filter Topology Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [TopologicalSpace 𝕜]
  [OrderTopology 𝕜]

variable {m : ℕ}

/-- **A sector that moves one strand** `p`. -/
structure Mv (A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜) (p : Fin (m + 1)) : Prop where
  cA : ∀ q z, ContinuousAt (fun s => A s q) z
  cB : ∀ q z, ContinuousAt (fun s => B s q) z
  fixA : ∀ s q, q ≠ p → A s q = A 0 q
  fixB : ∀ s q, q ≠ p → B s q = B 0 q
  endfix : (∀ s, A s = A 0) ∨ (∀ s, B s = B 0)
  aff : ∀ s (x y : Pr m), pq (A s) (B s) x y = (1 - s) * pq (A 0) (B 0) x y + s * pq (A 1) (B 1) x y
  gen0 : Gen (A 0) (B 0)
  col : ∀ s ∈ Icc (0 : 𝕜) 1, ∀ t ∈ Icc (0 : 𝕜) 1, ∀ q r,
    pt (A s) (B s) q t = pt (A s) (B s) r t → q = r

variable {A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜} {p : Fin (m + 1)}

namespace Mv

lemma dd_fixA (h : Mv A B p) (s : 𝕜) {x : Pr m} (h1 : x.1 ≠ p) (h2 : x.2 ≠ p) :
    dd (A s) x = dd (A 0) x := by unfold dd; rw [h.fixA s _ h1, h.fixA s _ h2]

lemma dd_fixB (h : Mv A B p) (s : 𝕜) {x : Pr m} (h1 : x.1 ≠ p) (h2 : x.2 ≠ p) :
    dd (B s) x = dd (B 0) x := by unfold dd; rw [h.fixB s _ h1, h.fixB s _ h2]

lemma hend (h : Mv A B p) (z : 𝕜) (q r : Fin (m + 1)) (hqr : q ≠ r) :
    dd (A z) (q, r) ≠ 0 ∨ dd (B z) (q, r) ≠ 0 := by
  rcases h.endfix with hA | hB
  · left; rw [hA z]; exact h.gen0.startA q r hqr
  · right; rw [hB z]; exact h.gen0.startB q r hqr

/-- Swaps not involving `p` are met at distinct places. -/
lemma hfix (h : Mv A B p) (z v : 𝕜) (e f : Pr m) (he : SW (A z) (B z) e)
    (hev : mt (A z) (B z) e = v) (hf : SW (A z) (B z) f) (hfv : mt (A z) (B z) f = v)
    (e1 : e.1 ≠ p) (e2 : e.2 ≠ p) (f1 : f.1 ≠ p) (f2 : f.2 ≠ p) : e = f := by
  have se : SW (A 0) (B 0) e := by
    unfold SW at he ⊢; rw [← h.dd_fixA z e1 e2, ← h.dd_fixB z e1 e2]; exact he
  have sf : SW (A 0) (B 0) f := by
    unfold SW at hf ⊢; rw [← h.dd_fixA z f1 f2, ← h.dd_fixB z f1 f2]; exact hf
  refine h.gen0.mt_inj se sf ?_
  have a : mt (A z) (B z) e = mt (A 0) (B 0) e := by
    unfold mt; rw [h.dd_fixA z e1 e2, h.dd_fixB z e1 e2]
  have b : mt (A z) (B z) f = mt (A 0) (B 0) f := by
    unfold mt; rw [h.dd_fixA z f1 f2, h.dd_fixB z f1 f2]
  rw [← a, ← b, hev, hfv]

/-- **`pq` vanishing at `z` changes sign there.** -/
lemma flip (h : Mv A B p) {z : 𝕜} {x y : Pr m} (hz : pq (A z) (B z) x y = 0) (s : 𝕜) :
    pq (A s) (B s) x y * z = pq (A 0) (B 0) x y * (z - s) := by
  have e1 := h.aff s x y
  have e2 := h.aff z x y
  rw [hz] at e2
  rw [e1]; linear_combination (-s) * e2

lemma cAt (h : Mv A B p) (z : 𝕜) : (∀ q, ContinuousAt (fun s => A s q) z) ∧
    ∀ q, ContinuousAt (fun s => B s q) z :=
  ⟨fun q => h.cA q z, fun q => h.cB q z⟩

end Mv

omit [TopologicalSpace 𝕜] [OrderTopology 𝕜] in
lemma pq_anti {A B : Fin (m + 1) → 𝕜 × 𝕜} (x y : Pr m) : pq A B y x = - pq A B x y := by
  unfold pq; ring

omit [TopologicalSpace 𝕜] [OrderTopology 𝕜] in
/-- Two members of a list ordered strictly by a key are in one order or the other. -/
lemma pw_mem {α : Type*} {f : α → 𝕜} :
    ∀ {l : List α}, l.Pairwise (fun a b => f a < f b) → ∀ {a b : α}, a ∈ l → b ∈ l → a ≠ b →
      f a < f b ∨ f b < f a
  | [], _, _, _, ha, _, _ => absurd ha (by simp)
  | c :: t, h, a, b, ha, hb, hab => by
    rw [List.pairwise_cons] at h
    rcases List.mem_cons.1 ha with rfl | ha' <;> rcases List.mem_cons.1 hb with rfl | hb'
    · exact absurd rfl hab
    · exact Or.inl (h.1 b hb')
    · exact Or.inr (h.1 a ha')
    · exact pw_mem h.2 ha' hb' hab

omit [TopologicalSpace 𝕜] [OrderTopology 𝕜] in
lemma ltr_eq_of {A B : Fin (m + 1) → 𝕜 × 𝕜} {x : Pr m} (h : SW A B x) {n : ℕ} {o : Bool}
    (hr : rkF A B x = n) (ho : ov A B x = o) (hn : n < m) : ltr A B x = some (⟨n, hn⟩, o) := by
  rw [ltr_of_SW h]; simp only [hr, ho]

/-- A finset of strands that can only hold `w` has `w` or nothing. -/
lemma card_filter_le_one {P : Fin (m + 1) → Prop} [DecidablePred P] {w : Fin (m + 1)}
    (h : ∀ r, P r → r = w) : (univ.filter P).card = if P w then 1 else 0 := by
  split_ifs with hw
  · rw [card_eq_one]; refine ⟨w, ?_⟩; ext r
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
    exact ⟨h r, fun e => e ▸ hw⟩
  · rw [card_eq_zero, filter_eq_empty_iff]
    exact fun r _ hr => hw (h r hr ▸ hr)

/-- What holds near a wall `z`, for the swaps met near `v`. -/
def NearG (A B : 𝕜 → Fin (m + 1) → 𝕜 × 𝕜) (z v s : 𝕜) : Prop :=
  (∀ g, SW (A z) (B z) g → SW (A s) (B s) g) ∧
  (∀ g, SW (A s) (B s) g → mt (A z) (B z) g = v → SW (A z) (B z) g) ∧
  (∀ g, SW (A z) (B z) g → ov (A s) (B s) g = ov (A z) (B z) g) ∧
  (∀ g, rkF (A s) (B s) g = (univ.filter fun r => 0 < pq (A z) (B z) g (r, g.2)).card +
      (univ.filter fun r => pq (A z) (B z) g (r, g.2) = 0 ∧ 0 < pq (A s) (B s) g (r, g.2)).card)

lemma ev_nearG (h : Mv A B p) {z v : 𝕜} (hz0 : 0 < z) (hz1 : z < 1) (hv0 : 0 < v) (hv1 : v < 1) :
    ∀ᶠ s in 𝓝 z, NearG A B z v s := by
  obtain ⟨hA, hB⟩ := h.cAt z
  have hcol := h.col z ⟨hz0.le, hz1.le⟩
  refine ((eventually_all.2 fun g => ?_).and ((eventually_all.2 fun g => ?_).and
    ((eventually_all.2 fun g => ?_).and (eventually_all.2 fun g => ev_rkF hA hB g)))).mono
    fun s hs => hs
  · by_cases hg : SW (A z) (B z) g
    · filter_upwards [ev_SW hA hB hg] with s hs _ using hs
    · exact Eventually.of_forall fun _ h' => absurd h' hg
  · by_cases hg : SW (A z) (B z) g
    · exact Eventually.of_forall fun _ _ _ => hg
    by_cases hv : mt (A z) (B z) g = v
    swap
    · exact Eventually.of_forall fun _ _ h' => absurd h' hv
    have h1 : dd (A z) g ≠ 0 := fun e => by
      unfold mt at hv; rw [e, zero_div] at hv; exact hv0.ne hv
    have h2 : dd (B z) g ≠ 0 := fun e => by
      unfold mt at hv; rw [e, sub_zero, div_self h1] at hv; exact hv1.ne' hv
    filter_upwards [ev_not_SW hA hB h1 h2 hg] with s hs h' using absurd h' hs
  · by_cases hg : SW (A z) (B z) g
    · filter_upwards [ev_ov hA hB (det_ne_of_col hcol hg)] with s hs _ using hs
    · exact Eventually.of_forall fun _ h' => absurd h' hg

lemma NearG.ltr {z v s : 𝕜} (hs : NearG A B z v s) {g : Pr m} (hg : SW (A z) (B z) g)
    (hI : Iso (A z) (B z) (mt (A z) (B z) g) g) : ltr (A s) (B s) g = ltr (A z) (B z) g := by
  refine ltr_congr (hs.1 g hg) hg ?_ (hs.2.2.1 g hg)
  rw [hs.2.2.2 g]
  unfold rkF
  rw [add_eq_left, card_eq_zero, filter_eq_empty_iff]
  intro r _ hr
  have hpos := (pq_zero_iff hg r).1 hr.1
  by_cases h1 : r = g.1
  · rw [pq_snd (A := A s) (B := B s) g r (Or.inl h1)] at hr; exact lt_irrefl _ hr.2
  by_cases h2 : r = g.2
  · rw [pq_snd (A := A s) (B := B s) g r (Or.inr h2)] at hr; exact lt_irrefl _ hr.2
  exact hI r h1 h2 hpos

lemma NearG.mem {z v s : 𝕜} (hs : NearG A B z v s) (g : Pr m) :
    (SW (A s) (B s) g ∧ mt (A z) (B z) g = v) ↔ (SW (A z) (B z) g ∧ mt (A z) (B z) g = v) :=
  ⟨fun h => ⟨hs.2.1 g h.1 h.2, h.2⟩, fun h => ⟨hs.1 g h.1, h.2⟩⟩

/-- Two letters at least two apart commute. -/
lemma wordRel_pair {i j : Fin m} {b c : Bool} (h : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    WordRel [(i, b), (j, c)] [(j, c), (i, b)] := by
  rcases h with h | h
  · exact Relation.EqvGen.rel _ _ (by simpa using WordStep.comm [] [] i j b c h)
  · exact (Relation.EqvGen.rel _ _ (by simpa using WordStep.comm [] [] j i c b h)).symm

/-- The number of strands outside a swap near a wall, with one more strand at its point. -/
lemma NearG.rk_third {z v s : 𝕜} (hs : NearG A B z v s) {e : Pr m} {c : Fin (m + 1)}
    (honly : ∀ r, pq (A z) (B z) e (r, e.2) = 0 → r ≠ e.1 → r ≠ e.2 → r = c)
    (hc : pq (A z) (B z) e (c, e.2) = 0) :
    rkF (A s) (B s) e = rkF (A z) (B z) e + if 0 < pq (A s) (B s) e (c, e.2) then 1 else 0 := by
  rw [hs.2.2.2 e]
  congr 1
  rw [card_filter_le_one (w := c)]
  · simp [hc]
  · intro r hr
    by_cases h1 : r = e.1
    · rw [pq_snd (A := A s) (B := B s) e r (Or.inl h1)] at hr; exact absurd hr.2 (lt_irrefl _)
    by_cases h2 : r = e.2
    · rw [pq_snd (A := A s) (B := B s) e r (Or.inr h2)] at hr; exact absurd hr.2 (lt_irrefl _)
    exact honly r hr.1 h1 h2

set_option maxHeartbeats 400000 in
/-- **The swaps met near one place read related words on the two sides of a wall.** -/
theorem group_cross (h : Mv A B p) {z v : 𝕜} (hz0 : 0 < z) (hz1 : z < 1) (hv0 : 0 < v)
    (hv1 : v < 1) :
    ∀ᶠ x in 𝓝[<] z, ∀ᶠ y in 𝓝[>] z, ∀ lx ly : List (Pr m),
      lx.Pairwise (fun a b => mt (A x) (B x) a < mt (A x) (B x) b) →
      (∀ g, g ∈ lx ↔ SW (A x) (B x) g ∧ mt (A z) (B z) g = v) →
      ly.Pairwise (fun a b => mt (A y) (B y) a < mt (A y) (B y) b) →
      (∀ g, g ∈ ly ↔ SW (A y) (B y) g ∧ mt (A z) (B z) g = v) →
      WordRel (lx.filterMap (ltr (A x) (B x))) (ly.filterMap (ltr (A y) (B y))) := by
  have hN := ev_nearG h hz0 hz1 hv0 hv1
  have hcl := classify (A := A z) (B := B z) hv0 hv1 p (h.hend z) (h.hfix z v)
  filter_upwards [nhdsWithin_le_nhds hN, self_mem_nhdsWithin] with x hx (hxz : x < z)
  filter_upwards [nhdsWithin_le_nhds hN, self_mem_nhdsWithin] with y hy (hzy : z < y)
  intro lx ly hlx hmx hly hmy
  have mx := fun g => (hmx g).trans (hx.mem g)
  have my := fun g => (hmy g).trans (hy.mem g)
  have stab : ∀ s, NearG A B z v s → ∀ L : List (Pr m),
      (∀ g ∈ L, SW (A z) (B z) g ∧ Iso (A z) (B z) (mt (A z) (B z) g) g) →
      L.filterMap (ltr (A s) (B s)) = L.filterMap (ltr (A z) (B z)) := fun s hs L hL =>
    List.filterMap_congr fun g hg => hs.ltr (hL g hg).1 (hL g hg).2
  rcases hcl with h0 | ⟨e, hG, hI⟩ | ⟨e, f, hef, hG, hIe, hIf, hP⟩ |
    ⟨u, w', w, hu1, hu2, hw, hA1, hA2, hG, hI3⟩
  · -- no swap
    have ex : lx = [] := List.eq_nil_iff_forall_not_mem.2 fun g hg => h0 g ((mx g).1 hg)
    have ey : ly = [] := List.eq_nil_iff_forall_not_mem.2 fun g hg => h0 g ((my g).1 hg)
    rw [ex, ey]; exact WordRel.refl _
  · -- one swap
    have he := (hG e).2 rfl
    have hIe : Iso (A z) (B z) (mt (A z) (B z) e) e := by rw [he.2]; exact hI
    have hL : ∀ g ∈ [e], SW (A z) (B z) g ∧ Iso (A z) (B z) (mt (A z) (B z) g) g := by
      intro g hg; rw [List.mem_singleton.1 hg]; exact ⟨he.1, hIe⟩
    have ex : lx = [e] := AngRead.eq_of_pairwise_key _ hlx (List.pairwise_singleton _ _)
      fun g => by rw [mx g, hG g, List.mem_singleton]
    have ey : ly = [e] := AngRead.eq_of_pairwise_key _ hly (List.pairwise_singleton _ _)
      fun g => by rw [my g, hG g, List.mem_singleton]
    rw [ex, ey, stab x hx _ hL, stab y hy _ hL]; exact WordRel.refl _
  · -- two swaps at two points
    have he := (hG e).2 (Or.inl rfl)
    have hf := (hG f).2 (Or.inr rfl)
    have hIe' : Iso (A z) (B z) (mt (A z) (B z) e) e := by rw [he.2]; exact hIe
    have hIf' : Iso (A z) (B z) (mt (A z) (B z) f) f := by rw [hf.2]; exact hIf
    have hL : ∀ g ∈ [e, f], SW (A z) (B z) g ∧ Iso (A z) (B z) (mt (A z) (B z) g) g := by
      intro g hg
      rcases List.mem_pair.1 hg with rfl | rfl
      · exact ⟨he.1, hIe'⟩
      · exact ⟨hf.1, hIf'⟩
    have hL' : ∀ g ∈ [f, e], SW (A z) (B z) g ∧ Iso (A z) (B z) (mt (A z) (B z) g) g :=
      fun g hg => hL g (by rcases List.mem_pair.1 hg with rfl | rfl <;> simp)
    have side : ∀ s, NearG A B z v s → ∀ l : List (Pr m),
        l.Pairwise (fun a b => mt (A s) (B s) a < mt (A s) (B s) b) →
        (∀ g, g ∈ l ↔ SW (A z) (B z) g ∧ mt (A z) (B z) g = v) →
        l.filterMap (ltr (A s) (B s)) = [e, f].filterMap (ltr (A z) (B z)) ∨
          l.filterMap (ltr (A s) (B s)) = [f, e].filterMap (ltr (A z) (B z)) := by
      intro s hs l hl hm
      have h1 : e ∈ l := (hm e).2 he
      have h2 : f ∈ l := (hm f).2 hf
      rcases pw_mem hl h1 h2 hef with o | o
      · left
        rw [AngRead.eq_of_pairwise_key _ hl (List.pairwise_pair.2 o) fun g => by
          rw [hm g, hG g]; simp, stab s hs _ hL]
      · right
        rw [AngRead.eq_of_pairwise_key _ hl (List.pairwise_pair.2 o) fun g => by
          rw [hm g, hG g]; simp [or_comm], stab s hs _ hL']
    have hrel : WordRel ([e, f].filterMap (ltr (A z) (B z)))
        ([f, e].filterMap (ltr (A z) (B z))) := by
      simp only [List.filterMap_cons, List.filterMap_nil, ltr_of_SW he.1, ltr_of_SW hf.1]
      apply wordRel_pair
      have hm : mt (A z) (B z) e = mt (A z) (B z) f := he.2.trans hf.2.symm
      rcases lt_or_gt_of_ne hP with o | o
      · right; exact rk_add_two he.1 hf.1 hm (by rw [he.2, hf.2]; exact o)
      · left; exact rk_add_two hf.1 he.1 hm.symm (by rw [he.2, hf.2]; exact o)
    rcases side x hx lx hlx mx with ex | ex <;> rcases side y hy ly hly my with ey | ey <;>
      rw [ex, ey]
    · exact WordRel.refl _
    · exact hrel
    · exact hrel.symm
    · exact WordRel.refl _
  · -- a triple point
    set e1 : Pr m := (u, w') with he1
    set e2 : Pr m := (u, w) with he2
    set e3 : Pr m := (w', w) with he3
    have g1 := (hG e1).2 (Or.inl rfl)
    have g2 := (hG e2).2 (Or.inr (Or.inl rfl))
    have g3 := (hG e3).2 (Or.inr (Or.inr rfl))
    have hQz : pq (A z) (B z) e1 e3 = 0 := (mt_eq_iff g1.1 g3.1).1 (g1.2.trans g3.2.symm)
    have hQ0 : pq (A 0) (B 0) e1 e3 ≠ 0 := h.gen0.pairs e1 e3 hu1 hw hu1 hu2
    have trz := pq_triple (A := A z) (B := B z) u w' w
    have P12 : (pt (A z) (B z) u v).1 = (pt (A z) (B z) w' v).1 := by
      have := pt_meet g1.1; rwa [g1.2] at this
    have at3 : ∀ r, (pt (A z) (B z) r v).1 = (pt (A z) (B z) u v).1 → r = u ∨ r = w' ∨ r = w := by
      intro r hr; by_contra hn; push_neg at hn; exact hI3 r hn.1 hn.2.1 hn.2.2 hr
    set b := rkF (A z) (B z) e1 with hb
    have hb2 : rkF (A z) (B z) e2 = b := by
      rw [hb, ← rk_meet g1.1, ← rk_meet g2.1, g1.2, g2.2]
    have hb3 : rkF (A z) (B z) e3 = b := by
      rw [hb, ← rk_meet g1.1, ← rk_meet g3.1, g1.2, g3.2]
      simp only [rk, e1, e3, P12]
    have hbm : b + 1 < m := by
      have hsub : (univ.filter fun r => 0 < pq (A z) (B z) e1 (r, e1.2)) ⊆
          ((univ.erase u).erase w').erase w := by
        intro r hr
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr
        simp only [Finset.mem_erase, Finset.mem_univ, and_true]
        refine ⟨?_, ?_, ?_⟩
        · rintro rfl
          rw [show ((r, e1.2) : Pr m) = e3.swap from rfl, pq_swap_right, hQz, neg_zero] at hr
          exact lt_irrefl _ hr
        · rintro rfl; rw [pq_snd e1 _ (Or.inr rfl)] at hr; exact lt_irrefl _ hr
        · rintro rfl; rw [pq_snd e1 _ (Or.inl rfl)] at hr; exact lt_irrefl _ hr
      have m1 : w ∈ (univ.erase u).erase w' := by simp [hw.symm, hu2.symm]
      have m2 : w' ∈ univ.erase u := by simp [hu1.symm]
      have hc := Finset.card_le_card hsub
      rw [card_erase_of_mem m1, card_erase_of_mem m2, card_erase_of_mem (Finset.mem_univ u),
        card_univ, Fintype.card_fin] at hc
      have hc' : b ≤ m + 1 - 1 - 1 - 1 := hc
      have := u.isLt; have := w'.isLt; have := w.isLt
      have a1 : u.val ≠ w'.val := fun e => hu1 (Fin.ext e)
      have a2 : u.val ≠ w.val := fun e => hu2 (Fin.ext e)
      have a3 : w'.val ≠ w.val := fun e => hw (Fin.ext e)
      omega
    set o1 := ov (A z) (B z) e1
    set o2 := ov (A z) (B z) e2
    set o3 := ov (A z) (B z) e3
    have hreal : o2 = o1 ∨ o2 = o3 := by
      simp only [o1, o2, o3]
      rw [ov_eq g1.1, ov_eq g2.1, ov_eq g3.1, g1.2, g2.2, g3.2]
      exact decide_triple _ _ _
    have hbm' : b < m := by omega
    set Wp : List (Fin m × Bool) := [(⟨b, hbm'⟩, o1), (⟨b + 1, hbm⟩, o2), (⟨b, hbm'⟩, o3)]
    set Wm : List (Fin m × Bool) := [(⟨b + 1, hbm⟩, o3), (⟨b, hbm'⟩, o2), (⟨b + 1, hbm⟩, o1)]
    have hrel : WordRel Wp Wm := Relation.EqvGen.rel _ _ (by
      simpa using WordStep.braid [] [] ⟨b, hbm'⟩ ⟨b + 1, hbm⟩ rfl o1 o2 o3 hreal)
    -- the third strand of each swap
    have only1 : ∀ r, pq (A z) (B z) e1 (r, e1.2) = 0 → r ≠ e1.1 → r ≠ e1.2 → r = w := by
      intro r hr h1 h2
      have := (pq_zero_iff g1.1 r).1 hr; rw [g1.2] at this
      rcases at3 r this with e | e | e
      · exact absurd e h1
      · exact absurd e h2
      · exact e
    have only2 : ∀ r, pq (A z) (B z) e2 (r, e2.2) = 0 → r ≠ e2.1 → r ≠ e2.2 → r = w' := by
      intro r hr h1 h2
      have := (pq_zero_iff g2.1 r).1 hr; rw [g2.2] at this
      rcases at3 r this with e | e | e
      · exact absurd e h1
      · exact e
      · exact absurd e h2
    have only3 : ∀ r, pq (A z) (B z) e3 (r, e3.2) = 0 → r ≠ e3.1 → r ≠ e3.2 → r = u := by
      intro r hr h1 h2
      have := (pq_zero_iff g3.1 r).1 hr; rw [g3.2] at this
      rcases at3 r (this.trans P12.symm) with e | e | e
      · exact e
      · exact absurd e h1
      · exact absurd e h2
    have c1 : pq (A z) (B z) e1 (w, e1.2) = 0 := by
      rw [show ((w, e1.2) : Pr m) = e3.swap from rfl, pq_swap_right, hQz, neg_zero]
    have c2 : pq (A z) (B z) e2 (w', e2.2) = 0 := by
      rw [show ((w', e2.2) : Pr m) = e3 from rfl, trz.2, hQz]
    have c3 : pq (A z) (B z) e3 (u, e3.2) = 0 := by
      rw [show ((u, e3.2) : Pr m) = e2 from rfl, pq_anti, trz.2, hQz, neg_zero]
    have side : ∀ s, NearG A B z v s → ∀ l : List (Pr m),
        l.Pairwise (fun a b => mt (A s) (B s) a < mt (A s) (B s) b) →
        (∀ g, g ∈ l ↔ SW (A z) (B z) g ∧ mt (A z) (B z) g = v) →
        (0 < pq (A s) (B s) e1 e3 → l.filterMap (ltr (A s) (B s)) = Wp) ∧
          (pq (A s) (B s) e1 e3 < 0 → l.filterMap (ltr (A s) (B s)) = Wm) := by
      intro s hs l hl hm
      have hm' : ∀ g, g ∈ l ↔ g = e1 ∨ g = e2 ∨ g = e3 := fun g => (hm g).trans (hG g)
      have s1 := hs.1 e1 g1.1
      have s2 := hs.1 e2 g2.1
      have s3 := hs.1 e3 g3.1
      have trs := pq_triple (A := A s) (B := B s) u w' w
      have r1 := hs.rk_third only1 c1
      have r2 := hs.rk_third only2 c2
      have r3 := hs.rk_third only3 c3
      have v1 : pq (A s) (B s) e1 (w, e1.2) = - pq (A s) (B s) e1 e3 := by
        rw [show ((w, e1.2) : Pr m) = e3.swap from rfl, pq_swap_right]
      have v2 : pq (A s) (B s) e2 (w', e2.2) = pq (A s) (B s) e1 e3 := by
        rw [show ((w', e2.2) : Pr m) = e3 from rfl, trs.2]
      have v3 : pq (A s) (B s) e3 (u, e3.2) = - pq (A s) (B s) e1 e3 := by
        rw [show ((u, e3.2) : Pr m) = e2 from rfl, pq_anti, trs.2]
      rw [v1, ← hb] at r1; rw [v2, hb2] at r2; rw [v3, hb3] at r3
      have o1' := hs.2.2.1 e1 g1.1
      have o2' := hs.2.2.1 e2 g2.1
      have o3' := hs.2.2.1 e3 g3.1
      constructor
      · intro hQ
        have hQ' : ¬ (0 < - pq (A s) (B s) e1 e3) := by linarith
        simp only [hQ, hQ', if_true, if_false, add_zero] at r1 r2 r3
        have hl' : l = [e1, e2, e3] := by
          refine AngRead.eq_of_pairwise_key _ hl ?_ fun g => by rw [hm' g]; simp
          simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false,
            forall_eq_or_imp, forall_eq, List.Pairwise.nil, and_true, IsEmpty.forall_iff,
            implies_true]
          refine ⟨⟨(mt_lt_iff s1 s2).2 (by rw [trs.1]; exact hQ), (mt_lt_iff s1 s3).2 hQ⟩,
            (mt_lt_iff s2 s3).2 (by rw [trs.2]; exact hQ)⟩
        rw [hl']
        simp only [List.filterMap_cons, List.filterMap_nil, ltr_eq_of s1 r1 o1' hbm',
          ltr_eq_of s2 r2 o2' hbm, ltr_eq_of s3 r3 o3' hbm', Wp]
        rfl
      · intro hQ
        have hQ' : 0 < - pq (A s) (B s) e1 e3 := by linarith
        have hQ'' : ¬ (0 < pq (A s) (B s) e1 e3) := by linarith
        simp only [hQ', hQ'', if_true, if_false, add_zero] at r1 r2 r3
        have hl' : l = [e3, e2, e1] := by
          refine AngRead.eq_of_pairwise_key _ hl ?_ fun g => by rw [hm' g]; simp; tauto
          simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false,
            forall_eq_or_imp, forall_eq, List.Pairwise.nil, and_true, IsEmpty.forall_iff,
            implies_true]
          refine ⟨⟨(mt_lt_iff s3 s2).2 (by rw [pq_anti, trs.2]; exact hQ'),
            (mt_lt_iff s3 s1).2 (by rw [pq_anti]; exact hQ')⟩,
            (mt_lt_iff s2 s1).2 (by rw [pq_anti, trs.1]; exact hQ')⟩
        rw [hl']
        simp only [List.filterMap_cons, List.filterMap_nil, ltr_eq_of s1 r1 o1' hbm,
          ltr_eq_of s2 r2 o2' hbm', ltr_eq_of s3 r3 o3' hbm, Wm]
        rfl
    have fx := h.flip hQz x
    have fy := h.flip hQz y
    rcases lt_or_gt_of_ne hQ0 with hq | hq
    · have qx : pq (A x) (B x) e1 e3 < 0 := lt_of_mul_lt_mul_right
        (by rw [fx, zero_mul]; exact mul_neg_of_neg_of_pos hq (by linarith)) hz0.le
      have qy : 0 < pq (A y) (B y) e1 e3 := lt_of_mul_lt_mul_right
        (by rw [fy, zero_mul]; exact mul_pos_of_neg_of_neg hq (by linarith)) hz0.le
      rw [(side x hx lx hlx mx).2 qx, (side y hy ly hly my).1 qy]; exact hrel.symm
    · have qx : 0 < pq (A x) (B x) e1 e3 := lt_of_mul_lt_mul_right
        (by rw [fx, zero_mul]; exact mul_pos hq (by linarith)) hz0.le
      have qy : pq (A y) (B y) e1 e3 < 0 := lt_of_mul_lt_mul_right
        (by rw [fy, zero_mul]; exact mul_neg_of_pos_of_neg hq (by linarith)) hz0.le
      rw [(side x hx lx hlx mx).1 qx, (side y hy ly hly my).2 qy]; exact hrel

end Sec

end QOU.MathlibExt.PL
