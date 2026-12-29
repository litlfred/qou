/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.ArcUnique

set_option autoImplicit false

/-!
# Affine maps of positive determinant keep the link type

In dimension three every affine map of positive determinant is reached from the identity by at most
eight segments of injective affine maps (`affine_induction`). So it keeps link types
(`deltaEquiv_affine`) and classes of arcs (`ArcClass.map_mem`).

`exists_affine_match` : a plane with two marked points can be taken to any other such plane, side to
side, by such a map.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- All maps on the segment from `h` to `k` are injective. -/
def InjSegment (h k : E →ᵃ[ℝ] E) : Prop :=
  ∀ θ ∈ Icc (0 : ℝ) 1, Function.Injective ((1 - θ) • h + θ • k : E →ᵃ[ℝ] E)

lemma InjSegment.left {h k : E →ᵃ[ℝ] E} (H : InjSegment h k) : Function.Injective h := by
  simpa using H 0 ⟨le_rfl, zero_le_one⟩

/-- Precomposing, and moving by a translation. -/
lemma injSegment_of_linear {h k : E →ᵃ[ℝ] E}
    (H : ∀ θ ∈ Icc (0 : ℝ) 1, Function.Injective ((1 - θ) • h.linear + θ • k.linear)) :
    InjSegment h k := fun θ hθ => by
  rw [← AffineMap.linear_injective_iff]
  exact H θ hθ

