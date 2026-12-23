/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.FoldedSheets
import BraidKnotOctonion.Topology.PL.LinkDiagram.Halves

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The link diagram of the boundary of a Seifert surface

Let a Seifert surface be in general position over the plane, and let its boundary be cut into the halves of the edges of a link diagram
(`Cut.On`). Then the halves are the strands of the sheets of the surface (`Cut.On.strands`), and the interior edges of the surface are given
with the triangles at both sides (`Cut.On.edgeData`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram
open scoped Topology

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface L}

namespace Generic

variable (hS : S.Generic)
include hS

/-- A point inside of an edge is no vertex. -/
lemma ne_P_of_ed {T : S.T} {k : Fin 3} {x : ℝ × ℝ} (hx : x ∈ S.ed T k) (v : S.V) : x ≠ S.P v := by
  rintro rfl
  have h := openSegment_subset_segment ℝ _ _ hx
  by_cases h1 : v = S.tri T k
  · subst h1; exact S.tri_ne T k (hS.P_injective (left_mem_openSegment_iff.1 hx))
  · by_cases h2 : v = S.tri T (k + 1)
    · subst h2; exact S.tri_ne T k (hS.P_injective (right_mem_openSegment_iff.1 hx))
    · exact hS.notMem_segment (S.tri_ne T k) h1 h2 h

