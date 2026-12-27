/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.SideCuts
import BraidKnotOctonion.Topology.PL.Schoenflies.Subdivision

set_option autoImplicit false

/-!
# A piecewise-linear homeomorphism carries Δ-equivalent links to Δ-equivalent links

A piecewise-linear bijection `H` of space bends the edges of a link `L`. So `L` is first subdivided until `H` is affine on each edge; the
images of the edges are then the edges of a link `M`, the **image** of `L` (`MapsLink H L M`).

* `mapsLink_unique` — two images of `L` are Δ-equivalent. *Why:* the two subdivisions have a common one.
* `DeltaEquiv.mapsLink` — Δ-equivalent links have Δ-equivalent images. *Why:* the triangle of a Δ-move is cut along the walls of the cells
  on which `H` is affine (`holds_of_sides`). Then `H` is affine on each small triangle, and the image of the small Δ-move is a Δ-move.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- `H` agrees with an affine map on `s`. -/
def AffOn (H : (Fin 3 → ℝ) → Fin 3 → ℝ) (s : Set (Fin 3 → ℝ)) : Prop := ∃ A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ), EqOn H A s

variable {H : (Fin 3 → ℝ) → Fin 3 → ℝ} {L L' K K' M M' N : PolygonalLink ℝ (Fin 3 → ℝ)} {a b x : Fin 3 → ℝ}

lemma AffOn.mono {s t : Set (Fin 3 → ℝ)} (h : AffOn H t) (hs : s ⊆ t) : AffOn H s := let ⟨A, hA⟩ := h; ⟨A, hA.mono hs⟩

lemma aff_comb (A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ)) (a b : Fin 3 → ℝ) (u : ℝ) :
    A ((1 - u) • a + u • b) = (1 - u) • A a + u • A b := by
  rw [affine_apply_eq ℝ A, affine_apply_eq ℝ A a, affine_apply_eq ℝ A b, map_add, map_smul, map_smul]; module

