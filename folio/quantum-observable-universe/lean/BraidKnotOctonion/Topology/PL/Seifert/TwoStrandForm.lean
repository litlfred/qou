/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.TurningStrands
import BraidKnotOctonion.Topology.PL.Seifert.AffineImage
import BraidKnotOctonion.Topology.PL.Seifert.CarryPart
import BraidKnotOctonion.Topology.PL.ReverseComponentsMove
import BraidKnotOctonion.Topology.PL.ConnectedSum.AffineIsotopy
import BraidKnotOctonion.Topology.PL.Skein.Spread

set_option autoImplicit false

/-!
# A link that bounds an annulus and has a trivial component is a closed two-strand braid up to orientation

* `exists_affine_corner` : each triangle goes to the standard triangle under an affine map of positive determinant,
* `SeifertSurface.exists_two_strand_form` : **let `L` be a link with two components that bounds a connected surface of Euler characteristic
  `0`, and let one component be trivial. Then `L` is a link that reads a word with at most two strands, with some components reversed.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Module

lemma det_reflLinear : LinearMap.det (reflLinear : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) = -1 := by
  have h : (reflLinear : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) =
      LinearMap.pi fun i => ((![1, 1, -1] : Fin 3 → ℝ) i • LinearMap.id) ∘ₗ LinearMap.proj i := by
    ext x i; fin_cases i <;> simp [reflLinear]
  rw [h, LinearMap.det_pi, Fin.prod_univ_three]
  simp only [LinearMap.det_smul, LinearMap.det_id, finrank_self]
  simp

/-- **A triangle goes to the standard triangle under an affine map of positive determinant.** -/
theorem exists_affine_corner {a b c : Fin 3 → ℝ} (F : Frame ℝ a b c) :
    ∃ f : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ), 0 < LinearMap.det (f.linear : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) ∧ f a = corner 0 ∧ f b = corner 1 ∧
      f c = corner 2 := by
  have h3 : finrank ℝ (Fin 3 → ℝ) = 3 := by simp
  have basis : ∀ {a b c : Fin 3 → ℝ}, Frame ℝ a b c → ∃ B : Basis (Fin 3) ℝ (Fin 3 → ℝ), B 0 = b - a ∧ B 1 = c - a := by
    intro a b c F
    obtain ⟨u, hu⟩ := exists_not_mem_span_pair h3 (b - a) (c - a)
    have li : LinearIndependent ℝ ![b - a, c - a, u] := by
      rw [Fintype.linearIndependent_iff]
      intro d hd
      rw [Fin.sum_univ_three] at hd
      change d 0 • (b - a) + d 1 • (c - a) + d 2 • u = 0 at hd
      have d2 : d 2 = 0 := by
        by_contra hne
        refine hu (Submodule.mem_span_pair.2 ⟨-((d 2)⁻¹ * d 0), -((d 2)⁻¹ * d 1), ?_⟩)
        have : u = (d 2)⁻¹ • (d 2 • u) := by rw [smul_smul, inv_mul_cancel₀ hne, one_smul]
        rw [this, show d 2 • u = -(d 0 • (b - a) + d 1 • (c - a)) from (neg_eq_of_add_eq_zero_right hd).symm]
        module
      rw [d2, zero_smul, add_zero] at hd
      obtain ⟨d0, d1⟩ := F _ _ hd
      intro i; fin_cases i
      exacts [d0, d1, d2]
    refine ⟨basisOfLinearIndependentOfCardEqFinrank li (by simp), ?_, ?_⟩ <;> rw [coe_basisOfLinearIndependentOfCardEqFinrank] <;> rfl
  have F₀ : Frame ℝ (corner 0) (corner 1) (corner 2) := by
    intro u v h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    change u * (0 - 1) + v * (-1 - 1) = 0 at h0
    change u * (1 - 0) + v * (-1 - 0) = 0 at h1
    constructor <;> linarith
  obtain ⟨B, b0, b1⟩ := basis F
  obtain ⟨C, c0, c1⟩ := basis F₀
  set e := B.equiv C (Equiv.refl _) with he
  have go : ∀ e : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ), 0 < LinearMap.det (e : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) → e (b - a) = corner 1 - corner 0 →
      e (c - a) = corner 2 - corner 0 → ∃ f : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ), 0 < LinearMap.det (f.linear : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) ∧
        f a = corner 0 ∧ f b = corner 1 ∧ f c = corner 2 := by
    intro e h1 h2 h3
    refine ⟨AffineEquiv.mk' (fun x => e (x - a) + corner 0) e a (fun x => by simp), h1, by change e (a - a) + corner 0 = _; simp, ?_, ?_⟩
    · change e (b - a) + corner 0 = _; rw [h2, sub_add_cancel]
    · change e (c - a) + corner 0 = _; rw [h3, sub_add_cancel]
  have e1 : e (b - a) = corner 1 - corner 0 := by rw [← b0, he, Basis.equiv_apply, ← c0]; rfl
  have e2 : e (c - a) = corner 2 - corner 0 := by rw [← b1, he, Basis.equiv_apply, ← c1]; rfl
  have ne : LinearMap.det (e : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) ≠ 0 := (LinearEquiv.isUnit_det' e).ne_zero
  rcases ne.lt_or_gt with h | h
  · refine go (e.trans reflLinear) ?_ ?_ ?_
    · rw [LinearEquiv.coe_trans, LinearMap.det_comp, det_reflLinear]; linarith
    · rw [LinearEquiv.trans_apply, e1]
      ext i; fin_cases i <;> simp [reflLinear, corner]
    · rw [LinearEquiv.trans_apply, e2]
      ext i; fin_cases i <;> simp [reflLinear, corner]
  · exact go e h e1 e2

/-! ### The affine image of a triangle, its subdivision and its walls -/

section map

variable (f : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ))

