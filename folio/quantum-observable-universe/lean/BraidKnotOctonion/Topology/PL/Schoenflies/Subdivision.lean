/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Sync
import BraidKnotOctonion.Topology.PL.Seifert.Refine

set_option autoImplicit false

/-!
# Subdivisions of a polygonal link

A subdivision of a link is given by its vertices. So two subdivisions have a common one, and a link can be cut at any finite set of
its points.

* `SubdividedBy.unique` — two subdivisions with the same vertices have the same edges.
* `exists_cut_at` — a subdivision with given new vertices.
* `SubdividedBy.exists_common` — a common subdivision.
* `SubdividedBy.deltaEquiv` — a subdivision is Δ-equivalent to the link.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {L K K' M : PolygonalLink ℝ (Fin 3 → ℝ)} {a b y : Fin 3 → ℝ}

lemma exists_pt_open (h : y ∈ openSegment ℝ a b) : ∃ κ, 0 < κ ∧ κ < 1 ∧ y = pt a b κ := by
  obtain ⟨α, β, h1, h2, h3, rfl⟩ := h
  refine ⟨β, h2, by linarith, ?_⟩
  obtain rfl : α = 1 - β := by linarith
  unfold pt; module

/-- The insertion of a point of an edge is a subdivision. -/
lemma SubdividedBy.of_flat (h : IsDelta L M a b y) (hy : y ∈ openSegment ℝ a b) :
    SubdividedBy L M ∧ vset M = Set.insert y (vset L) := by
  obtain ⟨κ, k0, k1, rfl⟩ := exists_pt_open hy
  have hs : SubdividedBy L M := by
    refine ⟨fun e he => ?_, fun e he => ?_⟩
    · by_cases hab : e = (a, b)
      · subst hab; exact ⟨_, h.ac⟩
      · exact ⟨e.2, by rw [h.eq]; exact Or.inl ⟨he, hab⟩⟩
    · rcases h.cases he with ⟨h1, -⟩ | h1 | h1
      · exact ⟨e.1, e.2, h1, 0, 1, le_rfl, one_pos, le_rfl, pt_zero.symm, pt_one.symm⟩
      · subst h1; exact ⟨a, b, h.mem, 0, κ, le_rfl, k0, k1.le, pt_zero.symm, rfl⟩
      · subst h1; exact ⟨a, b, h.mem, κ, 1, k0.le, k1, le_rfl, rfl, pt_one.symm⟩
  exact ⟨hs, (hs.insert_step h.mem k0 k1 ⟨_, h.cb, rfl⟩ h).2⟩

/-- An edge of a subdivision lies on an edge of the link. -/
lemma SubdividedBy.exists_super (h : SubdividedBy L K) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ K.dedges) :
    ∃ f ∈ L.dedges, segment ℝ e.1 e.2 ⊆ segment ℝ f.1 f.2 := by
  obtain ⟨a, b, hab, τ, τ', h1, h2, h3, e1, e2⟩ := h.edge e he
  exact ⟨(a, b), hab, (convex_segment a b).segment_subset (e1 ▸ pt_mem h1 (by linarith)) (e2 ▸ pt_mem (by linarith) h3)⟩

