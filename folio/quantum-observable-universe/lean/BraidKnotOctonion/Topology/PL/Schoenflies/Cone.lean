/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Cylinder

set_option autoImplicit false

/-!
# Cones over a curve in the boundary of a convex body

Let the boundary of a bounded polyhedral body around `c` be the union of two discs `D` and `D'` with the common
boundary `J`, and let `coneOver c J` be the union of the segments from `c` to the points of `J`.

* `isBallPair_cone` : the cone is a disc with boundary `J`.
* `isStandard_cone` : the cone and `D` form a standard sphere.

**Why.** A homeomorphism of the boundary onto the boundary of a simplex that carries `D` to a facet extends along the
rays from `c`. It carries the cone over `J` to the cone over the boundary of the facet, and this cone and the facet
form the boundary of a smaller simplex.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- The union of the segments from `c` to the points of `J`. -/
def coneOver (c : E) (J : Set E) : Set E := {x | ∃ y ∈ J, ∃ s : ℝ, 0 ≤ s ∧ s ≤ 1 ∧ lineMap c y s = x}

lemma image_coneSet (T : E →ᵃ[ℝ] F) (c : E) (J : Set E) : T '' coneOver c J = coneOver (T c) (T '' J) := by
  ext x
  constructor
  · rintro ⟨_, ⟨y, hy, s, h0, h1, rfl⟩, rfl⟩
    exact ⟨T y, ⟨y, hy, rfl⟩, s, h0, h1, (T.apply_lineMap c y s).symm⟩
  · rintro ⟨_, ⟨y, hy, rfl⟩, s, h0, h1, rfl⟩
    exact ⟨_, ⟨y, hy, s, h0, h1, rfl⟩, T.apply_lineMap c y s⟩

/-- The part of a polyhedral set that a piecewise-linear map carries to another polyhedral set. -/
lemma IsPLOn.inter_preimage {f : E → F} {P : Set E} {Q : Set F} (hf : IsPLOn ℝ f P) (hQ : IsPLOn ℝ (id : F → F) Q) :
    IsPLOn ℝ (id : E → E) (P ∩ f ⁻¹' Q) := by
  obtain ⟨ι, _, K, A, hK, rfl, hA⟩ := hf
  obtain ⟨κ, _, L, B, hL, rfl, hB⟩ := hQ
  refine ⟨ι × κ, inferInstance, fun p => K p.1 ∩ A p.1 ⁻¹' L p.2, fun _ => AffineMap.id ℝ E,
    fun p => (hK p.1).inter ((hL p.2).preimage _), ?_, fun p x _ => rfl⟩
  ext x
  simp only [mem_iUnion, mem_inter_iff, mem_preimage, Prod.exists]
  constructor
  · rintro ⟨i, j, h1, h2⟩
    exact ⟨⟨i, h1⟩, j, by rw [hA i h1]; exact h2⟩
  · rintro ⟨⟨i, h1⟩, j, h2⟩
    exact ⟨i, j, h1, by rw [← hA i h1]; exact h2⟩

section Extension

variable {ι κ : Type} [Fintype ι] [Fintype κ] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ} {ψ : κ → F →ₗ[ℝ] ℝ} {s : κ → ℝ}