/-- A vector of a space of dimension three outside the span of two others. -/
lemma exists_not_mem_span_pair (hE : finrank ℝ E = 3) (v w : E) :
    ∃ u : E, u ∉ Submodule.span ℝ {v, w} := by
  by_contra h
  push_neg at h
  have h1 : Submodule.span ℝ ({v, w} : Set E) = ⊤ := (Submodule.eq_top_iff').2 h
  have h2 := Submodule.finrank_add_le_finrank_add_finrank (Submodule.span ℝ {v})
    (Submodule.span ℝ ({w} : Set E))
  have h3 : ∀ x : E, finrank ℝ (Submodule.span ℝ ({x} : Set E)) ≤ 1 := fun x => by
    simpa using finrank_span_le_card (R := ℝ) ({x} : Set E)
  rw [← Submodule.span_insert, h1, finrank_top, hE] at h2
  have := h3 v
  have := h3 w
  omega

/-- A shear has positive determinant. -/
lemma det_shear_pos {f : E →ₗ[ℝ] ℝ} {d : E} (h : f d = 0) :
    0 < LinearMap.det (LinearMap.id + f.smulRight d) := by
  have := det_pos_of_path (E := E)
    (g := fun θ => (LinearMap.id + θ.1 • f.smulRight d).toAffineMap) (fun x => by simp)
    (fun x => by simp; fun_prop) (fun θ => by
      show Function.Injective (LinearMap.id + θ.1 • f.smulRight d : E →ₗ[ℝ] E)
      rw [injective_iff_map_eq_zero]
      intro x hx
      have e : x + θ.1 • f x • d = 0 := hx
      have e' := congrArg f e
      rw [map_add, map_smul, map_smul, h, smul_zero, smul_zero, add_zero, map_zero] at e'
      rwa [e', zero_smul, smul_zero, add_zero] at e) 1
  simpa using this

/-- A map of positive determinant that takes `v` to `w` and fixes some vector: the product of two
shears, by way of a vector `x` outside the plane of `v` and `w`. -/
lemma exists_det_pos_fix (hE : finrank ℝ E = 3) {v w : E} (hv : v ≠ 0) (hw : w ≠ 0) :
    ∃ (R : E →ₗ[ℝ] E) (u : E), 0 < LinearMap.det R ∧ R v = w ∧ u ≠ 0 ∧ R u = u := by
  obtain ⟨x, hx⟩ := exists_not_mem_span_pair hE v w
  have form : ∀ y ∈ ({v, w} : Set E), y ≠ 0 → ∃ f : E →ₗ[ℝ] ℝ, f y = 1 ∧ f x = 1 := by
    intro y hy hy0
    obtain ⟨f, h1, h2⟩ := exists_lam (a := (0 : E)) (b := y) (c := x) hy0.symm fun τ e => by
      refine hx ?_
      rw [e, lineMap_apply_module', sub_zero, add_zero]
      exact Submodule.smul_mem _ _ (Submodule.subset_span hy)
    rw [sub_zero] at h1 h2
    exact ⟨f, h1, h2⟩
  obtain ⟨f, f1, f2⟩ := form v (by simp) hv
  obtain ⟨f', f1', f2'⟩ := form w (by simp) hw
  obtain ⟨u, hu, hu0⟩ := (Submodule.ne_bot_iff _).1
    (LinearMap.ker_ne_bot_of_finrank_lt (f := f.prod f') (by simp [hE]))
  have hu1 : f u = 0 := congrArg Prod.fst (LinearMap.mem_ker.1 hu)
  have hu2 : f' u = 0 := congrArg Prod.snd (LinearMap.mem_ker.1 hu)
  refine ⟨(LinearMap.id + f'.smulRight (w - x)) ∘ₗ (LinearMap.id + f.smulRight (x - v)), u,
    ?_, ?_, hu0, ?_⟩
  · rw [LinearMap.det_comp]
    exact mul_pos (det_shear_pos (by rw [map_sub, f1', f2', sub_self]))
      (det_shear_pos (by rw [map_sub, f1, f2, sub_self]))
  · simp [f1, f2']
  · simp [hu1, hu2]

/-- **Induction along segments of injective maps.** -/
theorem affine_induction (hE : finrank ℝ E = 3) {Q : (E →ᵃ[ℝ] E) → Prop}
    (h0 : Q (AffineMap.id ℝ E)) (step : ∀ h k, InjSegment h k → Q h → Q k)
    {g : E →ᵃ[ℝ] E} (hg : 0 < LinearMap.det g.linear) : Q g := by
  haveI : Nontrivial E := Module.nontrivial_of_finrank_pos (R := ℝ) (by omega)
  -- one factor with a fixed vector
  have one : ∀ (h k : E →ᵃ[ℝ] E) (Z : E →ₗ[ℝ] E) (v : E), 0 < LinearMap.det h.linear → v ≠ 0 →
      Z v = v → 0 < LinearMap.det Z → k.linear = h.linear ∘ₗ Z → Q h → Q k := by
    intro h k Z v dh hv hZ dZ e Hh
    obtain ⟨X, -, hX⟩ := exists_quarter_turn hE hv one_pos (by rw [hZ, one_smul]) dZ
    have hi := injective_of_det_pos dh
    let m : E →ᵃ[ℝ] E := (h.linear ∘ₗ X).toAffineMap
    have mlin : m.linear = h.linear ∘ₗ X := rfl
    refine step m k (injSegment_of_linear fun θ hθ => ?_)
      (step h m (injSegment_of_linear fun θ hθ => ?_) Hh)
    · have : (1 - θ) • m.linear + θ • k.linear =
          h.linear ∘ₗ ((1 - θ) • (1 : ℝ) • X + θ • Z) := by
        ext x; simp [mlin, e]
      rw [this]; exact hi.comp (hX 1 one_pos θ hθ).2
    · have : (1 - θ) • h.linear + θ • m.linear =
          h.linear ∘ₗ ((1 - θ) • LinearMap.id + θ • (1 : ℝ) • X) := by
        ext x; simp [mlin]
      rw [this]; exact hi.comp (hX 1 one_pos θ hθ).1
  obtain ⟨v, hv⟩ := exists_ne (0 : E)
  have hgi := injective_of_det_pos hg
  have hgv : g.linear v ≠ 0 := fun e => hv (hgi (by rw [e, map_zero]))
  obtain ⟨R, u, dR, Rv, hu, Ru⟩ := exists_det_pos_fix hE hv hgv
  let e := LinearMap.equivOfDetNeZero R dR.ne'
  have he : ∀ x, R (e.symm x) = x := fun x => e.apply_symm_apply x
  let Z : E →ₗ[ℝ] E := e.symm.toLinearMap ∘ₗ g.linear
  have hZ : g.linear = R ∘ₗ Z := LinearMap.ext fun x => (he _).symm
  have dZ : 0 < LinearMap.det Z := by
    rw [hZ, LinearMap.det_comp] at hg
    exact (mul_pos_iff_of_pos_left dR).1 hg
  have Zv : Z v = v := (injective_of_det_pos dR) (by rw [← LinearMap.comp_apply, ← hZ, Rv])
  refine one R.toAffineMap g Z v dR hv Zv dZ hZ (one _ _ R u ?_ hu Ru dR ?_ h0)
  · rw [AffineMap.id_linear, LinearMap.det_id]; exact one_pos
  · rw [AffineMap.id_linear, LinearMap.id_comp]; rfl

/-- The path of maps from `id` to `k ∘ h⁻¹` that a segment gives. -/
lemma InjSegment.path {h k : E →ᵃ[ℝ] E} (H : InjSegment h k) :
    ∃ g : unitInterval → E →ᵃ[ℝ] E, (∀ x, g 0 x = x) ∧ (∀ x, Straight fun θ => g θ x) ∧
      (∀ θ, Function.Injective (g θ)) ∧ ∀ x, g 1 (h x) = k x := by
  let e := LinearEquiv.ofInjectiveEndo h.linear (h.linear_injective_iff.2 H.left)
  let i : E →ᵃ[ℝ] E := e.symm.toLinearMap.toAffineMap.comp
    (AffineMap.id ℝ E - AffineMap.const ℝ E (h 0))
  have hh : ∀ x, h x = e x + h 0 := fun x => by
    have := h.map_vadd 0 x
    simpa [e] using this
  have ih : ∀ x, i (h x) = x := fun x => by
    show e.symm (h x - h 0) = x
    rw [hh x, add_sub_cancel_right, e.symm_apply_apply]
  have hi : ∀ x, h (i x) = x := fun x => by
    rw [hh]
    show e (e.symm (x - h 0)) + h 0 = x
    rw [e.apply_symm_apply, sub_add_cancel]
  have ii : Function.Injective i := fun x y e => by rw [← hi x, ← hi y, e]
  refine ⟨fun θ => ((1 - θ.1) • h + θ.1 • k : E →ᵃ[ℝ] E).comp i, fun x => ?_, fun x => ?_,
    fun θ => (H θ.1 θ.2).comp ii, fun x => ?_⟩
  · show (1 - (0 : ℝ)) • h (i x) + (0 : ℝ) • k (i x) = x
    rw [hi]; module
  · refine ⟨x, k (i x) - x, fun θ => ?_⟩
    show (1 - θ.1) • h (i x) + θ.1 • k (i x) = _
    rw [hi]; module
  · show (1 - (1 : ℝ)) • h (i (h x)) + (1 : ℝ) • k (i (h x)) = k x
    rw [ih]; module

/-- **The image of an edge system under an injective affine map.** -/
theorem EdgeSystem.map {I : Type*} {s t : I → E} (h : EdgeSystem ℝ s t) {g : E →ᵃ[ℝ] E}
    (hg : Function.Injective g) : EdgeSystem ℝ (fun i => g (s i)) (fun i => g (t i)) where
  inj i j u u' hu hu' e := by
    have k : ∀ (u : ℝ) (x y : E), (1 - u) • g x + u • g y = g ((1 - u) • x + u • y) := by
      intro u x y
      have h1 := g.apply_lineMap x y u
      rw [AffineMap.lineMap_apply_module, AffineMap.lineMap_apply_module] at h1
      exact h1.symm
    rw [k, k] at e
    exact h.inj i j u u' hu hu' (hg e)
  ends i := (h.ends i).imp fun _ e => congrArg g e
  starts i := (h.starts i).imp fun _ e => congrArg g e

/-- The image of a link under an injective affine map. -/
lemma PolygonalLink.exists_map (L : PolygonalLink ℝ E) {g : E →ᵃ[ℝ] E}
    (hg : Function.Injective g) :
    ∃ L' : PolygonalLink ℝ E, L'.dedges = Prod.map g g '' L.dedges := by
  haveI := L.dedges_finite.to_subtype
  obtain ⟨L', e⟩ := (L.edgeSystem.map hg).exists_link
  refine ⟨L', e.trans ?_⟩
  ext x
  constructor
  · rintro ⟨i, rfl⟩; exact ⟨_, i.2, rfl⟩
  · rintro ⟨y, hy, rfl⟩; exact ⟨⟨y, hy⟩, rfl⟩

/-- **Affine maps of positive determinant keep the link type.** -/
theorem deltaEquiv_affine (hE : finrank ℝ E = 3) {g : E →ᵃ[ℝ] E}
    (hg : 0 < LinearMap.det g.linear) {L L' : PolygonalLink ℝ E}
    (e : L'.dedges = Prod.map g g '' L.dedges) : DeltaEquiv L L' := by
  refine affine_induction (Q := fun g => ∀ L' : PolygonalLink ℝ E,
    L'.dedges = Prod.map g g '' L.dedges → DeltaEquiv L L') hE (fun L' e => ?_) ?_ hg L' e
  · refine deltaEquiv_of_dedges_eq ?_
    rw [e]; simp
  · intro h k H Hh L' e
    obtain ⟨L₁, e₁⟩ := L.exists_map H.left
    refine Relation.EqvGen.trans _ _ _ (Hh L₁ e₁) ?_
    haveI := L.dedges_finite.to_subtype
    have im : ∀ g : E →ᵃ[ℝ] E, Prod.map g g '' L.dedges =
        edgeSet (fun i : L.dedges => g i.1.1) (fun i : L.dedges => g i.1.2) := fun g => by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩; exact ⟨⟨y, hy⟩, rfl⟩
      · rintro ⟨i, rfl⟩; exact ⟨_, i.2, rfl⟩
    refine EdgeSystem.deltaEquiv_of_straight
      (fun θ (i : L.dedges) => ((1 - θ.1) • h + θ.1 • k : E →ᵃ[ℝ] E) i.1.1)
      (fun θ (i : L.dedges) => ((1 - θ.1) • h + θ.1 • k : E →ᵃ[ℝ] E) i.1.2)
      (fun i => ⟨h i.1.1, k i.1.1 - h i.1.1, fun θ => ?_⟩)
      (fun i => ⟨h i.1.2, k i.1.2 - h i.1.2, fun θ => ?_⟩)
      (fun θ => L.edgeSystem.map (H θ.1 θ.2)) ?_ ?_
    · show (1 - θ.1) • h i.1.1 + θ.1 • k i.1.1 = _; module
    · show (1 - θ.1) • h i.1.2 + θ.1 • k i.1.2 = _; module
    · rw [e₁, im]; simp
    · rw [e, im]; simp

/-- **Classes of arcs are closed under affine maps of positive determinant.** -/
theorem ArcClass.map_mem (hE : finrank ℝ E = 3) (P : ArcClass E) {n : ℕ} {s t : Fin n → E}
    {p q : E} (hT : IsTangle s t p q) (h : P.mem s t p q) {g : E →ᵃ[ℝ] E}
    (hg : 0 < LinearMap.det g.linear) :
    P.mem (fun i => g (s i)) (fun i => g (t i)) (g p) (g q) := by
  refine affine_induction (Q := fun g => P.mem (fun i => g (s i)) (fun i => g (t i)) (g p) (g q))
    hE h (fun h k H Hh => ?_) hg
  obtain ⟨g, g0, cg, hg, g1⟩ := H.path
  have := P.move g g0 cg hg (fun θ => (hT.map h H.left (plane_of_injective H.left)).map (g θ)
    (hg θ) (plane_of_injective (hg θ))) Hh
  simpa only [g1] using this

/-- **Two marked points of a plane go to two marked points of another plane**, side to side, under
an affine map of positive determinant. -/
theorem exists_affine_match (hE : finrank ℝ E = 3) {φ φ' : E →ₗ[ℝ] ℝ} {p q p' q' : E}
    (hφ : φ ≠ 0) (hφ' : φ' ≠ 0) (hpq : p ≠ q) (hpq' : p' ≠ q') (h : φ p = φ q)
    (h' : φ' p' = φ' q') :
    ∃ g : E →ᵃ[ℝ] E, 0 < LinearMap.det g.linear ∧ g p = p' ∧ g q = q' ∧
      ∀ x, φ' (g x) - φ' p' = φ x - φ p := by
  -- a basis with the last vector in the plane, the middle one too, and the first across it
  have frame : ∀ {φ : E →ₗ[ℝ] ℝ} {v : E}, φ ≠ 0 → v ≠ 0 → φ v = 0 →
      ∃ b : Basis (Fin 3) ℝ E, b 2 = v ∧ φ (b 1) = 0 ∧ φ (b 0) = 1 := by
    intro φ v hφ hv h
    obtain ⟨w, hw⟩ : ∃ w, φ w ≠ 0 := by
      by_contra H; push_neg at H; exact hφ (LinearMap.ext H)
    obtain ⟨u, hu⟩ := exists_not_mem_span_pair hE v w
    set w' := (φ w)⁻¹ • w with hw'
    set u' := u - φ u • w' with hu'
    have f1 : φ w' = 1 := by rw [hw', map_smul, smul_eq_mul, inv_mul_cancel₀ hw]
    have f2 : φ u' = 0 := by rw [hu', map_sub, map_smul, f1]; simp
    have li : LinearIndependent ℝ ![w', u', v] := by
      rw [Fintype.linearIndependent_iff]
      intro d hd
      rw [Fin.sum_univ_three] at hd
      change d 0 • w' + d 1 • u' + d 2 • v = 0 at hd
      have d0 : d 0 = 0 := by
        have := congrArg φ hd
        simpa [f1, f2, h] using this
      have d1 : d 1 = 0 := by
        by_contra hne
        refine hu ?_
        have e : u = (φ u * (φ w)⁻¹) • w + (-((d 1)⁻¹ * d 2)) • v := by
          have e1 : d 1 • u' = -(d 2 • v) := by
            rw [d0, zero_smul, zero_add] at hd; exact eq_neg_of_add_eq_zero_left hd
          have e2 : u' = -(((d 1)⁻¹ * d 2) • v) := by
            rw [mul_smul, ← smul_neg, ← e1, smul_smul, inv_mul_cancel₀ hne, one_smul]
          rw [neg_smul, ← e2, hu', hw', smul_smul]; abel
        rw [e]
        exact add_mem (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
          (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
      have d2 : d 2 = 0 := by
        rw [d0, d1, zero_smul, zero_smul, zero_add, zero_add] at hd
        exact (eq_zero_or_eq_zero_of_smul_eq_zero hd).resolve_right hv
      intro i; fin_cases i
      exacts [d0, d1, d2]
    let b := basisOfLinearIndependentOfCardEqFinrank li (by simp [hE])
    have hb : ∀ i, b i = ![w', u', v] i := fun i => by
      rw [coe_basisOfLinearIndependentOfCardEqFinrank]
    exact ⟨b, hb 2, by rw [hb 1]; exact f2, by rw [hb 0]; exact f1⟩
  obtain ⟨b, b2, b1, b0⟩ := frame hφ (sub_ne_zero.2 hpq.symm) (by rw [map_sub, h, sub_self])
  obtain ⟨b', b2', b1', b0'⟩ := frame hφ' (sub_ne_zero.2 hpq'.symm) (by rw [map_sub, h', sub_self])
  obtain ⟨G, dG, G2, hG⟩ : ∃ G : E →ₗ[ℝ] E, 0 < LinearMap.det G ∧ G (b 2) = b' 2 ∧
      φ' ∘ₗ G = φ := by
    let G₁ : E ≃ₗ[ℝ] E := b.equiv b' (Equiv.refl _)
    have hG₁ : ∀ i, G₁ (b i) = b' i := fun i => by simp [G₁]
    have hne : LinearMap.det (G₁ : E →ₗ[ℝ] E) ≠ 0 := (LinearEquiv.isUnit_det' G₁).ne_zero
    rcases hne.lt_or_gt with hlt | hgt
    · -- turn the middle vector around
      let d : Fin 3 → E := Function.update b' 1 (-b' 1)
      let G : E →ₗ[ℝ] E := b.constr ℝ d
      have hG : ∀ i, G (b i) = d i := fun i => b.constr_basis ℝ d i
      have e1 : LinearMap.det G = b.det d := by
        have := b.det_comp G b
        rw [b.det_self, mul_one] at this
        rw [← this]; congr 1; exact funext hG
      have e2 : LinearMap.det (G₁ : E →ₗ[ℝ] E) = b.det b' := by
        have := b.det_comp (G₁ : E →ₗ[ℝ] E) b
        rw [b.det_self, mul_one] at this
        rw [← this]; congr 1; exact funext fun i => hG₁ i
      refine ⟨G, ?_, by rw [hG]; simp [d], b.ext fun i => ?_⟩
      · rw [e1, AlternatingMap.map_update_neg, Function.update_eq_self, ← e2]; linarith
      · rw [LinearMap.comp_apply, hG]
        fin_cases i
        · simp [d, b0, b0']
        · simp [d, b1, b1']
        · simp [d, b2, b2', h, h']
    · refine ⟨G₁, hgt, hG₁ 2, b.ext fun i => ?_⟩
      rw [LinearMap.comp_apply, LinearEquiv.coe_coe, hG₁]
      fin_cases i
      · simp [b0, b0']
      · simp [b1, b1']
      · simp [b2, b2', h, h']
  let g : E →ᵃ[ℝ] E := G.toAffineMap + AffineMap.const ℝ E (p' - G p)
  have hg : ∀ x, g x = p' + G (x - p) := fun x => by
    show G x + (p' - G p) = _
    rw [map_sub]; abel
  have gl : g.linear = G := by simp [g]
  refine ⟨g, by rw [gl]; exact dG, by rw [hg]; simp, ?_, fun x => ?_⟩
  · rw [hg, ← b2, G2, b2']; abel
  · rw [hg, map_add, show φ' (G (x - p)) = φ (x - p) from LinearMap.congr_fun hG _, map_sub]; ring

end QOU.MathlibExt.PL