/-- A subdivision has the same points. -/
lemma SubdividedBy.carrier_eq (h : SubdividedBy L K) : L.carrier = K.carrier := by
  ext x
  rw [mem_carrier, mem_carrier]
  constructor
  · rintro ⟨⟨a, b⟩, hab, hx⟩
    rw [segment_eq_image'] at hx
    obtain ⟨s, ⟨s0, s1⟩, rfl⟩ := hx
    rcases eq_or_lt_of_le s1 with rfl | s1
    · obtain ⟨⟨f, hf⟩, h'⟩ := L.edgeSystem.ends ⟨_, hab⟩
      obtain ⟨q, hq⟩ := h.vtx f hf
      refine ⟨_, hq, ?_⟩
      have h2 : f.1 = b := h'
      have h3 : a + (1 : ℝ) • (b - a) = f.1 := by rw [h2]; module
      exact h3 ▸ left_mem_segment ℝ _ _
    · obtain ⟨τ, τ', t0, t1, t2, t3, he⟩ := h.exists_cover hab s0 s1
      refine ⟨_, he, ?_⟩
      have h4 : 0 < τ' - τ := by linarith
      have h5 : (s - τ) / (τ' - τ) * (τ' - τ) = s - τ := div_mul_cancel₀ _ h4.ne'
      refine ⟨1 - (s - τ) / (τ' - τ), (s - τ) / (τ' - τ), by rw [sub_nonneg, div_le_one h4]; linarith,
        div_nonneg (by linarith) h4.le, by ring, ?_⟩
      generalize (s - τ) / (τ' - τ) = r at h5 ⊢
      obtain rfl : s = τ + r * (τ' - τ) := by linarith
      unfold pt; module
  · rintro ⟨e, he, hx⟩
    obtain ⟨f, hf, hs⟩ := h.exists_super he
    exact ⟨f, hf, hs hx⟩

lemma vset_subset_carrier (L : PolygonalLink ℝ (Fin 3 → ℝ)) : vset L ⊆ L.carrier := by
  rintro _ ⟨e, he, rfl⟩
  exact mem_carrier.2 ⟨e, he, left_mem_segment ℝ _ _⟩

/-- **A subdivision is given by its vertices.** -/
theorem SubdividedBy.unique (h : SubdividedBy L K) (h' : SubdividedBy L K') (e : vset K = vset K') : K.dedges = K'.dedges := by
  generalize hn : (vset K \ vset L).ncard = n
  induction n using Nat.strong_induction_on generalizing L with
  | _ n ih =>
    by_cases hsub : vset K ⊆ vset L
    · rw [← h.dedges_eq hsub, h'.dedges_eq (e ▸ hsub)]
    · obtain ⟨y, hy, hy'⟩ := not_subset.1 hsub
      obtain ⟨a, b, κ, hab, k0, k1, rfl⟩ := h.exists_edge hy hy'
      have ho : pt a b κ ∈ openSegment ℝ a b := by
        have := pt_mem_openSegment (a := a) (b := b) k0 k1; rwa [pt_zero, pt_one] at this
      obtain ⟨M, hM⟩ := exists_isDelta_flat hab ho
      obtain ⟨h1, h2⟩ := h.insert_step hab k0 k1 hy hM
      obtain ⟨h3, -⟩ := h'.insert_step hab k0 k1 (e ▸ hy) hM
      exact ih _ (by have := ncard_step hy hy' h2; omega) h1 h3 rfl

/-- **A link can be cut at finitely many of its points.** -/
theorem exists_cut_at {P : Set (Fin 3 → ℝ)} (hP : P.Finite) :
    ∀ L : PolygonalLink ℝ (Fin 3 → ℝ), P ⊆ L.carrier → ∃ K, SubdividedBy L K ∧ vset K = vset L ∪ P := by
  induction P, hP using Set.Finite.induction_on with
  | empty => exact fun L _ => ⟨L, SeifertSurface.SubdividedBy.refl L, (union_empty _).symm⟩
  | @insert y P _ _ ih =>
    intro L hL
    obtain ⟨⟨a, b⟩, hab, hy⟩ := mem_carrier.1 (hL (mem_insert y P))
    by_cases hv : y ∈ vset L
    · obtain ⟨K, h1, h2⟩ := ih L ((subset_insert y P).trans hL)
      have h3 : y ∈ vset L ∪ P := Or.inl hv
      exact ⟨K, h1, by rw [h2, union_insert, Set.insert_eq_of_mem h3]⟩
    have ho : y ∈ openSegment ℝ a b := by
      rw [← insert_endpoints_openSegment] at hy
      rcases hy with rfl | rfl | hy
      exacts [absurd ⟨_, hab, rfl⟩ hv, absurd (end_mem_vset hab) hv, hy]
    obtain ⟨M, hM⟩ := exists_isDelta_flat hab ho
    obtain ⟨h1, h2⟩ := SubdividedBy.of_flat hM ho
    obtain ⟨K, h3, h4⟩ := ih M (h1.carrier_eq ▸ (subset_insert y P).trans hL)
    refine ⟨K, h1.trans h3, ?_⟩
    rw [h4, h2]
    ext z; simp only [mem_union, mem_insert_iff, Set.insert, mem_setOf_eq]; tauto

/-- The points of a link that is subdivided are points of the subdivision. -/
lemma SubdividedBy.vset_subset (h : SubdividedBy L K) : vset L ⊆ vset K := by
  rintro _ ⟨e, he, rfl⟩
  obtain ⟨q, hq⟩ := h.vtx e he
  exact ⟨_, hq, rfl⟩

/-- **A common subdivision** of two subdivisions. -/
theorem SubdividedBy.exists_common (h : SubdividedBy L K) (h' : SubdividedBy L K') :
    ∃ N, SubdividedBy K N ∧ SubdividedBy K' N := by
  obtain ⟨N, h1, h2⟩ := exists_cut_at (vset_finite K') K (h.carrier_eq ▸ h'.carrier_eq ▸ vset_subset_carrier K')
  obtain ⟨N', h3, h4⟩ := exists_cut_at (vset_finite K) K' (h'.carrier_eq ▸ h.carrier_eq ▸ vset_subset_carrier K)
  have h5 := (h.trans h1).unique (h'.trans h3) (by rw [h2, h4, union_comm])
  exact ⟨N, h1, ⟨h5 ▸ h3.vtx, h5 ▸ h3.edge⟩⟩

/-- **A subdivision is Δ-equivalent to the link.** -/
theorem SubdividedBy.deltaEquiv (h : SubdividedBy L K) : DeltaEquiv L K := by
  obtain ⟨G, h1, h2⟩ := h.exists_sync (A := L.dedges) (B := ∅) (X := ∅) (G := L) (by simp) (by simp) (by simp) (by simp)
  refine h1.trans _ _ _ (deltaEquiv_of_dedges_eq ?_)
  rw [h2, empty_union]
  ext e
  refine ⟨fun h3 => h3.1, fun h3 => ?_⟩
  obtain ⟨f, hf, hs⟩ := h.exists_super h3
  exact ⟨h3, f, hf, hs (left_mem_segment ℝ _ _), hs (right_mem_segment ℝ _ _)⟩

end QOU.MathlibExt.PL