/-- **The cone extension is linear along the rays.** -/
theorem exists_radial (hr : ∀ i, 0 < r i) (hs : ∀ i, 0 < s i) (hφ : BoundedBody φ) (hψ : BoundedBody ψ) {f : E → F}
    {g : F → E} (h : PLHomeoOn ℝ f g (gaugeSphere φ r) (gaugeSphere ψ s)) :
    ∃ H : E ≃ F, IsPLHomeo ℝ H ∧ ∀ y ∈ gaugeSphere φ r, ∀ t : ℝ, 0 ≤ t → H (t • y) = t • f y := by
  refine ⟨⟨coneExt φ r f, coneExt ψ s g, coneExt_leftInverse hr hφ h.mapsTo h.invOn.1,
    coneExt_leftInverse hs hψ h.mapsTo_inv h.invOn.2⟩, ⟨isPL_coneExt hr hφ h.isPL, isPL_coneExt hs hψ h.isPL_inv⟩, ?_⟩
  intro y hy t ht
  have e : polyGauge φ r (t • y) = t := by
    rw [polyGauge_smul ht, show polyGauge φ r y = 1 from hy, mul_one]
  change coneExt φ r f (t • y) = _
  rw [coneExt, e]
  rcases ht.eq_or_lt with rfl | h0
  · rw [zero_smul, zero_smul]
  · rw [smul_smul, inv_mul_cancel₀ h0.ne', one_smul]

end Extension

section Simplex

variable {n : ℕ} (b : AffineBasis (Option (Option (Fin (n + 1)))) ℝ E)

/-- The facets that contain a vertex form the cone over the boundary of the opposite facet. -/
lemma restBd_eq_cone : restBd b = coneOver (b none) (facetBd b) := by
  have c0 : ∀ y s i, b.coord i (lineMap (b none) y s) = (1 - s) * b.coord i (b none) + s * b.coord i y := fun y s i => by
    rw [AffineMap.apply_lineMap, AffineMap.lineMap_apply_module]; simp only [smul_eq_mul]
  have cn : ∀ y s, b.coord none (lineMap (b none) y s) = (1 - s) + s * b.coord none y := fun y s => by
    rw [c0, b.coord_apply_eq, mul_one]
  have cs : ∀ y s j, b.coord (some j) (lineMap (b none) y s) = s * b.coord (some j) y := fun y s j => by
    rw [c0, b.coord_apply_ne (by simp), mul_zero, zero_add]
  ext x
  simp only [restBd, facetBd, mem_iUnion, coneOver, mem_setOf_eq, mem_inter_iff, mem_facet_iff]
  constructor
  · rintro ⟨j, hj, hx⟩
    have hsum := b.sum_coord_apply_eq_one x
    rw [Fintype.sum_option] at hsum
    have hle : b.coord none x ≤ 1 := by
      have : 0 ≤ ∑ i, b.coord (some i) x := Finset.sum_nonneg fun i _ => hx _
      linarith
    rcases hle.eq_or_lt with h1 | h1
    · -- the vertex
      have hz : ∀ i, b.coord (some i) x = 0 := fun i => by
        have h2 : ∑ i, b.coord (some i) x = 0 := by linarith
        exact (Finset.sum_eq_zero_iff_of_nonneg fun i _ => hx _).1 h2 i (Finset.mem_univ i)
      obtain ⟨k, hk⟩ : ∃ k : Option (Fin (n + 1)), k ≠ j := exists_ne j
      refine ⟨b (some k), ⟨j, ⟨b.coord_apply_ne (by simp), fun i => ?_⟩, b.coord_apply_ne (by simpa using hk.symm),
        fun i => ?_⟩, 0, le_rfl, zero_le_one, ?_⟩
      · rw [b.coord_apply]; split_ifs <;> norm_num
      · rw [b.coord_apply]; split_ifs <;> norm_num
      · refine b.ext_elem fun i => ?_
        rcases i with _ | i
        · rw [cn, h1]; ring
        · rw [cs, hz]; ring
    · have h2 : 0 < 1 - b.coord none x := by linarith
      set s := 1 - b.coord none x with hs
      have n0 : b.coord none (lineMap (b none) x s⁻¹) = 0 := by
        rw [cn, show b.coord none x = 1 - s by rw [hs]; ring]; linear_combination -(inv_mul_cancel₀ h2.ne')
      have nn : ∀ i, 0 ≤ b.coord i (lineMap (b none) x s⁻¹) := fun i => by
        rcases i with _ | i
        · rw [n0]
        · rw [cs]; exact mul_nonneg (inv_nonneg.2 h2.le) (hx _)
      refine ⟨lineMap (b none) x s⁻¹, ⟨j, ⟨n0, nn⟩, by rw [cs, hj, mul_zero], nn⟩, s, h2.le, by linarith [hx none], ?_⟩
      refine b.ext_elem fun i => ?_
      rcases i with _ | i
      · rw [cn, n0, hs]; ring
      · rw [cs, cs, ← mul_assoc, mul_inv_cancel₀ h2.ne', one_mul]
  · rintro ⟨y, ⟨j, ⟨h1, h2⟩, h3, -⟩, s, h0, h1', rfl⟩
    refine ⟨j, by rw [cs, h3, mul_zero], fun i => ?_⟩
    rcases i with _ | i
    · rw [cn, h1]; linarith
    · rw [cs]; exact mul_nonneg h0 (h2 _)

/-- **The simplex with one vertex moved to a point inside.** -/
lemma exists_smaller_simplex [FiniteDimensional ℝ E] {c : E} (hc : b.coord none c ≠ 0) :
    ∃ T : E ≃ E, IsPLHomeo ℝ T ∧ T '' restBd b = coneOver c (facetBd b) ∧ T '' facet b none = facet b none ∧
      T '' facetBd b = facetBd b := by
  let A : E →ᵃ[ℝ] E := AffineMap.id ℝ E + (LinearMap.toSpanSingleton ℝ E (c - b none)).toAffineMap.comp (b.coord none)
  have hA : ∀ x, A x = x + b.coord none x • (c - b none) := fun x => rfl
  have h0 : ∀ x, b.coord none x = 0 → A x = x := fun x h => by rw [hA, h, zero_smul, add_zero]
  have h1 : A (b none) = c := by rw [hA, b.coord_apply_eq, one_smul]; abel
  have hinj : Function.Injective A := by
    rw [← A.linear_injective_iff, injective_iff_map_eq_zero]
    intro v hv
    have e1 : A.linear v = v + (b.coord none).linear v • (c - b none) := rfl
    have e2 : (b.coord none).linear (c - b none) = b.coord none c - 1 := by
      have := (b.coord none).linearMap_vsub c (b none)
      rw [b.coord_apply_eq] at this; exact this
    have e3 : (b.coord none).linear v * b.coord none c = 0 := by
      have := congrArg (b.coord none).linear hv
      rw [e1, map_add, map_smul, e2, map_zero, smul_eq_mul] at this
      linear_combination this
    have e4 := (mul_eq_zero.1 e3).resolve_right hc
    rw [e1, e4, zero_smul, add_zero] at hv
    exact hv
  have hbij : Function.Bijective A := by
    refine ⟨hinj, A.linear_surjective_iff.1 (LinearMap.injective_iff_surjective.1 (A.linear_injective_iff.2 hinj))⟩
  let T := AffineEquiv.ofBijective hbij
  have hT : ∀ x, T x = A x := fun x => rfl
  have fix : ∀ B : Set E, (∀ x ∈ B, b.coord none x = 0) → T '' B = B := fun B hB => by
    ext x
    exact ⟨by rintro ⟨y, hy, rfl⟩; rw [hT, h0 y (hB y hy)]; exact hy, fun hx => ⟨x, hx, h0 x (hB x hx)⟩⟩
  have hbd : ∀ x ∈ facetBd b, b.coord none x = 0 := fun x hx => by
    obtain ⟨j, hx, -⟩ := mem_iUnion.1 hx
    exact ((mem_facet_iff b none x).1 hx).1
  refine ⟨T.toEquiv, ⟨IsPL.affine ℝ T.toAffineMap, IsPL.affine ℝ T.symm.toAffineMap⟩, ?_, ?_, fix _ hbd⟩
  · have := image_coneSet A (b none) (facetBd b)
    rw [restBd_eq_cone]
    refine this.trans ?_
    rw [h1]
    exact congrArg _ (fix _ hbd)
  · exact fix _ fun x hx => ((mem_facet_iff b none x).1 hx).1

end Simplex

/-- A set that a homeomorphism of space carries to a ball is a ball. -/
lemma IsBallPair.of_image {n : ℕ} {H : E ≃ F} (hH : IsPLHomeo ℝ H) {X C : Set E} {X' C' : Set F}
    (h : IsBallPair ℝ n X' C') (h1 : H '' X = X') (h2 : H '' C = C') : IsBallPair ℝ n X C := by
  obtain ⟨f, g, k1, k2⟩ := id h
  have inv : ∀ {A : Set E} {B : Set F}, H '' A = B → H.symm '' B = A := fun {A B} e => by
    rw [← e, ← image_comp]; simp
  have pre : ∀ {A : Set E} {B : Set F}, H '' A = B → IsPLOn ℝ (id : F → F) B → IsPLOn ℝ (id : E → E) A := fun {A B} e hB => by
    have hH' : IsPLOn ℝ H.symm univ := hH.isPL_symm
    have h3 : IsPLOn ℝ H univ := hH.isPL
    have h4 := h3.inter_preimage hB
    rwa [show univ ∩ H ⁻¹' B = A by rw [← e, univ_inter, preimage_image_eq _ H.injective]] at h4
  exact h.map (hH.symm.plHomeoOn (inv h1) k1.isPL_inv.id_of (pre h1 k1.isPL_inv.id_of))
    (hH.symm.plHomeoOn (inv h2) k2.isPL_inv.id_of (pre h2 k2.isPL_inv.id_of))

section Cone

variable {E : Type} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E] [DecidableEq E] {n : ℕ}
  {b : AffineBasis (Option (Option (Fin (n + 1)))) ℝ E} {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ} {c : E}
  {D D' J : Set E}

/-- **A homeomorphism of space that carries the cone and a disc to a simplex.** -/
theorem exists_cone_homeo (b : AffineBasis (Option (Option (Fin (n + 1)))) ℝ E) (hr : ∀ i, 0 < r i)
    (hφ : BoundedBody φ) (hD : IsBallPair ℝ (n + 1) D J) (hD' : IsBallPair ℝ (n + 1) D' J) (hDD : D ∩ D' ⊆ J)
    (hS : ∀ x, x ∈ D ∪ D' ↔ x - c ∈ gaugeSphere φ r) :
    ∃ H : E ≃ E, IsPLHomeo ℝ H ∧ H '' coneOver c J = restBd b ∧ H '' D = facet b none ∧ H '' J = facetBd b := by
  obtain ⟨U, V, hU, hUD, -, hUJ⟩ := exists_homeo_of_two_balls hD hD' hDD (isBallPair_facet b) (isBallPair_rest b)
    (by rw [inter_comm]; exact (restBd_inter_facet b).subset)
  rw [union_comm (facet b none), ← simplexBd_eq] at hU
  obtain ⟨c', ψ, s, hs, hψ, hc', hc''⟩ := exists_body b
  have hcoord : b.coord none c' ≠ 0 := fun h => by
    have h1 : c' ∈ convexHull ℝ (range b) := (hc'' c').2 (by
      rw [sub_self]; intro i; rw [map_zero]; exact (hs i).le)
    have h2 : c' ∈ simplexBd b := mem_iUnion.2 ⟨none, (mem_facet_iff b none c').2
      ⟨h, by rw [b.convexHull_eq_nonneg_coord] at h1; exact h1⟩⟩
    have h3 : polyGauge ψ s (c' - c') = 1 := (hc' c').1 h2
    rw [sub_self, polyGauge_zero] at h3
    exact zero_ne_one h3
  obtain ⟨T, hT, hT1, hT2, hT3⟩ := exists_smaller_simplex b hcoord
  have t := isPLHomeo_addRight (𝕜 := ℝ) c
  have t' := isPLHomeo_addRight (𝕜 := ℝ) c'
  have e : Equiv.addRight c '' gaugeSphere φ r = D ∪ D' := by
    ext x
    rw [hS]
    exact ⟨by rintro ⟨y, hy, rfl⟩; simpa using hy, fun hx => ⟨_, hx, by simp⟩⟩
  have e' : Equiv.addRight c' '' gaugeSphere ψ s = simplexBd b := by
    ext x
    rw [hc']
    exact ⟨by rintro ⟨y, hy, rfl⟩; simpa using hy, fun hx => ⟨_, hx, by simp⟩⟩
  have h1 := t.plHomeoOn e (isPLOn_id_gaugeSphere ℝ hr) hU.isPL.id_of
  have h2 := t'.plHomeoOn e' (isPLOn_id_gaugeSphere ℝ hs) (isPLOn_id_simplexBd b)
  obtain ⟨H, hH, hrad⟩ := exists_radial hr hs hφ hψ ((h1.trans hU).trans h2.symm)
  let K := ((Equiv.addRight c).symm.trans H).trans (Equiv.addRight c')
  have hK : IsPLHomeo ℝ K := (t.symm.trans hH).trans t'
  have hray : ∀ y ∈ D ∪ D', ∀ s : ℝ, 0 ≤ s → K (lineMap c y s) = lineMap c' (U y) s := fun y hy s h0 => by
    have hy' : y - c ∈ gaugeSphere φ r := (hS y).1 hy
    have e1 : (Equiv.addRight c).symm (lineMap c y s) = s • (y - c) := by
      simp [AffineMap.lineMap_apply]
    change H ((Equiv.addRight c).symm (lineMap c y s)) + c' = _
    rw [e1, hrad _ hy' s h0]
    simp [AffineMap.lineMap_apply, sub_eq_add_neg]
  have hpt : ∀ y ∈ D ∪ D', K y = U y := fun y hy => by simpa using hray y hy 1 zero_le_one
  have im : ∀ {A : Set E}, A ⊆ D ∪ D' → K '' A = U '' A := fun {A} hA => image_congr fun y hy => hpt y (hA hy)
  have JD : J ⊆ D ∪ D' := hD.subset.trans subset_union_left
  have hcone : K '' coneOver c J = coneOver c' (facetBd b) := by
    rw [← hUJ.image_eq]
    ext x
    constructor
    · rintro ⟨_, ⟨y, hy, s, h0, h1, rfl⟩, rfl⟩
      exact ⟨U y, ⟨y, hy, rfl⟩, s, h0, h1, (hray y (JD hy) s h0).symm⟩
    · rintro ⟨_, ⟨y, hy, rfl⟩, s, h0, h1, rfl⟩
      exact ⟨_, ⟨y, hy, s, h0, h1, rfl⟩, hray y (JD hy) s h0⟩
  have back : ∀ {A B : Set E}, T '' A = B → T.symm '' B = A := fun {A B} h => by
    rw [← h, ← image_comp]; simp
  refine ⟨K.trans T.symm, hK.trans hT.symm, ?_, ?_, ?_⟩
  · rw [Equiv.coe_trans, image_comp, hcone]; exact back hT1
  · rw [Equiv.coe_trans, image_comp, im subset_union_left, hUD.image_eq]; exact back hT2
  · rw [Equiv.coe_trans, image_comp, im JD, hUJ.image_eq]; exact back hT3

/-- **The cone is a ball with boundary `J`.** -/
theorem isBallPair_cone (b : AffineBasis (Option (Option (Fin (n + 1)))) ℝ E) (hr : ∀ i, 0 < r i)
    (hφ : BoundedBody φ) (hD : IsBallPair ℝ (n + 1) D J) (hD' : IsBallPair ℝ (n + 1) D' J) (hDD : D ∩ D' ⊆ J)
    (hS : ∀ x, x ∈ D ∪ D' ↔ x - c ∈ gaugeSphere φ r) : IsBallPair ℝ (n + 1) (coneOver c J) J := by
  obtain ⟨H, hH, h1, -, h3⟩ := exists_cone_homeo b hr hφ hD hD' hDD hS
  exact (isBallPair_rest b).of_image hH h1 h3

/-- **The cone and the disc form a standard sphere.** -/
theorem isStandard_cone (hr : ∀ i, 0 < r i) (hφ : BoundedBody φ) (hD : IsBallPair ℝ (n + 1) D J)
    (hD' : IsBallPair ℝ (n + 1) D' J) (hDD : D ∩ D' ⊆ J) (hS : ∀ x, x ∈ D ∪ D' ↔ x - c ∈ gaugeSphere φ r) :
    IsStandard b (coneOver c J ∪ D) := by
  obtain ⟨H, hH, h1, h2, -⟩ := exists_cone_homeo b hr hφ hD hD' hDD hS
  exact ⟨H, hH, by rw [image_union, h1, h2, simplexBd_eq]⟩

end Cone

end QOU.MathlibExt.PL