lemma AffOn.comb (h : AffOn H (segment ℝ a b)) {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    H ((1 - u) • a + u • b) = (1 - u) • H a + u • H b := by
  obtain ⟨A, hA⟩ := h
  rw [hA ⟨1 - u, u, by linarith, h0, by ring, rfl⟩, hA (left_mem_segment ℝ a b), hA (right_mem_segment ℝ a b), aff_comb]

lemma AffOn.pt (h : AffOn H (segment ℝ a b)) {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) : H (pt a b u) = pt (H a) (H b) u := by
  rw [show QOU.MathlibExt.PL.pt a b u = (1 - u) • a + u • b by unfold QOU.MathlibExt.PL.pt; module, h.comb h0 h1]
  unfold QOU.MathlibExt.PL.pt; module

/-- **The planes of the cells.** A piecewise-linear map is affine on each triangle that no plane of a finite list crosses. -/
theorem exists_planes (hH : IsPL ℝ H) : ∃ l : List (((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ),
    ∀ a b x, (∀ i ∈ l, OneSided i.1 i.2 a b x) → AffOn H (convexHull ℝ {a, b, x}) := by
  obtain ⟨ι, _, K, A, hK, hu, hA⟩ := hH
  choose κ _ φ r hr using hK
  refine ⟨(Finset.univ : Finset (Σ i, κ i)).toList.map fun j => (φ j.1 j.2, r j.1 j.2), fun a b x h => ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hu ▸ mem_univ ((1 / 3 : ℝ) • a + (1 / 3 : ℝ) • b + (1 / 3 : ℝ) • x))
  have key : ∀ k, φ i k a ≤ r i k ∧ φ i k b ≤ r i k ∧ φ i k x ≤ r i k := fun k => by
    have h1 : φ i k ((1 / 3 : ℝ) • a + (1 / 3 : ℝ) • b + (1 / 3 : ℝ) • x) ≤ r i k := by rw [hr i] at hi; exact hi k
    simp only [map_add, map_smul, smul_eq_mul] at h1
    rcases h _ (List.mem_map.2 ⟨⟨i, k⟩, Finset.mem_toList.2 (Finset.mem_univ _), rfl⟩) with h2 | ⟨h2, h3, h4⟩
    · exact h2
    · simp only at h2 h3 h4
      exact ⟨by linarith, by linarith, by linarith⟩
  refine ⟨A i, (hA i).mono (convexHull_min ?_ ?_)⟩
  · rw [hr i]
    rintro y (rfl | rfl | rfl) k
    exacts [(key k).1, (key k).2.1, (key k).2.2]
  · rw [hr i, setOf_forall]
    exact convex_iInter fun k => convex_halfSpace_le (φ i k).isLinear _

/-! ### The image of a link -/

/-- The edges of `M` are the images of the edges of `L`, and `H` is affine on each edge of `L`. -/
structure IsImage (H : (Fin 3 → ℝ) → Fin 3 → ℝ) (L M : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  aff : ∀ e ∈ L.dedges, AffOn H (segment ℝ e.1 e.2)
  eq : M.dedges = Prod.map H H '' L.dedges

lemma edgeSystem_map (hi : Function.Injective H) (h : ∀ e ∈ L.dedges, AffOn H (segment ℝ e.1 e.2)) :
    EdgeSystem ℝ (fun e : L.dedges => H e.1.1) (fun e : L.dedges => H e.1.2) where
  inj i j u u' hu hu' he := by
    rw [← (h _ i.2).comb hu.1 hu.2.le, ← (h _ j.2).comb hu'.1 hu'.2.le] at he
    exact L.edgeSystem.inj i j u u' hu hu' (hi he)
  ends i := let ⟨j, hj⟩ := L.edgeSystem.ends i; ⟨j, congrArg H hj⟩
  starts i := let ⟨j, hj⟩ := L.edgeSystem.starts i; ⟨j, congrArg H hj⟩

lemma edgeSet_map : edgeSet (fun e : L.dedges => H e.1.1) (fun e : L.dedges => H e.1.2) = Prod.map H H '' L.dedges := by
  ext e
  constructor
  · rintro ⟨f, rfl⟩; exact ⟨f.1, f.2, rfl⟩
  · rintro ⟨f, hf, rfl⟩; exact ⟨⟨f, hf⟩, rfl⟩

lemma exists_image (hi : Function.Injective H) (h : ∀ e ∈ L.dedges, AffOn H (segment ℝ e.1 e.2)) : ∃ M, IsImage H L M := by
  obtain ⟨M, hM⟩ := (edgeSystem_map hi h).exists_link
  exact ⟨M, h, hM.trans edgeSet_map⟩

lemma IsImage.aff_sub (h : IsImage H L M) (hs : SubdividedBy L K) : ∀ e ∈ K.dedges, AffOn H (segment ℝ e.1 e.2) := fun _ he =>
  let ⟨_, hf, hsub⟩ := hs.exists_super he; (h.aff _ hf).mono hsub

/-- The image of a subdivision is a subdivision of the image. -/
lemma IsImage.subdividedBy (h : IsImage H L M) (hs : SubdividedBy L K) (h' : IsImage H K N) : SubdividedBy M N := by
  refine ⟨fun e he => ?_, fun e he => ?_⟩
  · rw [h.eq] at he
    obtain ⟨f, hf, rfl⟩ := he
    obtain ⟨q, hq⟩ := hs.vtx f hf
    exact ⟨H q, by rw [h'.eq]; exact ⟨_, hq, rfl⟩⟩
  · rw [h'.eq] at he
    obtain ⟨f, hf, rfl⟩ := he
    obtain ⟨a, b, hab, τ, τ', h1, h2, h3, e1, e2⟩ := hs.edge f hf
    refine ⟨H a, H b, by rw [h.eq]; exact ⟨_, hab, rfl⟩, τ, τ', h1, h2, h3, ?_, ?_⟩
    · rw [Prod.map_fst, e1, (h.aff _ hab).pt h1 (by linarith)]
    · rw [Prod.map_snd, e2, (h.aff _ hab).pt (by linarith) h3]

/-- **`M` is the image of `L`** under `H`, after a subdivision of `L`. -/
def MapsLink (H : (Fin 3 → ℝ) → Fin 3 → ℝ) (L M : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop := ∃ K, SubdividedBy L K ∧ IsImage H K M

/-- **Two images of a link are Δ-equivalent.** -/
theorem mapsLink_unique (hi : Function.Injective H) (h : MapsLink H L M) (h' : MapsLink H L M') : DeltaEquiv M M' := by
  obtain ⟨K, h1, h2⟩ := h
  obtain ⟨K', h3, h4⟩ := h'
  obtain ⟨N, h5, h6⟩ := h1.exists_common h3
  obtain ⟨P, hP⟩ := exists_image hi (h2.aff_sub h5)
  exact (h2.subdividedBy h5 hP).deltaEquiv.trans _ _ _ ((h4.subdividedBy h6 hP).deltaEquiv.symm _ _)

/-- An edge that no plane of the list crosses is not cut. -/
theorem exists_cut_planes (l : List (((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ)) (L : PolygonalLink ℝ (Fin 3 → ℝ)) :
    ∃ K, SubdividedBy L K ∧ (∀ e ∈ K.dedges, ∀ i ∈ l, OneSided i.1 i.2 e.1 e.2 e.2) ∧
      ∀ e ∈ L.dedges, (∀ i ∈ l, OneSided i.1 i.2 e.1 e.2 e.2) → e ∈ K.dedges := by
  -- the points in which the planes cross the edges
  let C : ((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ → (Fin 3 → ℝ) × (Fin 3 → ℝ) → Set (Fin 3 → ℝ) := fun i e =>
    {z | (i.1 e.1 - i.2) * (i.1 e.2 - i.2) < 0 ∧ z ∈ segment ℝ e.1 e.2 ∧ i.1 z = i.2}
  have hC : ∀ i e, (C i e).Finite := fun i e => by
    refine Set.Subsingleton.finite ?_
    rintro z ⟨h1, h2, h3⟩ z' ⟨-, h2', h3'⟩
    have hne : i.1 e.2 - i.1 e.1 ≠ 0 := fun h => by
      have : i.1 e.2 = i.1 e.1 := by linarith
      rw [this] at h1; nlinarith [mul_self_nonneg (i.1 e.1 - i.2)]
    rw [segment_eq_image'] at h2 h2'
    obtain ⟨s, -, rfl⟩ := h2
    obtain ⟨s', -, rfl⟩ := h2'
    simp only [map_add, map_smul, map_sub, smul_eq_mul] at h3 h3'
    have : (s - s') * (i.1 e.2 - i.1 e.1) = 0 := by linarith
    rw [sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right hne)]
  have side : ∀ (i : ((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ) (p q : Fin 3 → ℝ), 0 ≤ (i.1 p - i.2) * (i.1 q - i.2) → OneSided i.1 i.2 p q q :=
    fun i p q h => oneSided_of h (mul_self_nonneg _) h
  have cross : ∀ (i : ((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ) (p q : Fin 3 → ℝ), OneSided i.1 i.2 p q q → 0 ≤ (i.1 p - i.2) * (i.1 q - i.2) := by
    rintro i p q (⟨h1, h2, -⟩ | ⟨h1, h2, -⟩)
    · exact mul_nonneg_of_nonpos_of_nonpos (by linarith) (by linarith)
    · exact mul_nonneg (by linarith) (by linarith)
  -- a segment inside of a segment that is not crossed is not crossed
  have inner : ∀ (i : ((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ) (p q p' q' : Fin 3 → ℝ), OneSided i.1 i.2 p q q → p' ∈ segment ℝ p q →
      q' ∈ segment ℝ p q → OneSided i.1 i.2 p' q' q' := by
    rintro i p q p' q' (⟨h1, h2, -⟩ | ⟨h1, h2, -⟩) hp hq
    · have hc := (convex_halfSpace_le i.1.isLinear i.2).segment_subset (show p ∈ {w | i.1 w ≤ i.2} from h1) h2
      exact Or.inl ⟨hc hp, hc hq, hc hq⟩
    · have hc := (convex_halfSpace_ge i.1.isLinear i.2).segment_subset (show p ∈ {w | i.2 ≤ i.1 w} from h1) h2
      exact Or.inr ⟨hc hp, hc hq, hc hq⟩
  set P : Set (Fin 3 → ℝ) := ⋃ i ∈ {i | i ∈ l}, ⋃ e ∈ L.dedges, C i e with hP
  have hPf : P.Finite := l.finite_toSet.biUnion fun i _ => L.dedges_finite.biUnion fun e _ => hC i e
  have memP : ∀ {i e z}, i ∈ l → e ∈ L.dedges → z ∈ C i e → z ∈ P := fun h1 h2 h3 => mem_iUnion₂.2 ⟨_, h1, mem_iUnion₂.2 ⟨_, h2, h3⟩⟩
  obtain ⟨K, h1, h2⟩ := exists_cut_at hPf L fun z hz => by
    obtain ⟨i, -, hz⟩ := mem_iUnion₂.1 hz
    obtain ⟨e, he, hz⟩ := mem_iUnion₂.1 hz
    exact mem_carrier.2 ⟨e, he, hz.2.1⟩
  refine ⟨K, h1, fun e he i hi => ?_, fun e he hs => ?_⟩
  · by_contra hcon
    have h3 : (i.1 e.1 - i.2) * (i.1 e.2 - i.2) < 0 := not_le.1 fun h => hcon (side i _ _ h)
    obtain ⟨s, s0, s1, hz⟩ := exists_cross h3
    have hzs : (1 - s) • e.1 + s • e.2 ∈ segment ℝ e.1 e.2 := ⟨1 - s, s, by linarith, s0.le, by ring, rfl⟩
    obtain ⟨f, hf, hsub⟩ := h1.exists_super he
    have h4 : (i.1 f.1 - i.2) * (i.1 f.2 - i.2) < 0 := not_le.1 fun h =>
      hcon (inner i _ _ _ _ (side i _ _ h) (hsub (left_mem_segment ℝ _ _)) (hsub (right_mem_segment ℝ _ _)))
    have h5 : (1 - s) • e.1 + s • e.2 ∈ vset K := h2 ▸ Or.inr (memP hi hf ⟨h4, hsub hzs, hz⟩)
    obtain ⟨g, hg, h6⟩ := h5
    have ne1 : (1 - s) • e.1 + s • e.2 ≠ e.1 := fun h => by rw [h] at hz; simp [hz] at h3
    have ne2 : (1 - s) • e.1 + s • e.2 ≠ e.2 := fun h => by rw [h] at hz; simp [hz] at h3
    by_cases hge : e = g
    · exact ne1 (h6.symm.trans (by rw [hge]))
    · rcases dedges_meet he hg hge hzs (h6 ▸ left_mem_segment ℝ _ _) with ⟨h, -⟩ | ⟨h, -⟩
      exacts [ne2 h, ne1 h]
  · obtain ⟨a, b⟩ := e
    obtain ⟨τ, τ', t0, t1, t2, t3, hK⟩ := h1.exists_cover he le_rfl one_pos
    obtain rfl : τ = 0 := le_antisymm t1 t0
    rw [pt_zero] at hK
    rcases eq_or_lt_of_le t3 with rfl | t3
    · rwa [pt_one] at hK
    exfalso
    have hne := dedges_ne he
    have hz : pt a b τ' ∈ segment ℝ a b := pt_mem t2.le t3.le
    have ne1 : pt a b τ' ≠ a := fun h => by have := pt_injective hne (h.trans pt_zero.symm); linarith
    have ne2 : pt a b τ' ≠ b := fun h => by have := pt_injective hne (h.trans pt_one.symm); linarith
    have only : ∀ f ∈ L.dedges, pt a b τ' ∈ segment ℝ f.1 f.2 → (a, b) = f := fun f hf h => by
      by_contra hne'
      rcases dedges_meet he hf hne' hz h with ⟨h, -⟩ | ⟨h, -⟩
      exacts [ne2 h, ne1 h]
    have hv := end_mem_vset hK
    rw [h2] at hv
    rcases hv with ⟨f, hf, h3⟩ | hv
    · have := only f hf (h3 ▸ left_mem_segment ℝ _ _)
      subst this; exact ne1 h3.symm
    · obtain ⟨i, hi, hv⟩ := mem_iUnion₂.1 hv
      obtain ⟨f, hf, h3, h4, -⟩ := mem_iUnion₂.1 hv
      have := only f hf h4
      subst this
      exact absurd (cross i _ _ (hs i hi)) (not_le.2 h3)

/-- **Every link has an image.** -/
theorem exists_mapsLink (hH : IsPL ℝ H) (hi : Function.Injective H) (L : PolygonalLink ℝ (Fin 3 → ℝ)) : ∃ M, MapsLink H L M := by
  obtain ⟨l, hl⟩ := exists_planes hH
  obtain ⟨K, h1, h2, -⟩ := exists_cut_planes l L
  obtain ⟨M, hM⟩ := exists_image (L := K) hi fun e he => (hl e.1 e.2 e.2 (h2 e he)).mono
    (segment_subset_convexHull (by simp) (by simp))
  exact ⟨M, K, h1, hM⟩

/-- The image of a Δ-move across a triangle on which `H` is affine. -/
lemma carry_small (hi : Function.Injective H) (h : IsDelta L L' a b x) (hs : SubdividedBy L K) (haff : ∀ e ∈ K.dedges, AffOn H (segment ℝ e.1 e.2))
    (hab : (a, b) ∈ K.dedges) (hA : AffOn H (convexHull ℝ {a, b, x})) : ∃ M M', MapsLink H L M ∧ MapsLink H L' M' ∧ DeltaEquiv M M' := by
  have ha : a ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hb : b ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hx : x ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hc := convex_convexHull ℝ ({a, b, x} : Set (Fin 3 → ℝ))
  have tri : ∀ e ∈ K.dedges, convexHull ℝ {a, b, x} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ a b := fun e he => by
    obtain ⟨f, hf, hsub⟩ := hs.exists_super he
    exact (inter_subset_inter_right _ hsub).trans (h.tri f hf)
  obtain ⟨K', -, hK'⟩ := K.exists_isDelta hab h.ca h.cb_ne h.seg tri
  -- the new link is a subdivision
  have hs' : SubdividedBy L' K' := by
    refine ⟨fun e he => ?_, fun e he => ?_⟩
    · rcases h.cases he with ⟨h1, h2⟩ | rfl | rfl
      · obtain ⟨q, hq⟩ := hs.vtx e h1
        refine ⟨q, ?_⟩
        rw [hK'.eq]
        refine Or.inl ⟨hq, fun h3 => h2 ?_⟩
        have h4 : e.1 = a := congrArg Prod.fst h3
        exact Prod.ext h4 (dedges_fst_unique (L := L) (a := a) (h4 ▸ h1) h.mem)
      · exact ⟨_, hK'.ac⟩
      · exact ⟨_, hK'.cb⟩
    · rcases hK'.cases he with ⟨h1, h2⟩ | rfl | rfl
      · obtain ⟨a', b', h3, τ, τ', t1, t2, t3, e1, e2⟩ := hs.edge e h1
        refine ⟨a', b', ?_, τ, τ', t1, t2, t3, e1, e2⟩
        rw [h.eq]
        refine Or.inl ⟨h3, fun h4 => h2 ?_⟩
        obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h4
        exact edge_eq_of_mem h1 hab (e1 ▸ pt_mem t1 (by linarith)) (e2 ▸ pt_mem (by linarith) t3)
      · exact ⟨a, x, h.ac, 0, 1, le_rfl, one_pos, le_rfl, pt_zero.symm, pt_one.symm⟩
      · exact ⟨x, b, h.cb, 0, 1, le_rfl, one_pos, le_rfl, pt_zero.symm, pt_one.symm⟩
  have haff' : ∀ e ∈ K'.dedges, AffOn H (segment ℝ e.1 e.2) := fun e he => by
    rcases hK'.cases he with ⟨h1, -⟩ | rfl | rfl
    exacts [haff e h1, hA.mono (hc.segment_subset ha hx), hA.mono (hc.segment_subset hx hb)]
  obtain ⟨M, hM⟩ := exists_image hi haff
  obtain ⟨M', hM'⟩ := exists_image hi haff'
  refine ⟨M, M', ⟨K, hs, hM⟩, ⟨K', hs', hM'⟩, IsDelta.deltaEquiv (a := H a) (b := H b) (c := H x) ⟨?_, ?_, ?_⟩⟩
  · rw [hM.eq]; exact ⟨_, hab, rfl⟩
  · rw [hM.eq]
    rintro _ ⟨e, he, rfl⟩ y ⟨hy, hy'⟩
    obtain ⟨A, hA⟩ := hA
    have h1 : convexHull ℝ {H a, H b, H x} = H '' convexHull ℝ {a, b, x} := by
      rw [hA.image_eq, AffineMap.image_convexHull, image_insert_eq, image_pair, hA ha, hA hb, hA hx]
    obtain ⟨u, hu, rfl⟩ := h1 ▸ hy
    obtain ⟨α, β, h2, h3, h4, h5⟩ := hy'
    obtain rfl : α = 1 - β := by linarith
    rw [Prod.map_fst, Prod.map_snd, ← (haff e he).comb h3 (by linarith)] at h5
    have h6 := hi h5
    have h7 := tri e he ⟨hu, h6 ▸ ⟨1 - β, β, h2, h3, h4, rfl⟩⟩
    obtain ⟨α, β, h2, h3, h4, rfl⟩ := h7
    obtain rfl : α = 1 - β := by linarith
    rw [(haff _ hab).comb h3 (by linarith)]
    exact ⟨1 - β, β, h2, h3, h4, rfl⟩
  · rw [hM'.eq, hM.eq, hK'.eq, image_union, image_diff (hi.prodMap hi), image_pair, image_singleton]; rfl

/-- **Δ-equivalent links have Δ-equivalent images** under a piecewise-linear bijection of space. -/
theorem DeltaEquiv.mapsLink (hH : IsPL ℝ H) (hi : Function.Injective H) (h : DeltaEquiv L L') (hM : MapsLink H L M) (hM' : MapsLink H L' M') :
    DeltaEquiv M M' := by
  let R : PolygonalLink ℝ (Fin 3 → ℝ) → PolygonalLink ℝ (Fin 3 → ℝ) → Prop := fun L L' =>
    ∀ M M', MapsLink H L M → MapsLink H L' M' → DeltaEquiv M M'
  have one : ∀ {L L' M M'}, MapsLink H L M → MapsLink H L' M' → DeltaEquiv M M' → R L L' := fun h1 h2 h3 N N' h4 h5 =>
    ((mapsLink_unique hi h4 h1).trans _ _ _ h3).trans _ _ _ (mapsLink_unique hi h2 h5)
  have hR : Equivalence R := ⟨fun L M M' h1 h2 => mapsLink_unique hi h1 h2, fun h M M' h1 h2 => (h M' M h2 h1).symm _ _,
    fun {L₁ L₂ L₃} h h' M M' h1 h2 => by
      obtain ⟨N, hN⟩ := exists_mapsLink hH hi L₂
      exact (h M N h1 hN).trans _ _ _ (h' N M' hN h2)⟩
  have sub : ∀ {L L'}, SubdividedBy L L' → R L L' := fun h1 M M' h2 ⟨K, h3, h4⟩ => mapsLink_unique hi h2 ⟨K, h1.trans h3, h4⟩
  obtain ⟨l, hl⟩ := exists_planes hH
  have flat : ∀ a b x, x ∈ openSegment ℝ a b → Holds R a b x := fun a b x hx L L' h => sub (SubdividedBy.of_flat h hx).1
  have small : ∀ a b x, Frame ℝ a b x → (∀ i ∈ l, OneSided i.1 i.2 a b x) → Holds R a b x := fun a b x _ h L L' hd => by
    obtain ⟨K, h1, h2, h3⟩ := exists_cut_planes l L
    obtain ⟨M, M', h4, h5, h6⟩ := carry_small hi hd h1 (fun e he => (hl e.1 e.2 e.2 (h2 e he)).mono
      (segment_subset_convexHull (by simp) (by simp))) (h3 _ hd.mem fun i hil => (h i hil).imp (fun k => ⟨k.1, k.2.1, k.2.1⟩) fun k => ⟨k.1, k.2.1, k.2.1⟩)
      (hl a b x h)
    exact one h4 h5 h6
  have all := holds_of_sides hR flat l (fun i => i.1) (fun i => i.2) hereditary_frame small
  have key : R L L' := by
    clear hM hM'
    induction h with
    | rel L L' h =>
      rcases h.dedges with h | ⟨a, b, x, h⟩
      · have h1 := SeifertSurface.SubdividedBy.refl L
        exact sub ⟨h ▸ h1.vtx, h ▸ h1.edge⟩
      · rcases SeifertSurface.frame_or h with h1 | ⟨r, r0, r1, rfl⟩
        · exact all a b x h1 _ _ h
        · refine flat a b _ ?_ _ _ h
          have h2 := pt_mem_openSegment (a := a) (b := b) r0 r1
          rwa [pt_zero, pt_one] at h2
    | refl L => exact hR.refl L
    | symm _ _ _ ih => exact hR.symm ih
    | trans _ _ _ _ _ ih1 ih2 => exact hR.trans ih1 ih2
  exact key M M' hM hM'

end QOU.MathlibExt.PL