/-- Two different edges with a common inner point have no common end. -/
lemma ends_ne {T T' : S.T} {k j : Fin 3} {x : ℝ × ℝ} (hx : x ∈ S.ed T k) (hx' : x ∈ S.ed T' j)
    (hne : s(S.tri T k, S.tri T (k + 1)) ≠ s(S.tri T' j, S.tri T' (j + 1))) :
    S.tri T k ≠ S.tri T' j ∧ S.tri T k ≠ S.tri T' (j + 1) := by
  have h := openSegment_subset_segment ℝ _ _ hx
  have h' := openSegment_subset_segment ℝ _ _ hx'
  have n1 := S.tri_ne T k
  have n2 := S.tri_ne T' j
  constructor <;> intro e
  · rw [← e] at h' hne n2
    exact hS.ne_P_of_ed hx _ (hS.eq_P_of_common n1 n2 (fun h => hne (by rw [h])) h h')
  · rw [← e] at h' hne n2
    rw [segment_symm] at h'
    exact hS.ne_P_of_ed hx _ (hS.eq_P_of_common n1 n2.symm (fun h => hne (by rw [h, Sym2.eq_swap])) h h')

/-- At a crossing of two edges the heights are different. -/
lemma ht_ne_cross {T T' : S.T} {k j : Fin 3} {x : ℝ × ℝ} (hx : x ∈ S.ed T k) (hx' : x ∈ S.ed T' j)
    (hne : s(S.tri T k, S.tri T (k + 1)) ≠ s(S.tri T' j, S.tri T' (j + 1))) : S.ht T x ≠ S.ht T' x := fun e => by
  obtain ⟨h1, h2⟩ := hS.ends_ne hx hx' hne
  have h3 := congrFun (hS.wt_eq (hS.ed_subset hx) (hS.ed_subset hx') e) (S.tri T k)
  obtain ⟨p1, -, -⟩ := hS.ed_coord hx
  obtain ⟨-, -, p3⟩ := hS.ed_coord hx'
  rw [wt_tri] at h3
  by_cases h4 : ∃ i, S.tri T' i = S.tri T k
  · obtain ⟨i, hi⟩ := h4
    rw [← hi, wt_tri] at h3
    have : i = j ∨ i = j + 1 ∨ i = j + 2 := (by decide : ∀ j i : Fin 3, i = j ∨ i = j + 1 ∨ i = j + 2) j i
    rcases this with rfl | rfl | rfl
    · exact h1 hi.symm
    · exact h2 hi.symm
    · rw [p3] at h3; exact p1.ne' h3
  · push_neg at h4
    rw [wt_of_notMem h4] at h3
    exact p1.ne' h3

end Generic

namespace Cut

variable {Φ : Type*} (C : S.Cut Φ)

lemma ne_pair {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) (f : Φ) :
    s(S.tri T k, S.tri T (k + 1)) ≠ s(S.tri (C.tr f) (C.ix f), S.tri (C.tr f) (C.ix f + 1)) := fun e => by
  rcases dart_of_pair e with ⟨h1, h2⟩ | h1
  · exact C.bd f T' l (by rw [h1, h2]; exact h)
  · exact C.bd f T k h1.symm

variable (hS : S.Generic)
include hS

/-- **A strand crosses an interior edge**: near the crossing it has points inside of the triangle. -/
lemma cross_enter {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) {f : Φ} {x : ℝ × ℝ} (hx : x ∈ S.ed T k)
    (hf : x ∈ openSegment ℝ (C.t f) (C.h f)) {O : Set (ℝ × ℝ)} (hO : O ∈ 𝓝 x) :
    ∃ z ∈ O, z ∈ openSegment ℝ (C.t f) (C.h f) ∧ z ∈ S.Rg T := by
  have hxf := C.mem_ed_of_open hf
  have hne := C.ne_pair h f
  obtain ⟨-, -, h0⟩ := hS.ed_coord hx
  -- the strand is not on the line of the edge
  have hlin : ∀ (p : ℝ × ℝ) (s : ℝ), S.bary T (k + 2) (x + s • (p - x)) = s * S.bary T (k + 2) p := fun p s => by
    have : x + s • (p - x) = (1 - s) • x + s • p := by module
    rw [this, bary_affine T _ _ _ (by ring), h0]; ring
  have hd : S.bary T (k + 2) (C.h f) ≠ 0 := fun e => by
    have hline : side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) (C.h f) = 0 := by
      rw [bary_eq_side, div_eq_zero_iff] at e; exact e.resolve_right (hS.ar_ne T)
    -- then both ends of the edge of the strand are on this line
    have hx0 : side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) x = 0 := Generic.side_segment (openSegment_subset_segment ℝ _ _ hx)
    obtain ⟨s, h1, h2, e1⟩ := C.exists_ln (openSegment_subset_segment ℝ _ _ hf)
    have hs : s ≠ C.β f := by
      rintro rfl
      have hxh : x = C.h f := e1
      rw [hxh] at hf
      have h3 := right_mem_openSegment_iff.1 hf
      have := C.lt f
      have h4 : (C.β f - C.α f) • (S.P (S.tri (C.tr f) (C.ix f + 1)) - S.P (S.tri (C.tr f) (C.ix f))) = 0 := by
        have := sub_eq_zero.2 h3.symm
        rw [← this]; unfold t Cut.h ln; module
      rcases smul_eq_zero.1 h4 with h4 | h4
      · linarith
      · exact S.tri_ne (C.tr f) (C.ix f) (hS.P_injective (sub_eq_zero.1 h4)).symm
    have ha := (hS.ends_ne hxf hx hne.symm)
    refine hS.coll _ _ _ (S.tri_ne T k) ha.1.symm ha.2.symm ?_
    set A := S.P (S.tri (C.tr f) (C.ix f))
    set B := S.P (S.tri (C.tr f) (C.ix f + 1))
    have ex : ∀ s : ℝ, side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) (S.ln (C.tr f) (C.ix f) s) =
        (1 - s) * side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) A + s * side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) B := fun s => by
      simp only [ln, side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, A, B]; ring
    have e2 : side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) (S.ln (C.tr f) (C.ix f) (C.β f)) = 0 := hline
    rw [e1, ex] at hx0
    rw [ex] at e2
    generalize side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) A = a at *
    generalize side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) B = b at *
    have h3 : (s - C.β f) * a = 0 := by linear_combination C.β f * (-hx0) + s * e2
    exact (mul_eq_zero.1 h3).resolve_left (sub_ne_zero.2 hs)
  -- move along the strand
  have hc : ∀ c : ℝ, Filter.Tendsto (fun s : ℝ => x + (s * c) • (C.h f - x)) (𝓝[>] 0) (𝓝 x) := fun c => by
    have : Continuous fun s : ℝ => x + (s * c) • (C.h f - x) := by fun_prop
    have h := this.tendsto 0
    simp only [zero_mul, zero_smul, add_zero] at h
    exact h.mono_left nhdsWithin_le_nhds
  have hon : ∀ c : ℝ, ∀ᶠ s : ℝ in 𝓝[>] 0, x + (s * c) • (C.h f - x) ∈ openSegment ℝ (C.t f) (C.h f) := fun c => by
    obtain ⟨a, b, ha, hb, hab, rfl⟩ := hf
    have h1 : Filter.Tendsto (fun s : ℝ => s * c) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun s : ℝ => s * c := by fun_prop
      have h := this.tendsto 0
      rw [zero_mul] at h; exact h.mono_left nhdsWithin_le_nhds
    have hb1 : b < 1 := by linarith
    have hU : {r : ℝ | 0 < (1 - r) * a ∧ 0 < (1 - r) * b + r} ∈ 𝓝 (0 : ℝ) := by
      refine IsOpen.mem_nhds ?_ ⟨by simpa using ha, by simpa using hb⟩
      have o1 : IsOpen {r : ℝ | 0 < (1 - r) * a} := isOpen_lt continuous_const (by fun_prop)
      have o2 : IsOpen {r : ℝ | 0 < (1 - r) * b + r} := isOpen_lt continuous_const (by fun_prop)
      exact o1.inter o2
    filter_upwards [h1.eventually hU] with s hs
    exact ⟨_, _, hs.1, hs.2, by linear_combination (1 - s * c) * hab, by module⟩
  have fin : ∀ c : ℝ, 0 < c * S.bary T (k + 2) (C.h f) → ∃ z ∈ O, z ∈ openSegment ℝ (C.t f) (C.h f) ∧ z ∈ S.Rg T := fun c hc0 => by
    obtain ⟨s, h1, h2, h3, h4⟩ := (((hc c).eventually hO).and ((hon c).and (((hc c).eventually (hS.near_edge hx)).and self_mem_nhdsWithin))).exists
    refine ⟨_, h1, h2, h3.2 ?_⟩
    rw [hlin, mul_assoc]; exact mul_pos h4 hc0
  rcases lt_or_gt_of_ne hd with h1 | h1
  · exact fin (-1) (by linarith)
  · exact fin 1 (by linarith)