lemma map_pt_affine (a b : Fin 3 → ℝ) (τ : ℝ) : f (pt a b τ) = pt (f a) (f b) τ := by
  unfold pt
  rw [affine_apply f (a + _), affine_apply f a, affine_apply f b, map_add, map_smul, map_sub]
  module

lemma mem_dedges_map {L : PolygonalLink ℝ (Fin 3 → ℝ)} {a b : Fin 3 → ℝ} (h : (a, b) ∈ L.dedges) : (f a, f b) ∈ (L.map f).dedges := by
  rw [dedges_map]; exact ⟨a, b, h, rfl⟩

lemma SubdividedBy.map {N M : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy N M) : SubdividedBy (N.map f) (M.map f) where
  vtx e he := by
    rw [dedges_map] at he
    obtain ⟨a, b, hab, rfl⟩ := he
    obtain ⟨q, hq⟩ := h.vtx _ hab
    exact ⟨_, mem_dedges_map f hq⟩
  edge e he := by
    rw [dedges_map] at he
    obtain ⟨x, y, hxy, rfl⟩ := he
    obtain ⟨a, b, hab, τ, τ', h0, h1, h2, e1, e2⟩ := h.edge _ hxy
    have e1 : x = _ := e1
    have e2 : y = _ := e2
    exact ⟨_, _, mem_dedges_map f hab, τ, τ', h0, h1, h2, by rw [← map_pt_affine, ← e1], by rw [← map_pt_affine, ← e2]⟩

lemma Around.map {M : PolygonalLink ℝ (Fin 3 → ℝ)} {p q r : Fin 3 → ℝ} (h : SeifertSurface.Around M p q r) :
    SeifertSurface.Around (M.map f) (f p) (f q) (f r) := by
  obtain ⟨N, h1, h2⟩ := h
  refine ⟨N.map f, ?_, h2.map f⟩
  rw [dedges_map, h1]
  ext e
  constructor
  · rintro ⟨a, b, h, rfl⟩
    rcases h with h | h | h <;> obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
    exacts [.inl rfl, .inr (.inl rfl), .inr (.inr rfl)]
  · rintro (rfl | rfl | rfl)
    exacts [⟨_, _, .inl rfl, rfl⟩, ⟨_, _, .inr (.inl rfl), rfl⟩, ⟨_, _, .inr (.inr rfl), rfl⟩]

