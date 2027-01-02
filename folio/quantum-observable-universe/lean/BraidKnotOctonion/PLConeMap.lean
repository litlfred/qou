/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLCone
import Mathlib.LinearAlgebra.Dual.Lemmas

set_option autoImplicit false

/-!
# Coning a map over an ordered field (issue #8902, Moise build part A, `qou-dk7p`)

Given cone points `p` (for `S`) and `q` (for `S'`) that see their sets along rays over a strict
ordered field `[Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]`, a map `f : S → S'` extends
radially to the cones: `p + s • (y - p) ↦ q + s • (f y - q)`, and `p ↦ q`.

Using algebraic `AffineMap` (`E →ᵃ[𝕜] F`) rather than `ContinuousAffineMap`, both
`exists_affine_extend` and `isLinearOn_coneComplex` hold over any ordered field `𝕜` with zero
topological assumptions. Topological continuity on finite real complexes (`IsLinearOn.continuousOn`,
`continuousOn_coneFun`) lives in `QOU/Transcendental/BraidKnotOctonion/PLMapsTopology.lean`.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- `x = p + s • (y - p)` with `y ∈ S`, `0 < s ≤ 1`. -/
def ConeRep (p : E) (S : Set E) (x : E) (s : 𝕜) (y : E) : Prop :=
  y ∈ S ∧ s ∈ Ioc (0 : 𝕜) 1 ∧ x = p + s • (y - p)

/-- The cone on `S` with apex `p` over `𝕜`. -/
def pointCone (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] (p : E) (S : Set E) : Set E :=
  insert p {x | ∃ s : 𝕜, ∃ y, ConeRep p S x s y}

omit [IsStrictOrderedRing 𝕜] in
lemma ConeRep.pos {p : E} {S : Set E} {x : E} {s : 𝕜} {y : E}
    (h : ConeRep p S x s y) : 0 < s :=
  h.2.1.1

omit [IsStrictOrderedRing 𝕜] in
lemma ConeRep.le_one {p : E} {S : Set E} {x : E} {s : 𝕜} {y : E}
    (h : ConeRep p S x s y) : s ≤ 1 :=
  h.2.1.2

lemma ConeRep.ne_apex {p : E} {S : Set E} (hp : p ∉ S) {x : E} {s : 𝕜} {y : E}
    (h : ConeRep p S x s y) : x ≠ p := by
  have hspos : 0 < s := h.pos
  obtain ⟨hy, _, rfl⟩ := h
  intro he
  have h0 : s • (y - p) = 0 := by simpa using he
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h0 with h | h
  · exact hspos.ne' h
  · exact hp (sub_eq_zero.mp h ▸ hy)