/-- At an interior edge the strand is above the triangle if it is above the edge. -/
lemma abv_cross {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) {f : Φ} {x : ℝ × ℝ} (hx : x ∈ S.ed T k)
    (hf : x ∈ openSegment ℝ (C.t f) (C.h f)) : C.abv f T = true ↔ S.ht T x < S.ht (C.tr f) x := by
  rcases lt_or_gt_of_ne (hS.ht_ne_cross hx (C.mem_ed_of_open hf) (C.ne_pair h f)) with h1 | h1
  · obtain ⟨z, h2, h3, h4⟩ := C.cross_enter hS h hx hf (Generic.ht_lt_near h1)
    exact iff_of_true ((C.abv_iff hS (openSegment_subset_segment ℝ _ _ h3) h4).2 h2) h1
  · obtain ⟨z, h2, h3, h4⟩ := C.cross_enter hS h hx hf (Generic.ht_lt_near h1)
    exact iff_of_false (fun h => ((C.abv_iff hS (openSegment_subset_segment ℝ _ _ h3) h4).1 h).not_gt h2) h1.not_gt

end Cut

variable {W X : Type*} [Finite W]

namespace Cut

variable {C : S.Cut (W × Bool)} (hS : S.Generic)

/-- **The interior edges** with the triangles at both sides. -/
noncomputable def edgeData (hn : ∀ (e : S.IE) f, C.t f ∉ S.ed e.1.1 e.1.2 ∧ C.h f ∉ S.ed e.1.1 e.1.2) : EdgeData (C.sheets hS) S.IE where
  l := fun e => e.1.1
  r := fun e => e.op
  u := fun e => S.P (S.tri e.1.1 e.1.2)
  w := fun e => S.P (S.tri e.1.1 (e.1.2 + 1))
  edge := fun x T₀ T₁ h => h
  interior := fun e x hx hxZ => by
    obtain ⟨l, hl⟩ := e.exists_opp
    exact interior hS hl (sheets_Z hS hxZ).1 hx ⟨e, hx, rfl, rfl⟩
  ne := fun e h => S.tri_ne _ _ (hS.P_injective h)
  mem_closure := fun e x hx => by
    obtain ⟨l, hl⟩ := e.exists_opp
    exact ⟨hS.Rc_subset_closure _ (hS.ed_subset hx), hS.Rc_subset_closure _ (hS.ed_subset (T := e.op) (k := l) (hl.ed_eq ▸ hx))⟩
  node := fun e x hx f hf => by
    obtain ⟨l, hl⟩ := e.exists_opp
    have ho : x ∈ openSegment ℝ (C.t f) (C.h f) :=
      mem_openSegment_of_ne_left_right (fun h => (hn e f).1 (h ▸ hx)) (fun h => (hn e f).2 (h ▸ hx)) hf
    refine ⟨ho, ?_⟩
    change side (C.t f) (C.h f) _ ≠ 0
    unfold t h
    rw [side_ln]
    obtain ⟨h1, h2⟩ := hS.ends_ne hx (C.mem_ed_of_open ho) (C.ne_pair hl f)
    exact mul_ne_zero (sub_pos.2 (C.lt f)).ne' (hS.coll _ _ _ (S.tri_ne _ _) h1.symm h2.symm)
  abv_eq := fun e x hx f hf => by
    obtain ⟨l, hl⟩ := e.exists_opp
    have ho : x ∈ openSegment ℝ (C.t f) (C.h f) :=
      mem_openSegment_of_ne_left_right (fun h => (hn e f).1 (h ▸ hx)) (fun h => (hn e f).2 (h ▸ hx)) hf
    have h1 := C.abv_cross hS hl hx ho
    have h2 := C.abv_cross hS hl.symm (x := x) (hl.ed_eq ▸ hx) ho
    rw [← hS.ht_opp hl hx, ← h1] at h2
    exact Bool.eq_iff_iff.2 h2.symm
  pass := fun e x hx f hf _ O hO => by
    obtain ⟨l, hl⟩ := e.exists_opp
    have ho : x ∈ openSegment ℝ (C.t f) (C.h f) :=
      mem_openSegment_of_ne_left_right (fun h => (hn e f).1 (h ▸ hx)) (fun h => (hn e f).2 (h ▸ hx)) hf
    exact ⟨C.cross_enter hS hl hx ho hO, C.cross_enter hS hl.symm (x := x) (hl.ed_eq ▸ hx) ho hO⟩