lemma SeifertSurface.WallAt.map {K : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K} {a m b : Fin 3 → ℝ} (h : S.WallAt a m b) :
    (S.map f).WallAt (f a) (f m) (f b) := by
  obtain ⟨g, h1, h2, u, hu⟩ := h
  let ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := g ∘ₗ (f.linear.symm : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ))
  obtain ⟨κ, hψ⟩ : ∃ κ, ∀ x, ψ (f x) = g x + κ := ⟨ψ (f 0), fun x => by rw [affine_apply f x, map_add]; simp [ψ]⟩
  have hl : ∀ t, (S.map f).hl t = f '' S.hl t := fun t => by
    have : f '' S.hl t = _ := f.toAffineMap.image_convexHull _
    rw [this, ← Set.range_comp]; rfl
  refine ⟨ψ, by rw [hψ, hψ]; linarith, by rw [hψ, hψ]; linarith, f.linear u, fun t ht y hy e => ?_⟩
  rw [hl] at ht hy
  obtain ⟨m', hm', e'⟩ := ht
  obtain rfl := f.injective e'
  obtain ⟨x, hx, rfl⟩ := hy
  rw [hψ, hψ] at e
  obtain ⟨s, hs, rfl⟩ := hu t hm' x hx (by linarith)
  exact ⟨s, hs, by rw [affine_apply f (m' + _), affine_apply f m', map_add, map_smul]; abel⟩

end map

/-! ### A part of a link that is closed under successors -/

section part

variable {N M : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **A component with one edge in a part lies in this part.** -/
lemma comp_subset_part (hM : M.dedges ⊆ N.dedges) {i : Fin N.k} {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ (N.comp i).dedges) (h : e ∈ M.dedges) :
    (N.comp i).dedges ⊆ M.dedges := by
  obtain ⟨k₀, rfl⟩ := he
  have step : ∀ k, ((N.comp i).v k, (N.comp i).v ((N.comp i).next k)) ∈ M.dedges →
      ((N.comp i).v ((N.comp i).next k), (N.comp i).v ((N.comp i).next ((N.comp i).next k))) ∈ M.dedges := by
    intro k hk
    obtain ⟨c, hc⟩ := PolygonalLink.exists_next hk
    have : c = (N.comp i).v ((N.comp i).next ((N.comp i).next k)) := dedges_fst_unique (hM hc) ⟨i, _, rfl⟩
    rwa [← this]
  have all : ∀ m : ℕ, ((N.comp i).v (k₀ + Fin.ofNat _ m), (N.comp i).v ((N.comp i).next (k₀ + Fin.ofNat _ m))) ∈ M.dedges := by
    intro m
    induction m with
    | zero =>
      have : k₀ + Fin.ofNat ((N.comp i).n + 1) 0 = k₀ := add_zero k₀
      rw [this]; exact h
    | succ m ih =>
      have : k₀ + Fin.ofNat ((N.comp i).n + 1) (m + 1) = (N.comp i).next (k₀ + Fin.ofNat _ m) := by
        ext; simp [Polygon.next, Fin.val_add, Fin.ofNat, add_assoc]
      rw [this]; exact step _ ih
  rintro _ ⟨k, rfl⟩
  have := all (k - k₀).val
  rwa [show Fin.ofNat _ (k - k₀).val = k - k₀ from Fin.ext (Nat.mod_eq_of_lt (k - k₀).2), add_sub_cancel] at this

/-- A link with a part that is one component and with more components has a vertex off this part. -/
lemma exists_vertex_off (hM : M.dedges ⊆ N.dedges) (h1 : M.k = 1) (h2 : N.k = 2) : ∃ z ∈ vset N, z ∉ vset M := by
  by_contra hcon
  push_neg at hcon
  have : N.dedges = M.dedges := by
    refine Set.Subset.antisymm (fun e he => ?_) hM
    obtain ⟨e', h3, h4⟩ := hcon e.1 ⟨e, he, rfl⟩
    have h5 : e'.2 = e.2 := dedges_fst_unique (a := e.1) (by rw [← h4]; exact hM h3) he
    rwa [show e = e' from Prod.ext h4.symm h5.symm]
  have := DeltaEquiv.card_eq (deltaEquiv_of_dedges_eq this)
  omega

/-- **Reverse the components off a part.** -/
lemma exists_revComps_off (hM : M.dedges ⊆ N.dedges) {C : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hC : Disjoint M.dedges (Prod.swap '' C))
    (hN : N.dedges = M.dedges ∪ Prod.swap '' C) : ∃ (B : PolygonalLink ℝ (Fin 3 → ℝ)) (s : Fin B.k → Prop) (_ : DecidablePred s),
      B.dedges = M.dedges ∪ C ∧ DeltaEquiv N (B.revComps s) := by
  have h0 : ∀ i : Fin N.k, ∃ b : Bool, b = true ↔ ¬ (N.comp i).dedges ⊆ M.dedges := fun i => by
    by_cases h : (N.comp i).dedges ⊆ M.dedges
    exacts [⟨false, by simp [h]⟩, ⟨true, by simp [h]⟩]
  choose b hb using h0
  let s : Fin N.k → Prop := fun i => b i = true
  have hs : ∀ i, s i → ∀ e ∈ (N.comp i).dedges, e ∈ Prod.swap '' C := fun i hi e he =>
    (hN ▸ (⟨i, he⟩ : e ∈ N.dedges) : e ∈ M.dedges ∪ _).resolve_left fun h => (hb i).1 hi (comp_subset_part hM he h)
  haveI hd : DecidablePred s := fun i => inferInstanceAs (Decidable (b i = true))
  letI hd' : DecidablePred (α := Fin (N.revComps s).k) s := hd
  refine ⟨N.revComps s, s, hd, ?_, deltaEquiv_of_dedges_eq ?_⟩
  · ext ⟨a, b⟩
    rw [mem_dedges_revComps]
    constructor
    · rintro ⟨i, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
      · obtain ⟨⟨x, y⟩, h3, h4⟩ := hs i h1 _ h2
        obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h4
        exact .inr h3
      · exact .inl (not_not.1 (mt (hb i).2 h1) h2)
    · rintro (h | h)
      · obtain ⟨i, hi⟩ := hM h
        exact ⟨i, .inr ⟨fun h' => (hb i).1 h' (comp_subset_part hM hi h), hi⟩⟩
      · have h' : (b, a) ∈ Prod.swap '' C := ⟨_, h, rfl⟩
        obtain ⟨i, hi⟩ : (b, a) ∈ N.dedges := hN ▸ .inr h'
        exact ⟨i, .inl ⟨(hb i).2 fun h1 => hC.le_bot ⟨h1 hi, h'⟩, hi⟩⟩
  · ext ⟨a, b⟩
    refine Iff.trans ?_ (mem_dedges_revComps (L := N.revComps s) (s := s) (a := a) (b := b)).symm
    constructor
    · rintro ⟨i, hi⟩
      refine ⟨i, ?_⟩
      by_cases h : s i
      · refine .inl ⟨h, ?_⟩
        change (b, a) ∈ (if s i then (N.comp i).rev else N.comp i).dedges
        rw [if_pos h, Polygon.mem_dedges_rev]; exact hi
      · refine .inr ⟨h, ?_⟩
        change (a, b) ∈ (if s i then (N.comp i).rev else N.comp i).dedges
        rwa [if_neg h]
    · rintro ⟨i, ⟨h, h'⟩ | ⟨h, h'⟩⟩
      · change (b, a) ∈ (if s i then (N.comp i).rev else N.comp i).dedges at h'
        rw [if_pos h, Polygon.mem_dedges_rev] at h'; exact ⟨i, h'⟩
      · change (a, b) ∈ (if s i then (N.comp i).rev else N.comp i).dedges at h'
        rw [if_neg h] at h'; exact ⟨i, h'⟩

end part

/-- **A link with two components that bounds a connected surface of Euler characteristic `0`, one component being trivial, is the closure of
a word with at most two strands, up to the direction of its components.** -/
theorem SeifertSurface.exists_two_strand_form {L M : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L) (hk : L.k = 2) (hc : S.Connected)
    (he : S.euler = 0) (hM : M.dedges ⊆ L.dedges) (hu : DeltaEquiv unknot M) :
    ∃ (B L' : PolygonalLink ℝ (Fin 3 → ℝ)) (s : Fin B.k → Prop) (_ : DecidablePred s) (m : ℕ) (l : List (Fin m × Bool)),
      m ≤ 1 ∧ DeltaEquiv L (B.revComps s) ∧ DeltaEquiv B L' ∧ Reads L' l := by
  have hL : L.dedges.Nonempty := ⟨_, ⟨0, by omega⟩, 0, rfl⟩
  -- the trivial component is a triangle
  obtain ⟨K₀, S₀, M₀, l0, s0, c0, x0, m0, sub⟩ : BoundsPart L unknot 0 := (boundsPart_iff_of_deltaEquiv hu).2
    ⟨L, S, M, .refl _, hc.simple hL, hc, he, hM, SubdividedBy.refl M⟩
  have F₀ : Frame ℝ (![0, 0, 0] : Fin 3 → ℝ) ![1, 0, 0] ![0, 1, 0] := by
    intro u v h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp at h0 h1
    exact ⟨h0, h1⟩
  obtain ⟨K₁, S₁, M₁, a, b, c, l1, s1, c1, x1, m1, A1, F1, w2, w0, w1⟩ := S₀.exists_walls s0 m0 ⟨unknot, dedges_unknot, sub⟩ F₀
  -- the standard triangle
  obtain ⟨f, hf, fa, fb, fc⟩ := exists_affine_corner F1
  have l2 : DeltaEquiv K₁ (K₁.map f) := deltaEquiv_affine (g := f.toAffineMap) (by simp) hf (by
    rw [dedges_map]; ext x
    constructor
    · rintro ⟨a, b, h, rfl⟩; exact ⟨_, h, rfl⟩
    · rintro ⟨⟨a, b⟩, h, rfl⟩; exact ⟨a, b, h, rfl⟩)
  have k2 : (K₁.map f).k = 2 := by
    rw [← hk]; exact (DeltaEquiv.card_eq ((l0.trans _ _ _ l1).trans _ _ _ l2)).symm
  have A2 := Around.map f A1
  have v2 := w2.map f
  have v0 := w0.map f
  have v1 := w1.map f
  rw [fa, fb, fc] at A2 v2 v0 v1
  have F₂ : Frame ℝ (corner 0) (corner 1) (corner 2) := by
    intro u v h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    change u * (0 - 1) + v * (-1 - 1) = 0 at h0
    change u * (1 - 0) + v * (-1 - 0) = 0 at h1
    constructor <;> linarith
  have m2 : (M₁.map f).dedges ⊆ (K₁.map f).dedges := by
    rw [dedges_map, dedges_map]
    rintro _ ⟨a, b, h, rfl⟩; exact ⟨a, b, m1 h, rfl⟩
  obtain ⟨K₃, S₃, M₃, g, r3, R3, sub3, hb3⟩ := (S₁.map f).exists_ready s1 (c1 c0) m2 A2 F₂
    (by intro i; fin_cases i; exacts [v2, v0, v1]) (exists_vertex_off m2 (A2.knot F₂) k2)
  have A3 : Around M₃ (corner 0) (corner 1) (corner 2) := by obtain ⟨N, h1, h2⟩ := A2; exact ⟨N, h1, h2.trans sub3⟩
  have run := Runs.of_around A3 F₂
  obtain ⟨I, _, nx, z, sd, N, T, l4, hN⟩ := R3.exists_turning r3.simple (r3.conn (c1 c0)) (r3.euler.trans (x1.trans x0)) hb3
  have l5 : DeltaEquiv L N := (((l0.trans _ _ _ l1).trans _ _ _ l2).trans _ _ _ r3.delta).trans _ _ _ l4
  obtain ⟨B, s, _, hB, l6⟩ : ∃ (B : PolygonalLink ℝ (Fin 3 → ℝ)) (s : Fin B.k → Prop) (_ : DecidablePred s),
      B.dedges = M₃.dedges ∪ range (fun r => (z r, z (nx r))) ∧ DeltaEquiv N (B.revComps s) := by
    rcases hN with hN | hN
    · refine ⟨N, fun _ => False, inferInstance, hN, deltaEquiv_of_dedges_eq ?_⟩
      ext ⟨a, b⟩
      rw [mem_dedges_revComps]
      simp only [false_and, false_or, not_false_eq_true, true_and]
      exact edge_mem_comp
    · have e : range (fun r => (z (nx r), z r)) = Prod.swap '' range (fun r => (z r, z (nx r))) := by rw [← Set.range_comp]; rfl
      rw [e] at hN
      refine exists_revComps_off (hN ▸ Set.subset_union_left) (Set.disjoint_left.2 ?_) hN
      rintro _ h ⟨_, ⟨r, rfl⟩, rfl⟩
      have h1 := Runs.turn_pos run h
      have h2 := (T.along r).turn_pos
      have h3 := turn_swap (z r) (z (nx r))
      change 0 < turn (z (nx r)) (z r) at h1
      linarith
  obtain ⟨L', m, l, hm, h7, h8⟩ := T.exists_two_strands run hB
  exact ⟨B, L', s, inferInstance, m, l, hm, l5.trans _ _ _ l6, GoodEquiv.deltaEquiv h7, h8⟩

end QOU.MathlibExt.PL
