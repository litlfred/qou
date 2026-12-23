/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.ConnectedSum.Carry

set_option autoImplicit false

/-!
# Moving the host link under a small knotted piece

`Carries M M₁ N a b z` says that `M` is the host link `N` with a small arc inserted near the point
`z` of its edge `(a, b)`. Here the host changes and the arc stays where it is, or slides along its
edge.

* `Carries.slide` : the arc can sit at any inner point of the edge.
* `carries_delta_iff` : a Δ-replacement of another edge of the host does not matter.
* `carries_insert_iff` : nor does a new vertex on the edge itself, beyond the arc.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The host as a system -/

namespace PolygonalLink

variable {N : PolygonalLink ℝ E} {a b : E}

/-- The edges of `N` other than `(a, b)`. -/
abbrev Others (N : PolygonalLink ℝ E) (a b : E) : Type _ := {e : E × E // e ∈ N.dedges \ {(a, b)}}

instance (N : PolygonalLink ℝ E) (a b : E) : Finite (Others N a b) :=
  (N.dedges_finite.subset diff_subset).to_subtype

lemma edgeSet_others (N : PolygonalLink ℝ E) (a b : E) : N.dedges \ {(a, b)} =
    edgeSet (fun e : Others N a b => e.1.1) (fun e : Others N a b => e.1.2) := by
  ext e
  exact ⟨fun h => ⟨⟨e, h⟩, rfl⟩, fun ⟨x, hx⟩ => hx ▸ x.2⟩

/-- **A link as a host**: the edge `(a, b)` first, then the others. -/
theorem hostSystem (hab : (a, b) ∈ N.dedges) :
    EdgeSystem (fun o : Option (Others N a b) => o.elim a fun e => e.1.1)
      (fun o => o.elim b fun e => e.1.2) := by
  refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
  · rintro (_ | e)
    · exact dedges_ne hab
    · exact dedges_ne (a := e.1.1) (b := e.1.2) e.2.1
  · rintro (_ | e) (_ | f) hij x hx hx'
    · exact absurd rfl hij
    · exact dedges_meet hab f.2.1 (fun h => f.2.2 h.symm) hx hx'
    · exact dedges_meet e.2.1 hab e.2.2 hx hx'
    · exact dedges_meet e.2.1 f.2.1 (fun h => hij (congrArg some (Subtype.ext h))) hx hx'
  · have old : ∀ f : N.dedges, ∃ o : Option (Others N a b),
        (o.elim a fun e => e.1.1) = f.1.1 := fun f => by
      by_cases h : f.1 = (a, b)
      · exact ⟨none, by rw [h]; rfl⟩
      · exact ⟨some ⟨f.1, f.2, h⟩, rfl⟩
    rintro (_ | e)
    · obtain ⟨f, hf⟩ := N.edgeSystem.ends ⟨_, hab⟩
      exact (old f).imp fun o h => h.trans hf
    · obtain ⟨f, hf⟩ := N.edgeSystem.ends ⟨_, e.2.1⟩
      exact (old f).imp fun o h => h.trans hf
  · have old : ∀ f : N.dedges, ∃ o : Option (Others N a b),
        (o.elim b fun e => e.1.2) = f.1.2 := fun f => by
      by_cases h : f.1 = (a, b)
      · exact ⟨none, by rw [h]; rfl⟩
      · exact ⟨some ⟨f.1, f.2, h⟩, rfl⟩
    rintro (_ | e)
    · obtain ⟨f, hf⟩ := N.edgeSystem.starts ⟨_, hab⟩
      exact (old f).imp fun o h => h.trans hf
    · obtain ⟨f, hf⟩ := N.edgeSystem.starts ⟨_, e.2.1⟩
      exact (old f).imp fun o h => h.trans hf

/-- An inner point of an edge is not on another edge. -/
lemma not_mem_other (hab : (a, b) ∈ N.dedges) {x : E} (hx : x ∈ openSegment ℝ a b) {e : E × E}
    (he : e ∈ N.dedges \ {(a, b)}) : x ∉ segment ℝ e.1 e.2 := by
  intro hxe
  obtain ⟨h1, h2, -⟩ := openSegment_facts (dedges_ne hab) hx
  rcases dedges_meet he.1 hab he.2 hxe (openSegment_subset_segment ℝ _ _ hx) with h | h
  · exact h1 h.2
  · exact h2 h.2

/-- The union of the other edges. -/
def othersCarrier (N : PolygonalLink ℝ E) (a b : E) : Set E :=
  ⋃ e : Others N a b, segment ℝ e.1.1 e.1.2

lemma isClosed_othersCarrier (N : PolygonalLink ℝ E) (a b : E) : IsClosed (othersCarrier N a b) :=
  isClosed_iUnion_of_finite fun _ => isClosed_segment _ _

lemma not_mem_othersCarrier (hab : (a, b) ∈ N.dedges) {x : E} (hx : x ∈ openSegment ℝ a b) :
    x ∉ othersCarrier N a b := by
  simp only [othersCarrier, mem_iUnion, not_exists]
  exact fun e => not_mem_other hab hx e.2

/-- **The link with an arc inserted**, for an arc that misses the other edges. -/
theorem exists_ins (hab : (a, b) ∈ N.dedges) {n : ℕ} {s t : Fin n → E} {p q : E}
    (hT : IsTangle s t p q) (hP : Placed a b p q)
    (hd : ∀ i, Disjoint (segment ℝ (s i) (t i)) (othersCarrier N a b)) :
    ∃ K : PolygonalLink ℝ E, K.dedges = insEdges N.dedges a b s t p q := by
  obtain ⟨K, hK⟩ := (hT.edgeSystem_ins (hostSystem hab) hP fun j i =>
    ((hd i).mono_right (subset_iUnion (fun e : Others N a b => segment ℝ e.1.1 e.1.2) j)).symm).exists_link
  exact ⟨K, by rw [hK, IsTangle.edgeSet_ins, insEdges, ← edgeSet_others N a b]⟩

end PolygonalLink

/-! ## Points of `(a, b)` and arcs near them -/

lemma dist_lineMap {a b : E} (α β : ℝ) :
    dist (lineMap a b α) (lineMap a b β) = |α - β| * ‖b - a‖ := by
  rw [dist_eq_norm, ← Real.norm_eq_abs, ← norm_smul]
  congr 1
  simp only [lineMap_apply_module']
  module

lemma pq_segment {a b p q : E} (hP : Placed a b p q) :
    segment ℝ a p ⊆ segment ℝ a b ∧ segment ℝ q b ⊆ segment ℝ a b := by
  obtain ⟨α, β, h0, h1, h2, rfl, rfl⟩ := hP
  constructor
  · refine (convex_segment a b).segment_subset (left_mem_segment ℝ _ _) ?_
    exact mem_segment_iff_lineMap.2 ⟨α, ⟨h0.le, by linarith⟩, rfl⟩
  · refine (convex_segment a b).segment_subset ?_ (right_mem_segment ℝ _ _)
    exact mem_segment_iff_lineMap.2 ⟨β, ⟨by linarith, h2.le⟩, rfl⟩

namespace Carries

variable {M M₁ N N' : PolygonalLink ℝ E} {a b b' z z' : E}

/-- Changing the host under small arcs. -/
theorem change (h : Carries M M₁ N.dedges a b z) {ε₀ : ℝ} (hε₀ : 0 < ε₀)
    (H : ∀ (n : ℕ) (s t : Fin n → E) (p q : E) (K : PolygonalLink ℝ E), IsTangle s t p q →
      Placed a b p q → (∀ i, segment ℝ (s i) (t i) ⊆ ball z ε₀) →
      K.dedges = insEdges N.dedges a b s t p q → Placed a b' p q ∧
        ∃ K', DeltaEquiv K K' ∧ K'.dedges = insEdges N'.dedges a b' s t p q) :
    Carries M M₁ N'.dedges a b' z := by
  intro ε hε
  obtain ⟨n, s, t, p, q, K, K₁, hT, hP, hb, hK, eK, hK₁, eK₁⟩ := h (min ε ε₀) (lt_min hε hε₀)
  obtain ⟨hP', K', hKK', eK'⟩ := H n s t p q K hT hP
    (fun i => (hb i).trans (ball_subset_ball (min_le_right _ _))) eK
  exact ⟨n, s, t, p, q, K', K₁, hT, hP',
    fun i => (hb i).trans (ball_subset_ball (min_le_left _ _)),
    Relation.EqvGen.trans _ _ _ hK hKK', eK', hK₁, eK₁⟩

/-- **The arc slides along its edge.** -/
theorem slide (hab : (a, b) ∈ N.dedges) (hz : z ∈ openSegment ℝ a b)
    (hz' : z' ∈ openSegment ℝ a b) (h : Carries M M₁ N.dedges a b z) :
    Carries M M₁ N.dedges a b z' := by
  have hne := dedges_ne hab
  obtain ⟨α, hα, rfl⟩ := mem_openSegment_iff_lineMap.1 hz
  obtain ⟨β, hβ, rfl⟩ := mem_openSegment_iff_lineMap.1 hz'
  set z := lineMap a b α with hzdef
  set z' := lineMap a b β with hzdef'
  let zz : unitInterval → E := fun θ => lineMap z z' θ.1
  have hzz : ∀ θ, zz θ ∈ openSegment ℝ a b := fun θ =>
    (convex_openSegment a b).segment_subset hz hz' (mem_segment_iff_lineMap.2 ⟨θ.1, θ.2, rfl⟩)
  have czz : Continuous zz := by
    show Continuous fun θ : unitInterval => (lineMap z z' : ℝ →ᵃ[ℝ] E) θ.1
    simp only [lineMap_apply_module']; fun_prop
  obtain ⟨δ, hδ, hd⟩ := exists_ball_disjoint (isCompact_range czz) (isClosed_othersCarrier N a b)
    (Set.disjoint_left.2 (by rintro _ ⟨θ, rfl⟩; exact not_mem_othersCarrier hab (hzz θ)))
  set r := min (min α β) (min (1 - α) (1 - β))
  have hr : 0 < r := lt_min (lt_min hα.1 hβ.1) (lt_min (by linarith [hα.2]) (by linarith [hβ.2]))
  have r1 : r ≤ α := (min_le_left _ _).trans (min_le_left _ _)
  have r2 : r ≤ β := (min_le_left _ _).trans (min_le_right _ _)
  have r3 : r ≤ 1 - α := (min_le_right _ _).trans (min_le_left _ _)
  have r4 : r ≤ 1 - β := (min_le_right _ _).trans (min_le_right _ _)
  have hba : 0 < ‖b - a‖ := norm_pos_iff.2 (sub_ne_zero.2 hne.symm)
  let g : unitInterval → E →ᵃ[ℝ] E := fun θ =>
    AffineMap.id ℝ E + AffineMap.const ℝ E (θ.1 • (z' - z))
  have hg : ∀ θ x, g θ x = x + θ.1 • (z' - z) := fun θ x => rfl
  have e1 : zz 1 = z' := by simp [zz]
  rw [← e1]
  refine h.transport (b := fun _ => b) (zz := zz) (sh := fun _ e => (e : Others N a b).1.1)
    (th := fun _ e => (e : Others N a b).1.2) (edgeSet_others N a b) (edgeSet_others N a b)
    continuous_const (fun _ => continuous_const) (fun _ => continuous_const)
    (fun _ => hostSystem hab) g (fun x => by simp [hg]) (fun x => by simp only [hg]; fun_prop)
    (fun θ x y e => by simpa [hg] using e)
    (fun θ φ c => ⟨φ, c + φ (θ.1 • (z' - z)), 1, one_pos, fun x => by rw [hg, map_add]; ring⟩)
    (ε₀ := r * ‖b - a‖) (C := 1) (mul_pos hr hba) one_pos hδ ?_ ?_ ?_
  · rintro ⟨θ, h0, h1⟩ p q hp hq ⟨γ, γ', g0, g1, g2, rfl, rfl⟩
    have key : ∀ {γ : ℝ}, lineMap a b γ ∈ ball z (r * ‖b - a‖) → |γ - α| < r := fun h => by
      rw [mem_ball, hzdef, dist_lineMap] at h
      exact lt_of_mul_lt_mul_right h hba.le
    have k1 := abs_lt.1 (key hp)
    have k2 := abs_lt.1 (key hq)
    have shift : ∀ γ : ℝ, g ⟨θ, h0, h1⟩ (lineMap a b γ) = lineMap a b (γ + θ * (β - α)) := by
      intro γ
      rw [hg, hzdef, hzdef']
      simp only [lineMap_apply_module']
      module
    refine ⟨γ + θ * (β - α), γ' + θ * (β - α), ?_, by linarith, ?_, shift γ, shift γ'⟩
    · nlinarith [k1.1, mul_nonneg h0 (sub_nonneg.2 r2), mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 r1)]
    · nlinarith [k2.2, mul_nonneg h0 (sub_nonneg.2 r4), mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 r3)]
  · intro θ ε x hx
    have : g θ z = zz θ := by rw [hg]; simp only [zz, lineMap_apply_module']; module
    rw [← this, mem_ball, hg, hg, dist_add_right, one_mul]
    exact hx
  · intro θ j
    exact (hd _ ⟨θ, rfl⟩).mono_right (subset_iUnion (fun e : Others N a b => segment ℝ e.1.1 e.1.2) j)

end Carries

/-! ## A Δ-replacement elsewhere -/

section delta

variable {N N' : PolygonalLink ℝ E} {a b c d e z : E}

/-- With the same arc inserted, the two hosts still differ by the same Δ-replacement. -/
theorem PolygonalLink.IsDelta.ins (h : IsDelta N N' c d e) (hab : (a, b) ∈ N.dedges) (hne : (a, b) ≠ (c, d))
    {n : ℕ} {s t : Fin n → E} {p q : E} (hP : Placed a b p q)
    (hd : ∀ i, Disjoint (segment ℝ (s i) (t i)) (convexHull ℝ {c, d, e}))
    {K K' : PolygonalLink ℝ E} (eK : K.dedges = insEdges N.dedges a b s t p q)
    (eK' : K'.dedges = insEdges N'.dedges a b s t p q) : IsDelta K K' c d e := by
  have hac : a ≠ c := fun h1 => hne (by
    subst h1; rw [dedges_fst_unique hab h.mem])
  have hbd : b ≠ d := fun h1 => hne (by
    subst h1; rw [dedges_snd_unique hab h.mem])
  have hs : ∀ i, (c, d) ≠ (s i, t i) := fun i h1 =>
    Set.disjoint_left.1 (hd i) (left_mem_segment ℝ _ _)
      (subset_convexHull ℝ _ (by
        have h2 : s i = c := (congrArg Prod.fst h1).symm
        simp [h2]))
  obtain ⟨s1, s2⟩ := pq_segment hP
  refine ⟨?_, ?_, ?_⟩
  · rw [eK]; exact Or.inl (Or.inl ⟨h.mem, fun h1 => hne h1.symm⟩)
  · rw [eK]
    rintro f ((⟨hf, -⟩ | ⟨i, rfl⟩) | rfl | rfl) x ⟨hx, hx'⟩
    · exact h.tri f hf ⟨hx, hx'⟩
    · exact absurd hx (Set.disjoint_left.1 (hd i) hx')
    · exact h.tri _ hab ⟨hx, s1 hx'⟩
    · exact h.tri _ hab ⟨hx, s2 hx'⟩
  · rw [eK, eK', insEdges, insEdges, h.eq]
    ext f
    have f1 : f = (c, d) → f ∉ edgeSet s t := by
      rintro rfl ⟨i, hi⟩; exact hs i hi.symm
    have f2 : f = (c, d) → ¬ f = (a, p) := by
      rintro rfl h1; exact hac (congrArg Prod.fst h1).symm
    have f3 : f = (c, d) → ¬ f = (q, b) := by
      rintro rfl h1; exact hbd (congrArg Prod.snd h1).symm
    have f4 : f = (c, e) → ¬ f = (a, b) := by
      rintro rfl h1; exact hac (congrArg Prod.fst h1).symm
    have f5 : f = (e, d) → ¬ f = (a, b) := by
      rintro rfl h1; exact hbd (congrArg Prod.snd h1).symm
    simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
    generalize (f ∈ N.dedges) = P1
    generalize (f ∈ edgeSet s t) = P2 at f1 ⊢
    generalize (f = (c, d)) = C1 at f1 f2 f3 ⊢
    generalize (f = (c, e)) = C2 at f4 ⊢
    generalize (f = (e, d)) = C3 at f5 ⊢
    clear * - f1 f2 f3 f4 f5
    by_cases C1 <;> by_cases C2 <;> by_cases C3 <;> simp_all [or_assoc]

/-- **A Δ-replacement of another edge of the host does not matter.** -/
theorem carries_delta_iff {M M₁ : PolygonalLink ℝ E} (h : IsDelta N N' c d e)
    (hab : (a, b) ∈ N.dedges) (hne : (a, b) ≠ (c, d)) (hz : z ∈ openSegment ℝ a b) :
    Carries M M₁ N.dedges a b z ↔ Carries M M₁ N'.dedges a b z := by
  have hzT : z ∉ convexHull ℝ {c, d, e} := fun hz' =>
    not_mem_other hab hz ⟨h.mem, fun h1 => hne h1.symm⟩
      (h.tri _ hab ⟨hz', openSegment_subset_segment ℝ _ _ hz⟩)
  have hab' : (a, b) ∈ N'.dedges := by rw [h.eq]; exact Or.inl ⟨hab, hne⟩
  have hc : IsClosed (othersCarrier N a b ∪ (convexHull ℝ {c, d, e} ∪ othersCarrier N' a b)) :=
    (isClosed_othersCarrier N a b).union
      ((((finite_singleton e).insert d).insert c).isCompact_convexHull.isClosed.union
        (isClosed_othersCarrier N' a b))
  obtain ⟨δ, hδ, hd⟩ := exists_ball_disjoint (isCompact_singleton (x := z)) hc (by
    rw [Set.disjoint_singleton_left]
    rintro (h1 | h1 | h1)
    · exact not_mem_othersCarrier hab hz h1
    · exact hzT h1
    · exact not_mem_othersCarrier hab' hz h1)
  have hd := hd z rfl
  have d1 := hd.mono_right (subset_union_left)
  have d2 := hd.mono_right (subset_union_left.trans subset_union_right)
  have d3 := hd.mono_right (subset_union_right.trans subset_union_right)
  constructor <;> intro H
  · refine H.change hδ fun n s t p q K hT hP hb eK => ⟨hP, ?_⟩
    obtain ⟨K', eK'⟩ := exists_ins hab' hT hP fun i => d3.mono_left (hb i)
    exact ⟨K', (h.ins hab hne hP (fun i => d2.mono_left (hb i)) eK eK').deltaEquiv, eK'⟩
  · refine H.change hδ fun n s t p q K' hT hP hb eK' => ⟨hP, ?_⟩
    obtain ⟨K, eK⟩ := exists_ins hab hT hP fun i => d1.mono_left (hb i)
    exact ⟨K, Relation.EqvGen.symm _ _
      (h.ins hab hne hP (fun i => d2.mono_left (hb i)) eK eK').deltaEquiv, eK⟩

end delta

/-! ## A new vertex on the edge itself -/

section insert

variable {N N' : PolygonalLink ℝ E} {a b m z : E}

/-- **A new vertex on the edge beyond the arc does not matter.** -/
theorem carries_insert_iff {M M₁ : PolygonalLink ℝ E} (hab : (a, b) ∈ N.dedges)
    (hm : m ∈ openSegment ℝ a b)
    (eN : N'.dedges = (N.dedges \ {(a, b)}) ∪ {(a, m), (m, b)}) (hz : z ∈ openSegment ℝ a m) :
    Carries M M₁ N.dedges a b z ↔ Carries M M₁ N'.dedges a m z := by
  have hne := dedges_ne hab
  have ham' : (a, m) ∈ N'.dedges := by rw [eN]; simp
  have ham := dedges_ne ham'
  obtain ⟨hma, hmb, -⟩ := openSegment_facts hne hm
  obtain ⟨μ, hμ, rfl⟩ := mem_openSegment_iff_lineMap.1 hm
  obtain ⟨ζ, hζ, rfl⟩ := mem_openSegment_iff_lineMap.1 hz
  set m := lineMap a b μ with hmdef
  have comp : ∀ γ : ℝ, lineMap a m γ = lineMap a b (γ * μ) := fun γ => by
    rw [hmdef]; simp only [lineMap_apply_module']; module
  have hz' : lineMap a m ζ ∈ openSegment ℝ a b := by
    rw [comp]
    exact mem_openSegment_iff_lineMap.2 ⟨_, ⟨mul_pos hζ.1 hμ.1, by nlinarith [hζ.1, hζ.2, hμ.1, hμ.2]⟩, rfl⟩
  have hc : IsClosed (othersCarrier N a b ∪ (othersCarrier N' a m ∪ {m})) :=
    (isClosed_othersCarrier N a b).union ((isClosed_othersCarrier N' a m).union isClosed_singleton)
  obtain ⟨δ, hδ, hd⟩ := exists_ball_disjoint (isCompact_singleton (x := lineMap a m ζ)) hc (by
    rw [Set.disjoint_singleton_left]
    rintro (h1 | h1 | h1)
    · exact not_mem_othersCarrier hab hz' h1
    · exact not_mem_othersCarrier ham' hz h1
    · exact (openSegment_facts ham hz).2.1 h1)
  have hd := hd _ rfl
  have d1 := hd.mono_right (subset_union_left)
  have d2 := hd.mono_right (subset_union_left.trans subset_union_right)
  have hdm : δ ≤ dist (lineMap a m ζ) m := by
    by_contra h
    exact Set.disjoint_left.1 hd (mem_ball'.2 (not_le.1 h)) (Or.inr (Or.inr rfl))
  have hba : 0 < ‖b - a‖ := norm_pos_iff.2 (sub_ne_zero.2 hne.symm)
  -- the arc is placed before `m`
  have small : ∀ γ : ℝ, lineMap a b γ ∈ ball (lineMap a m ζ) δ → γ < μ := fun γ h => by
    have h1 := (mem_ball.1 h).trans_le hdm
    rw [comp, hmdef, dist_lineMap, dist_lineMap] at h1
    have h2 := lt_of_mul_lt_mul_right h1 hba.le
    have h3 : ζ * μ - μ < 0 := by nlinarith [hζ.2, hμ.1]
    rw [abs_of_neg h3] at h2
    linarith [(abs_lt.1 h2).2]
  have hP₁ : ∀ {n : ℕ} {s t : Fin n → E} {p q : E}, IsTangle s t p q →
      (∀ i, segment ℝ (s i) (t i) ⊆ ball (lineMap a m ζ) δ) →
      (Placed a b p q ↔ Placed a m p q) := by
    intro n s t p q hT hb
    constructor
    · rintro ⟨γ, γ', g0, g1, g2, rfl, rfl⟩
      have := small _ (hT.end_ball hb)
      refine ⟨γ / μ, γ' / μ, div_pos g0 hμ.1, (div_lt_div_iff_of_pos_right hμ.1).2 g1,
        (div_lt_one hμ.1).2 this, ?_, ?_⟩ <;> rw [comp, div_mul_cancel₀ _ hμ.1.ne']
    · rintro ⟨γ, γ', g0, g1, g2, rfl, rfl⟩
      exact ⟨γ * μ, γ' * μ, mul_pos g0 hμ.1, mul_lt_mul_of_pos_right g1 hμ.1,
        by nlinarith [hμ.1, hμ.2], comp _, comp _⟩
  -- the two links differ by the vertex `m`
  have key : ∀ {n : ℕ} {s t : Fin n → E} {p q : E} {K K' : PolygonalLink ℝ E},
      IsTangle s t p q → Placed a m p q → K.dedges = insEdges N.dedges a b s t p q →
      K'.dedges = insEdges N'.dedges a m s t p q → DeltaEquiv K K' := by
    intro n s t p q K K' hT hP eK eK'
    obtain ⟨γ, γ', g0, g1, g2, hp, hq⟩ := hP
    have hqb : (q, b) ∈ K.dedges := by rw [eK]; exact Or.inr (Or.inr rfl)
    have hmo : m ∈ openSegment ℝ q b := by
      have hlt : γ' * μ < μ := by nlinarith [hμ.1]
      have h1 : (0 : ℝ) < 1 - γ' * μ := by nlinarith [hμ.1, hμ.2]
      refine mem_openSegment_iff_lineMap.2 ⟨(μ - γ' * μ) / (1 - γ' * μ),
        ⟨div_pos (by linarith) h1, (div_lt_one h1).2 (by linarith [hμ.2])⟩, ?_⟩
      rw [hq, comp, hmdef]
      have h2 : (lineMap (lineMap a b (γ' * μ)) b : ℝ →ᵃ[ℝ] E) ((μ - γ' * μ) / (1 - γ' * μ)) =
          lineMap a b (γ' * μ + (μ - γ' * μ) / (1 - γ' * μ) * (1 - γ' * μ)) := by
        simp only [lineMap_apply_module']; module
      rw [h2, div_mul_cancel₀ _ h1.ne']; congr 1; ring
    obtain ⟨K'', h1, h2⟩ := K.exists_insert hqb hmo
    refine Relation.EqvGen.trans _ _ _ h1 (deltaEquiv_of_dedges_eq ?_)
    rw [h2, eK', eK, insEdges, insEdges, eN]
    have hqa : q ≠ a := by
      intro h
      have h0 : lineMap a m γ' = lineMap a m (0 : ℝ) := by rw [← hq, h, lineMap_apply_zero]
      have := lineMap_inj ham h0; linarith
    have hqm : q ≠ m := by
      intro h
      have h0 : lineMap a m γ' = lineMap a m (1 : ℝ) := by rw [← hq, h, lineMap_apply_one]
      have := lineMap_inj ham h0; linarith
    ext f
    have f1 : f = (q, b) → f ∉ N.dedges := by
      rintro rfl h; exact hqa (dedges_snd_unique h hab)
    have f2 : f = (q, b) → f ∉ edgeSet s t := by
      rintro rfl ⟨i, hi⟩
      have : (some i : Option (Fin n)) = none :=
        hT.sys.start_injective (congrArg Prod.fst hi)
      exact absurd this (by simp)
    have f3 : f = (q, b) → ¬ f = (a, p) := by
      rintro rfl h; exact hqa (congrArg Prod.fst h)
    have f4 : f = (a, m) → f ∉ N.dedges := by
      rintro rfl h; exact hmb (dedges_fst_unique h hab)
    have f5 : f = (m, b) → ¬ f = (a, m) := by
      rintro rfl h; exact hma (congrArg Prod.fst h)
    simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
    generalize (f ∈ N.dedges) = P1 at f1 f4 ⊢
    generalize (f ∈ edgeSet s t) = P2 at f2 ⊢
    generalize (f = (q, b)) = C1 at f1 f2 f3 ⊢
    generalize (f = (a, m)) = C2 at f4 f5 ⊢
    generalize (f = (m, b)) = C3 at f5 ⊢
    clear * - f1 f2 f3 f4 f5
    by_cases C1 <;> by_cases C2 <;> by_cases C3 <;> simp_all [or_assoc]
  constructor <;> intro H
  · refine H.change hδ fun n s t p q K hT hP hb eK => ⟨(hP₁ hT hb).1 hP, ?_⟩
    obtain ⟨K', eK'⟩ := exists_ins ham' hT ((hP₁ hT hb).1 hP) fun i => d2.mono_left (hb i)
    exact ⟨K', key hT ((hP₁ hT hb).1 hP) eK eK', eK'⟩
  · refine H.change hδ fun n s t p q K' hT hP hb eK' => ⟨(hP₁ hT hb).2 hP, ?_⟩
    obtain ⟨K, eK⟩ := exists_ins hab hT ((hP₁ hT hb).2 hP) fun i => d1.mono_left (hb i)
    exact ⟨K, Relation.EqvGen.symm _ _ (key hT hP eK eK'), eK⟩

end insert

end QOU.MathlibExt.PL