variable (C) in
/-- **The strands are the halves of the edges of a link diagram.** -/
structure On (D : Shadow W X) (m : W → ℝ × ℝ) (ε : X → Bool) : Prop where
  mid : D.Mid m
  tE : ∀ f, C.t f = D.tl m f
  hE : ∀ f, C.h f = D.hd m f
  same : ∀ v, C.tr (v, false) = C.tr (v, true)
  top : ∀ v, S.ht (C.tr (v, true)) (D.r (D.σ v)) = S.ht (C.tr (D.σ v, false)) (D.r (D.σ v))
  mid_ed : ∀ v, m v ∈ S.ed (C.tr (v, false)) (C.ix (v, false))
  higher : ∀ x, S.ht (C.tr (und D.a D.c ε x, false)) (m (ovr D.a D.c ε x)) < S.ht (C.tr (ovr D.a D.c ε x, false)) (m (ovr D.a D.c ε x))

namespace On

variable {D : Shadow W X} {m : W → ℝ × ℝ} {ε : X → Bool} (H : C.On D m ε)
include H hS

lemma mid_und (x : X) : m (und D.a D.c ε x) = m (ovr D.a D.c ε x) := by
  unfold und ovr; cases ε x
  exacts [H.mid.cross x, (H.mid.cross x).symm]