/-- **The cone representation is unique.** -/
theorem ConeRep.unique {p : E} {S : Set E} (hray : RaysMeetOnce 𝕜 p S) (hp : p ∉ S) {x : E}
    {s s' : 𝕜} {y y' : E} (h : ConeRep p S x s y) (h' : ConeRep p S x s' y') :
    s = s' ∧ y = y' := by
  have hne := h.ne_apex hp
  obtain ⟨hy, hs, rfl⟩ := h
  obtain ⟨hy', hs', he⟩ := h'
  have hyy := eq_of_cone_coords hray hy hy' hs.1.le hs'.1.le he hne
  subst hyy
  refine ⟨?_, rfl⟩
  have h2 : (s - s') • (y - p) = 0 := by
    rw [sub_smul, sub_eq_zero]
    exact add_left_cancel he
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h2 with h3 | h3
  · exact sub_eq_zero.mp h3
  · exact absurd (sub_eq_zero.mp h3 ▸ hy) hp

open Classical in
/-- **The cone of a map** over `𝕜`: `p + s • (y - p) ↦ q + s • (f y - q)` and `p ↦ q`. -/
noncomputable def coneFun (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] (p q : E) (S : Set E) (f : E → E) (x : E) : E :=
  if h : ∃ sy : 𝕜 × E, ConeRep p S x sy.1 sy.2 then q + h.choose.1 • (f h.choose.2 - q) else q

lemma coneFun_eq {p q : E} {S : Set E} {f : E → E} (hray : RaysMeetOnce 𝕜 p S) (hp : p ∉ S)
    {x : E} {s : 𝕜} {y : E} (h : ConeRep p S x s y) :
    coneFun 𝕜 p q S f x = q + s • (f y - q) := by
  have hex : ∃ sy : 𝕜 × E, ConeRep p S x sy.1 sy.2 := ⟨(s, y), h⟩
  rw [coneFun, dif_pos hex]
  obtain ⟨h1, h2⟩ := ConeRep.unique hray hp hex.choose_spec h
  rw [h1, h2]

lemma coneFun_apex {p q : E} {S : Set E} {f : E → E} (hp : p ∉ S) :
    coneFun 𝕜 p q S f p = q := by
  rw [coneFun, dif_neg]
  rintro ⟨sy, h⟩
  exact h.ne_apex hp rfl

omit [IsStrictOrderedRing 𝕜] in
/-- The image of a cone representation. -/
lemma ConeRep.map {p q : E} {S S' : Set E} {f : E → E} (hf : MapsTo f S S') {x : E} {s : 𝕜}
    {y : E} (h : ConeRep p S x s y) : ConeRep q S' (q + s • (f y - q)) s (f y) :=
  ⟨hf h.1, h.2.1, rfl⟩

theorem coneFun_mapsTo {p q : E} {S S' : Set E} {f : E → E} (hray : RaysMeetOnce 𝕜 p S)
    (hp : p ∉ S) (hf : MapsTo f S S') :
    MapsTo (coneFun 𝕜 p q S f) (pointCone 𝕜 p S) (pointCone 𝕜 q S') := by
  rintro x (rfl | ⟨s, y, h⟩)
  · rw [coneFun_apex hp]
    exact mem_insert _ _
  · rw [coneFun_eq hray hp h]
    exact Or.inr ⟨s, f y, h.map hf⟩

theorem coneFun_leftInvOn {p q : E} {S S' : Set E} {f g : E → E} (hray : RaysMeetOnce 𝕜 p S)
    (hp : p ∉ S) (hray' : RaysMeetOnce 𝕜 q S') (hq : q ∉ S') (hf : MapsTo f S S')
    (hgf : LeftInvOn g f S) :
    LeftInvOn (coneFun 𝕜 q p S' g) (coneFun 𝕜 p q S f) (pointCone 𝕜 p S) := by
  rintro x (rfl | ⟨s, y, h⟩)
  · rw [coneFun_apex hp, coneFun_apex hq]
  · rw [coneFun_eq hray hp h, coneFun_eq hray' hq (h.map hf), hgf h.1, h.2.2]

/-- **Mutually inverse maps cone to mutually inverse maps.** -/
theorem coneFun_invOn {p q : E} {S S' : Set E} {f g : E → E} (hray : RaysMeetOnce 𝕜 p S)
    (hp : p ∉ S) (hray' : RaysMeetOnce 𝕜 q S') (hq : q ∉ S') (hf : MapsTo f S S')
    (hg : MapsTo g S' S) (hinv : InvOn g f S S') :
    InvOn (coneFun 𝕜 q p S' g) (coneFun 𝕜 p q S f) (pointCone 𝕜 p S) (pointCone 𝕜 q S') :=
  ⟨coneFun_leftInvOn hray hp hray' hq hf hinv.1,
    coneFun_leftInvOn hray' hq hray hp hg hinv.2⟩

/-- **The cone of a bijection is a bijection of the cones.** -/
theorem coneFun_bijOn {p q : E} {S S' : Set E} {f g : E → E} (hray : RaysMeetOnce 𝕜 p S)
    (hp : p ∉ S) (hray' : RaysMeetOnce 𝕜 q S') (hq : q ∉ S') (hf : MapsTo f S S')
    (hg : MapsTo g S' S) (hinv : InvOn g f S S') :
    BijOn (coneFun 𝕜 p q S f) (pointCone 𝕜 p S) (pointCone 𝕜 q S') :=
  (coneFun_invOn hray hp hray' hq hf hg hinv).bijOn (coneFun_mapsTo hray hp hf)
    (coneFun_mapsTo hray' hq hg)

/-- The cone set is the cone space `insert p (convexJoin 𝕜 {p} S)` of `coneComplex_space`. -/
theorem pointCone_eq (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] (p : E) (S : Set E) :
    pointCone 𝕜 p S = insert p (convexJoin 𝕜 {p} S) := by
  ext x
  rw [pointCone, mem_insert_iff, mem_insert_iff, mem_convexJoin]
  constructor
  · rintro (rfl | ⟨s, y, hy, hs, rfl⟩)
    · exact Or.inl rfl
    · refine Or.inr ⟨p, rfl, y, hy, ?_⟩
      rw [segment_eq_image']
      exact ⟨s, Ioc_subset_Icc_self hs, rfl⟩
  · rintro (rfl | ⟨a, ha, y, hy, hx⟩)
    · exact Or.inl rfl
    rw [mem_singleton_iff] at ha
    subst ha
    rw [segment_eq_image'] at hx
    obtain ⟨b, hb, rfl⟩ := hx
    rcases hb.1.lt_or_eq with hb0 | rfl
    · exact Or.inr ⟨b, y, hy, ⟨hb0, hb.2⟩, rfl⟩
    · exact Or.inl (by simp)

/-- **The cone of a map is linear on cone faces**: if `f` agrees with an affine `A` on the hull of
`σ ⊆ S`, then on the hull of `insert p σ` the cone map is `p + s • (y - p) ↦ q + s • (A y - q)`. -/
theorem coneFun_eq_of_eqOn {p q : E} {S : Set E} {f : E → E} (hray : RaysMeetOnce 𝕜 p S)
    (hp : p ∉ S) {σ : Set E} (hσ : convexHull 𝕜 σ ⊆ S) {A : E →ᵃ[𝕜] E}
    (hA : EqOn f A (convexHull 𝕜 σ)) {y : E} (hy : y ∈ convexHull 𝕜 σ) {s : 𝕜}
    (hs : s ∈ Icc (0 : 𝕜) 1) : coneFun 𝕜 p q S f (p + s • (y - p)) = q + s • (A y - q) := by
  rcases hs.1.lt_or_eq with hs0 | rfl
  · rw [coneFun_eq hray hp ⟨hσ hy, ⟨hs0, hs.2⟩, rfl⟩, hA hy]
  · simp [coneFun_apex hp]

/-- The same statement in `lineMap` form. -/
theorem coneFun_lineMap_of_eqOn {p q : E} {S : Set E} {f : E → E} (hray : RaysMeetOnce 𝕜 p S)
    (hp : p ∉ S) {σ : Set E} (hσ : convexHull 𝕜 σ ⊆ S) {A : E →ᵃ[𝕜] E}
    (hA : EqOn f A (convexHull 𝕜 σ)) {y : E} (hy : y ∈ convexHull 𝕜 σ) {s : 𝕜}
    (hs : s ∈ Icc (0 : 𝕜) 1) :
    coneFun 𝕜 p q S f (AffineMap.lineMap p y s) = AffineMap.lineMap q (A y) s := by
  rw [AffineMap.lineMap_apply_module', AffineMap.lineMap_apply_module', add_comm,
    coneFun_eq_of_eqOn hray hp hσ hA hy hs, add_comm]

section Extend

variable {F : Type*} [AddCommGroup F] [Module 𝕜 F]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- **Affine extension off an affine span**: over any field `𝕜`, an affine map `A` extends from
`affineSpan 𝕜 σ` to an affine map taking any prescribed value `q` at a point `p ∉ affineSpan 𝕜 σ`. -/
theorem exists_affine_extend {σ : Set E} {p : E}
    (hp : p ∉ affineSpan 𝕜 σ) (A : E →ᵃ[𝕜] F) (q : F) :
    ∃ B : E →ᵃ[𝕜] F, B p = q ∧ EqOn B A (affineSpan 𝕜 σ) := by
  rcases σ.eq_empty_or_nonempty with rfl | ⟨y0, hy0⟩
  · refine ⟨AffineMap.const 𝕜 E q, rfl, fun x hx => ?_⟩
    simp only [AffineSubspace.span_empty, SetLike.mem_coe] at hx
    exact absurd hx (AffineSubspace.notMem_bot 𝕜 E x)
  have hy0' : y0 ∈ affineSpan 𝕜 σ := mem_affineSpan 𝕜 hy0
  have hv : p - y0 ∉ (affineSpan 𝕜 σ).direction := fun h =>
    hp ((AffineSubspace.vsub_right_mem_direction_iff_mem hy0' p).mp h)
  obtain ⟨φ, hφv, hφW⟩ :=
    (affineSpan 𝕜 σ).direction.exists_dual_map_eq_bot_of_notMem hv inferInstance
  set L : E →ₗ[𝕜] F := (((φ (p - y0))⁻¹ • φ : Module.Dual 𝕜 E)).smulRight (q - A p) with hLdef
  have hLp : L (p - y0) = q - A p := by
    rw [hLdef, LinearMap.smulRight_apply, LinearMap.smul_apply, smul_eq_mul,
      inv_mul_cancel₀ hφv, one_smul]
  have hL0 : ∀ x ∈ affineSpan 𝕜 σ, L (x - y0) = 0 := by
    intro x hx
    have hw : x - y0 ∈ (affineSpan 𝕜 σ).direction := AffineSubspace.vsub_mem_direction hx hy0'
    have h0 : φ (x - y0) = 0 := by
      have := Submodule.mem_map_of_mem (f := φ) hw
      rw [hφW] at this
      simpa using this
    simp [hLdef, h0]
  refine ⟨A + (L.toAffineMap - AffineMap.const 𝕜 E (L y0)), ?_, ?_⟩
  · change A p + (L p - L y0) = q
    rw [← map_sub, hLp]
    abel
  · intro x hx
    change A x + (L x - L y0) = A x
    rw [← map_sub, hL0 x hx, add_zero]

end Extend

/-- **The cone of a PL map is PL**: if `f` is linear on every face of `K`, the cone map is linear
on every face of the cone complex. -/
theorem isLinearOn_coneComplex [DecidableEq E]
    {K : Geometry.SimplicialComplex 𝕜 E} {p q : E} (hp : p ∉ K.space)
    (hray : RaysMeetOnce 𝕜 p K.space) {f : E → E} (hf : IsLinearOn K f) :
    IsLinearOn (coneComplex K p hp hray) (coneFun 𝕜 p q K.space f) := by
  intro s hs
  rcases mem_coneComplex_faces.mp hs with hs | ⟨σ, hσ | rfl, rfl⟩
  · obtain ⟨A, hA⟩ := hf s hs
    refine ⟨A, fun x hx => ?_⟩
    have hxK := K.convexHull_subset_space hs hx
    rw [coneFun_eq hray hp (s := (1 : 𝕜)) (y := x) ⟨hxK, ⟨zero_lt_one, le_rfl⟩, by simp⟩]
    simp [hA hx]
  · obtain ⟨A, hA⟩ := hf σ hσ
    have hσK := K.convexHull_subset_space hσ
    obtain ⟨B, hBp, hBA⟩ := exists_affine_extend (notMem_affineSpan_of_rays hray hp hσK) A q
    refine ⟨B, fun x hx => ?_⟩
    rw [Finset.coe_insert, mem_convexHull_insert_iff 𝕜] at hx
    rcases hx with rfl | ⟨y, hy, b, hb, rfl⟩
    · rw [coneFun_apex hp, hBp]
    rw [coneFun_eq_of_eqOn (A := A) hray hp hσK (fun z hz => hA hz) hy hb]
    have e1 : B y = A y := hBA (convexHull_subset_affineSpan _ hy)
    have h1 : B (p + b • (y - p)) = B (AffineMap.lineMap p y b) := by
      rw [AffineMap.lineMap_apply_module', add_comm]
    rw [h1, AffineMap.apply_lineMap, AffineMap.lineMap_apply_module', e1, hBp]
    abel
  · refine ⟨AffineMap.const 𝕜 E q, fun x hx => ?_⟩
    simp only [insert_empty_eq, Finset.coe_singleton, convexHull_singleton,
      mem_singleton_iff] at hx
    subst hx
    rw [coneFun_apex hp]
    rfl

end QOU.MathlibExt.PL