/-- **Near a crossing** the triangles above a height between the two strands are quiet apart from the strand above. -/
theorem cut (x : X) : ∃ (B : Finset S.T), ∃ O ∈ 𝓝 (m (ovr D.a D.c ε x)), ∀ p ∈ O, p ≠ m (ovr D.a D.c ε x) →
    (∀ i, p ∈ openSegment ℝ (C.t (ovr D.a D.c ε x, i)) (C.h (ovr D.a D.c ε x, i)) → ∃ T₀ ∈ B, (C.sheets hS).Boundary p T₀ (ovr D.a D.c ε x, i) ∧
      ∀ T, T ∉ B → (C.sheets hS).Ev p (fun y => y ∉ S.Rg T) ∨ (C.abv (ovr D.a D.c ε x, i) T = true ∧ ∀ T' ∈ B, (C.sheets hS).Lt p T T')) ∧
    ((∀ i, p ∉ segment ℝ (C.t (ovr D.a D.c ε x, i)) (C.h (ovr D.a D.c ε x, i))) → (C.sheets hS).Quiet B p) := by
  have hlt := H.higher x
  have hmu := H.mid_und hS x
  have hum := H.mid_ed (und D.a D.c ε x)
  rw [hmu] at hum
  have hom := H.mid_ed (ovr D.a D.c ε x)
  -- a strand through the crossing
  have hat : ∀ f : W × Bool, m (ovr D.a D.c ε x) ∈ segment ℝ (C.t f) (C.h f) → f.1 = ovr D.a D.c ε x ∨ f.1 = und D.a D.c ε x := by
    intro f hf
    rw [H.tE, H.hE] at hf
    rcases H.mid.at_m hf with h | ⟨y, h⟩
    · exact Or.inl h
    · right
      unfold ovr at h; unfold und
      cases hx : ε x <;> rw [hx] at h <;> simp only [Bool.false_eq_true, if_false, if_true] at h ⊢ <;> rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact absurd h1.symm (D.ac_ne' _ _)
      · rw [h2, D.c_injective h1]
      · rw [h2, D.a_injective h1]
      · exact absurd h1 (D.ac_ne' _ _)
  set o := ovr D.a D.c ε x
  set u := und D.a D.c ε x
  set c := m o
  have hso : ∀ i, C.tr (o, i) = C.tr (o, false) := fun i => by cases i; exacts [rfl, (H.same o).symm]
  have hsu : ∀ i, C.tr (u, i) = C.tr (u, false) := fun i => by cases i; exacts [rfl, (H.same u).symm]
  have hcP := hS.ne_P_of_ed hom
  -- the height between
  obtain ⟨z₀, hz1, hz2⟩ : ∃ z₀ ∈ Ioo (S.ht (C.tr (u, false)) c) (S.ht (C.tr (o, false)) c), ∀ T, S.ht T c ≠ z₀ := by
    obtain ⟨z, h1, h2⟩ := ((Ioo_infinite hlt).diff (finite_range fun T => S.ht T c)).nonempty
    exact ⟨z, h1, fun T h => h2 ⟨T, h⟩⟩
  -- the edges through the crossing
  have hedge : ∀ T k, c ∈ segment ℝ (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) → ∀ T' l, ¬ S.Opp T T' k l := by
    intro T k h T' l ho
    have hne : s(S.tri (C.tr (o, false)) (C.ix (o, false)), S.tri (C.tr (o, false)) (C.ix (o, false) + 1)) ≠
        s(S.tri (C.tr (u, false)) (C.ix (u, false)), S.tri (C.tr (u, false)) (C.ix (u, false) + 1)) := fun e => by
      rcases dart_of_pair e with ⟨h1, -⟩ | h1
      · rw [h1] at hlt; exact lt_irrefl _ hlt
      · exact C.bd _ _ _ h1
    rcases hS.eq_of_three (S.tri_ne T k) (S.tri_ne _ _) (S.tri_ne _ _) hcP h (openSegment_subset_segment ℝ _ _ hom)
      (openSegment_subset_segment ℝ _ _ hum) with h1 | h1 | h1
    exacts [C.ne_pair ho _ h1, C.ne_pair ho _ h1, hne h1]
  -- the neighbourhood
  have N1 : ∀ᶠ p in 𝓝 c, ∀ f : W × Bool, c ∉ segment ℝ (C.t f) (C.h f) → p ∉ segment ℝ (C.t f) (C.h f) :=
    Filter.eventually_all.2 fun f => by
      by_cases h : c ∈ segment ℝ (C.t f) (C.h f)
      · exact Filter.Eventually.of_forall fun _ h' => absurd h h'
      · exact ((isClosed_segment _ _).isOpen_compl.eventually_mem h).mono fun _ h _ => h
  have N2 : ∀ᶠ p in 𝓝 c, ∀ q : S.T × Fin 3, c ∉ segment ℝ (S.P (S.tri q.1 q.2)) (S.P (S.tri q.1 (q.2 + 1))) →
      p ∉ segment ℝ (S.P (S.tri q.1 q.2)) (S.P (S.tri q.1 (q.2 + 1))) :=
    Filter.eventually_all.2 fun q => by
      by_cases h : c ∈ segment ℝ (S.P (S.tri q.1 q.2)) (S.P (S.tri q.1 (q.2 + 1)))
      · exact Filter.Eventually.of_forall fun _ h' => absurd h h'
      · exact ((isClosed_segment _ _).isOpen_compl.eventually_mem h).mono fun _ h _ => h
  have N3 : ∀ᶠ p in 𝓝 c, p ≠ c → p ∉ (C.sheets hS).Z := by
    have : ((C.sheets hS).Z \ {c})ᶜ ∈ 𝓝 c := ((C.sheets hS).hZ.subset diff_subset).isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl
    filter_upwards [this] with p hp h1 h2 using hp ⟨h2, h1⟩
  have N4 : ∀ᶠ p in 𝓝 c, ∀ T, (z₀ < S.ht T c → z₀ < S.ht T p) ∧ (S.ht T c < z₀ → S.ht T p < z₀) := Filter.eventually_all.2 fun T => by
    rcases lt_or_gt_of_ne (hz2 T) with h | h
    · filter_upwards [(isOpen_lt (continuous_ht T) continuous_const).mem_nhds h] with p hp using ⟨fun h' => absurd h' h.not_gt, fun _ => hp⟩
    · filter_upwards [(isOpen_lt continuous_const (continuous_ht T)).mem_nhds h] with p hp using ⟨fun _ => hp, fun h' => absurd h' h.not_gt⟩
  refine ⟨Finset.univ.filter fun T => z₀ < S.ht T c, _, (N1.and (N2.and (N3.and N4))), ?_⟩
  rintro p ⟨n1, n2, n3, n4⟩ hpc
  have hpZ := n3 hpc
  have hpz := (sheets_Z hS hpZ).1
  have memB : ∀ T, T ∈ (Finset.univ.filter fun T => z₀ < S.ht T c) ↔ z₀ < S.ht T c := fun T => by simp
  constructor
  · intro i hi
    have hb := boundary hS hpz hi
    have hT₀ : z₀ < S.ht (C.tr (o, i)) c := by rw [hso]; exact hz1.2
    refine ⟨C.tr (o, i), (memB _).2 hT₀, hb, fun T hT => ?_⟩
    have hTz : S.ht T c < z₀ := lt_of_le_of_ne (not_lt.1 fun h => hT ((memB _).2 h)) (hz2 T)
    have hne : T ≠ C.tr (o, i) := by rintro rfl; exact hTz.not_gt hT₀
    rcases hb.stable T hne with h | h
    · refine Or.inr ⟨(C.abv_iff hS (openSegment_subset_segment ℝ _ _ hi) h).2 (((n4 T).2 hTz).trans ((n4 _).1 hT₀)), fun T' hT' => ?_⟩
      exact lt_of_ht hS (((n4 T).2 hTz).trans ((n4 T').1 ((memB _).1 hT')))
    · exact Or.inl h
  · intro hoff
    rcases (pic hS hpZ).2 with h | ⟨T₀, T₁, h⟩ | ⟨T₀, f, h⟩
    · exact Or.inl h
    · exfalso
      obtain ⟨e, he, -, -⟩ := h.edge
      obtain ⟨l, hl⟩ := e.exists_opp
      by_cases h1 : c ∈ segment ℝ (S.P (S.tri e.1.1 e.1.2)) (S.P (S.tri e.1.1 (e.1.2 + 1)))
      · exact hedge _ _ h1 _ _ hl
      · exact n2 e.1 h1 (openSegment_subset_segment ℝ _ _ he)
    · have hf := h.mem
      have hfs := openSegment_subset_segment ℝ _ _ hf
      have hcf : c ∈ segment ℝ (C.t f) (C.h f) := by
        by_contra h1; exact n1 f h1 hfs
      obtain ⟨w, i⟩ := f
      have hwu : w = u := (hat _ hcf).resolve_left fun e => by
        obtain rfl : w = o := e
        exact hoff i hfs
      subst hwu
      have hTz : S.ht (C.tr (u, i)) c < z₀ := by rw [hsu]; exact hz1.1
      refine Or.inr (Or.inr ⟨C.tr (u, i), (u, i), boundary hS hpz hf, fun h => hTz.not_gt ((memB _).1 h), fun T hT => ?_⟩)
      have hT' := (memB _).1 hT
      rcases (boundary hS hpz hf).stable T (by rintro rfl; exact hTz.not_gt hT') with h | h
      · right
        refine Bool.eq_false_iff.2 fun h2 => ?_
        have := (C.abv_iff hS hfs h).1 h2
        exact absurd (((n4 _).2 hTz).trans ((n4 _).1 hT')) this.not_gt
      · exact Or.inl h

/-- **The halves are the strands of the sheets of the surface.** -/
noncomputable def strands : Strands (C.sheets hS) D.σ D.a D.c ε where
  r := D.r
  m := m
  t0 := fun v => H.tE (v, false)
  h0 := fun v => H.hE (v, false)
  t1 := fun v => H.tE (v, true)
  h1 := fun v => H.hE (v, true)
  ne := H.mid.ne_left
  straight := H.mid.straight
  disj := fun f g hfg => by
    change Disjoint (openSegment ℝ (C.t f) (C.h f)) (segment ℝ (C.t g) (C.h g))
    rw [H.tE, H.hE, H.tE, H.hE]; exact H.mid.disj hfg
  at_r := fun v f h => by
    change _ ∈ segment ℝ (C.t f) (C.h f) at h
    rw [H.tE, H.hE] at h; exact H.mid.at_r h
  at_m := fun v f h => by
    change _ ∈ segment ℝ (C.t f) (C.h f) at h
    rw [H.tE, H.hE] at h; exact H.mid.at_m h
  inj := Shadow.Mid.inj
  cross := H.mid.cross
  dir := H.mid.dir
  pic := fun p hp => pic hS hp
  abv_r := fun v T h => by
    have e1 : D.r (D.σ v) ∈ segment ℝ (C.t (v, true)) (C.h (v, true)) := by rw [H.tE, H.hE]; exact right_mem_segment ℝ _ _
    have e2 : D.r (D.σ v) ∈ segment ℝ (C.t (D.σ v, false)) (C.h (D.σ v, false)) := by rw [H.tE, H.hE]; exact left_mem_segment ℝ _ _
    exact Bool.eq_iff_iff.2 ((C.abv_iff hS e1 h).trans (by rw [H.top]; exact (C.abv_iff hS e2 h).symm))
  abv_m := fun v T h => by
    have e1 : m v ∈ segment ℝ (C.t (v, false)) (C.h (v, false)) := by rw [H.tE, H.hE]; exact right_mem_segment ℝ _ _
    have e2 : m v ∈ segment ℝ (C.t (v, true)) (C.h (v, true)) := by rw [H.tE, H.hE]; exact left_mem_segment ℝ _ _
    exact Bool.eq_iff_iff.2 ((C.abv_iff hS e1 h).trans (by rw [H.same]; exact (C.abv_iff hS e2 h).symm))
  abv_x := fun x T h => by
    have e1 : ∀ v, m v ∈ segment ℝ (C.t (v, false)) (C.h (v, false)) := fun v => by rw [H.tE, H.hE]; exact right_mem_segment ℝ _ _
    have e2 := e1 (und D.a D.c ε x)
    rw [H.mid_und hS x] at e2
    intro h1
    exact (C.abv_iff hS (e1 _) h).2 (((C.abv_iff hS e2 h).1 h1).trans (H.higher x))
  cut := H.cut hS

end On

end Cut

end SeifertSurface

end QOU.MathlibExt.PL
