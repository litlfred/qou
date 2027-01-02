import MathlibExt.ThreeSymmetricSu2

/-!
# Homogeneous nearly Kähler spaces with isotropy `𝔰𝔬(3)`

Let `𝔤 = 𝔥 ⊕ 𝔪` be a reductive pair with an invariant nearly Kähler structure of dimension 6, and
let `𝔥` act on `𝔪 = ℂ³` as the real rotations `𝔰𝔬(3) ⊂ 𝔰𝔲(3)`. This is the isotropy algebra of
`S³ × S³ = SU(2)³/SU(2)`. This file proves that `𝔤` is determined.

* The complement `𝔪` is not unique here, because `𝔪` contains two copies of `𝔥 = ℝ³`. An
  equivariant map `κ : 𝔪 → 𝔥` gives the new complement `ι - κ`
  (`IsHermitianPair.change_complement`).
* The difference `S` between the Levi-Civita connection and the 3-symmetric connection is given by
  invariant trilinear forms on `ℝ³`. Such a form is a multiple of the determinant
  (`IsRotation.trilinear`). So `S` has values in `𝔥`, and a change of the complement removes it
  (`IsHermitianPair.exists_complement_of_so3`).
* The curvature has values in the real maps. For the difference of two such curvatures, the real and
  the imaginary part of the Bianchi identity hold separately, and they give zero
  (`eq_zero_of_real`).
* So two pairs with isotropy `𝔰𝔬(3)` are isomorphic (`IsHermitianPair.map_lie_of_so3`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The sign of a permutation of three indices, and zero if two indices agree. -/
def eps (R : Type*) [CommRing R] : Fin 3 → Fin 3 → Fin 3 → R :=
  ![![![0, 0, 0], ![0, 0, 1], ![0, -1, 0]], ![![0, 0, -1], ![0, 0, 0], ![1, 0, 0]],
    ![![0, 1, 0], ![-1, 0, 0], ![0, 0, 0]]]

/-- The maps `X i` act on `e 0, e 1, e 2` by the cross product. -/
structure IsRotation (e : Fin 3 → M) (X : Fin 3 → Module.End R M) : Prop where
  self : ∀ i, X i (e i) = 0
  x01 : X 0 (e 1) = e 2
  x12 : X 1 (e 2) = e 0
  x20 : X 2 (e 0) = e 1
  x10 : X 1 (e 0) = -e 2
  x21 : X 2 (e 1) = -e 0
  x02 : X 0 (e 2) = -e 1

set_option linter.unusedSimpArgs false in
/-- **An invariant trilinear form on `ℝ³` is a multiple of the determinant.** -/
theorem IsRotation.trilinear {e : Fin 3 → M} {X : Fin 3 → Module.End R M} (hX : IsRotation e X)
    (T : M →ₗ[R] M →ₗ[R] M →ₗ[R] R)
    (hT : ∀ i x y z, T (X i x) y z + T x (X i y) z + T x y (X i z) = 0) (i j k : Fin 3) :
    T (e i) (e j) (e k) = eps R i j k * T (e 0) (e 1) (e 2) := by
  have s0 := hX.self 0
  have s1 := hX.self 1
  have s2 := hX.self 2
  have q := fun i x y z => hT i (e x) (e y) (e z)
  have v002 : T (e 0) (e 0) (e 2) = 0 := by
    have h := q 0 0 0 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v001 : T (e 0) (e 0) (e 1) = 0 := by
    have h := q 0 0 0 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v020 : T (e 0) (e 2) (e 0) = 0 := by
    have h := q 0 0 1 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v010 : T (e 0) (e 1) (e 0) = 0 := by
    have h := q 0 0 2 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v200 : T (e 2) (e 0) (e 0) = 0 := by
    have h := q 0 1 0 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v100 : T (e 1) (e 0) (e 0) = 0 := by
    have h := q 0 2 0 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v112 : T (e 1) (e 1) (e 2) = 0 := by
    have h := q 1 1 1 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v110 : T (e 1) (e 1) (e 0) = 0 := by
    have h := q 1 1 1 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v121 : T (e 1) (e 2) (e 1) = 0 := by
    have h := q 1 1 0 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v101 : T (e 1) (e 0) (e 1) = 0 := by
    have h := q 1 1 2 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v211 : T (e 2) (e 1) (e 1) = 0 := by
    have h := q 1 0 1 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v011 : T (e 0) (e 1) (e 1) = 0 := by
    have h := q 1 2 1 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v221 : T (e 2) (e 2) (e 1) = 0 := by
    have h := q 2 2 2 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v220 : T (e 2) (e 2) (e 0) = 0 := by
    have h := q 2 2 2 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v212 : T (e 2) (e 1) (e 2) = 0 := by
    have h := q 2 2 0 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v202 : T (e 2) (e 0) (e 2) = 0 := by
    have h := q 2 2 1 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v122 : T (e 1) (e 2) (e 2) = 0 := by
    have h := q 2 0 2 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v022 : T (e 0) (e 2) (e 2) = 0 := by
    have h := q 2 1 2 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v000 : T (e 0) (e 0) (e 0) = 0 := by
    have h := q 2 1 0 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h + v110 + v101
  have v111 : T (e 1) (e 1) (e 1) = 0 := by
    have h := q 0 2 1 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h + v221 + v212
  have v222 : T (e 2) (e 2) (e 2) = 0 := by
    have h := q 1 0 2 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h + v002 + v020
  have v021 : T (e 0) (e 2) (e 1) = -T (e 0) (e 1) (e 2) := by
    have h := q 0 0 1 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v210 : T (e 2) (e 1) (e 0) = -T (e 0) (e 1) (e 2) := by
    have h := q 1 0 1 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h
  have v102 : T (e 1) (e 0) (e 2) = -T (e 0) (e 1) (e 2) := by
    have h := q 2 0 0 2
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h
  have v120 : T (e 1) (e 2) (e 0) = T (e 0) (e 1) (e 2) := by
    have h := q 1 1 0 0
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination -h - v102
  have v201 : T (e 2) (e 0) (e 1) = T (e 0) (e 1) (e 2) := by
    have h := q 0 1 0 1
    simp only [s0, s1, s2, hX.x01, hX.x12, hX.x20, hX.x10, hX.x21, hX.x02, map_zero, map_neg,
      LinearMap.zero_apply, LinearMap.neg_apply] at h
    linear_combination h - v102
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [eps, v002, v001, v020, v010, v200, v100,
    v112, v110, v121, v101, v211, v011, v221, v220, v212, v202, v122, v022, v000, v111, v222,
    v021, v210, v102, v120, v201]

/-- **A curvature tensor of Kähler type with real values is zero.** Here real means that the values
preserve the span of `e 0, e 1, e 2`. The Bianchi identity separates the real and the imaginary
part. -/
theorem eq_zero_of_real {g : LinearMap.BilinForm R M} {J : Module.End R M}
    {b : Basis (Fin 3 ⊕ Fin 3) R M} (hb : ∀ i, b (Sum.inr i) = J (b (Sum.inl i)))
    (hg : ∀ v, (∀ s, g v (b s) = 0) → v = 0)
    (h2 : ∀ r : R, 2 * r = 0 → r = 0) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hsymm : ∀ x y, g x y = g y x)
    {D : M →ₗ[R] M →ₗ[R] Module.End R M} (hD : ∀ x y, D x y = -D y x)
    (hDg : ∀ x y z w, g (D x y z) w = -g z (D x y w)) (hDJ : ∀ x y z, D x y (J z) = J (D x y z))
    (hJD : ∀ x y, D (J x) y = -D x (J y))
    (hB : ∀ x y z, D x y z + D y z x + D z x y = 0)
    (hreal : ∀ x y k l, g (D x y (b (Sum.inl k))) (J (b (Sum.inl l))) = 0) : D = 0 := by
  let e : Fin 3 → M := fun i => b (Sum.inl i)
  have hr : ∀ x y k l, g (D x y (e k)) (J (e l)) = 0 := hreal
  have sw : ∀ i j z, D (e i) (J (e j)) z = D (e j) (J (e i)) z := fun i j z => by
    rw [hD (e i), hJD, neg_neg]
  have bi : ∀ i j k, J (D (e i) (e j) (e k)) +
      (D (e j) (J (e k)) (e i) - D (e i) (J (e k)) (e j)) = 0 :=
    fun i j k => by
      have := hB (e i) (e j) (J (e k))
      rw [hDJ, hJD, LinearMap.neg_apply, sw k i, add_assoc, ← sub_eq_add_neg] at this
      exact this
  -- the imaginary part
  have z1 : ∀ i j k, D (e i) (e j) (e k) = 0 := fun i j k => hg _ (Sum.rec (fun l => by
      have := congrArg (fun v => g v (J (e l))) (bi i j k)
      simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply, hr, sub_self, add_zero,
        map_zero, LinearMap.zero_apply, hgJ, hJ, map_neg, neg_neg] at this
      exact this) fun l => by rw [hb]; exact hr _ _ _ _)
  -- the real part
  have sy : ∀ i j k, D (e j) (J (e k)) (e i) = D (e i) (J (e k)) (e j) := fun i j k => by
    have := bi i j k
    rwa [z1, map_zero, zero_add, sub_eq_zero] at this
  have z2 : ∀ i j k, D (e i) (J (e j)) (e k) = 0 := fun i j k => hg _ (Sum.rec (fun l => by
      let t : Fin 3 → Fin 3 → Fin 3 → Fin 3 → R := fun i j k l => g (D (e i) (J (e j)) (e k)) (e l)
      have t1 : ∀ i j k l, t i j k l = t j i k l := fun i j k l => by
        change g _ _ = g _ _; rw [sw]
      have t2 : ∀ i j k l, t i j k l = t k j i l := fun i j k l => by
        change g _ _ = g _ _; rw [sy]
      have t3 : ∀ i j k l, t i j k l = -t i j l k := fun i j k l => by
        change g _ _ = -g _ _; rw [hDg, hsymm]
      refine h2 _ ?_
      change 2 * t i j k l = 0
      linear_combination t3 i j k l - t2 i j l k - t3 l j i k + t2 l j k i + t3 k j l i -
        t2 k j i l)
      fun l => by rw [hb]; exact hr _ _ _ _)
  have z3 : ∀ x y, (∀ k, D x y (e k) = 0) → D x y = 0 := fun x y hxy =>
    b.ext (Sum.rec hxy fun k => by
      rw [hb, hDJ, show D x y (b (Sum.inl k)) = 0 from hxy k, map_zero, LinearMap.zero_apply])
  have y1 : ∀ i j, D (e i) (e j) = 0 := fun i j => z3 _ _ (z1 i j)
  have y2 : ∀ i j, D (e i) (J (e j)) = 0 := fun i j => z3 _ _ (z2 i j)
  refine b.ext (Sum.rec (fun i => b.ext (Sum.rec (y1 i) fun j => ?_)) fun i =>
    b.ext (Sum.rec (fun j => ?_) fun j => ?_))
  · rw [hb]; exact y2 i j
  · rw [hb, hJD]; exact neg_eq_zero.2 (y2 i j)
  · rw [hb, hb, hJD, hJ, map_neg, neg_neg]; exact y1 i j

section pair

variable {L L' : Type*} [LieRing L] [LieAlgebra R L] [LieRing L'] [LieAlgebra R L']
  {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} {Λ Λ' : M →ₗ[R] Module.End R M} {ι : M →ₗ[R] L} {π : L →ₗ[R] M}
  {ι' : M →ₗ[R] L'} {π' : L' →ₗ[R] M}

/-- **Change of complement.** Let `κ : 𝔪 → 𝔥` be equivariant. Then `ι - κ` is another reductive
complement with the same structure on `𝔪`, and its connection is `Λ x - κ x`. -/
theorem IsHermitianPair.change_complement (hp : IsHermitianPair g J Λ ι π) {κ : M →ₗ[R] L}
    (hκ : ∀ x, π (κ x) = 0) (hκe : ∀ a x, π a = 0 → ⁅a, κ x⁆ = κ (π ⁅a, ι x⁆)) :
    IsHermitianPair g J (Λ - isotropyAction ι π ∘ₗ κ) (ι - κ) π := by
  have e : ∀ a x, π a = 0 → π ⁅a, (ι - κ) x⁆ = π ⁅a, ι x⁆ := fun a x ha => by
    rw [LinearMap.sub_apply, lie_sub, map_sub, hp.red.lie_mem a _ ha (hκ x), sub_zero]
  refine ⟨⟨fun x => ?_, hp.red.lie_mem, fun a x ha => ?_⟩, fun x y => ?_, fun a x y ha => ?_,
    fun a x ha => ?_⟩
  · rw [LinearMap.sub_apply, map_sub, hp.red.proj, hκ, sub_zero]
  · rw [e a x ha, LinearMap.sub_apply, LinearMap.sub_apply, lie_sub, hp.red.lie_stable a x ha,
      hκe a x ha]
  · have t := hp.torsion x y
    have s : π ⁅ι x, κ y⁆ = -π ⁅κ y, ι x⁆ := by rw [← map_neg, lie_skew]
    change (Λ x y - π ⁅κ x, ι y⁆) - (Λ y x - π ⁅κ y, ι x⁆) = π ⁅ι x - κ x, ι y - κ y⁆
    rw [sub_lie, lie_sub, lie_sub, map_sub, map_sub, map_sub,
      hp.red.lie_mem _ _ (hκ x) (hκ y), ← t, s]
    abel
  · rw [e a x ha, e a y ha, hp.form a x y ha]
  · rw [e a _ ha, e a x ha, hp.complex a x ha]

/-- The torsion defect commutes with `J`, is skew and is equivariant. -/
theorem IsHermitianPair.torsionDefect_props (hp : IsHermitianPair g J Λ ι π)
    (h : IsAdapted g J P μ b) (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y) :
    (∀ x y, torsionDefect J P Λ x (J y) = J (torsionDefect J P Λ x y)) ∧
    (∀ x y z, g (torsionDefect J P Λ x y) z = -g y (torsionDefect J P Λ x z)) ∧
    ∀ a x y, π a = 0 → π ⁅a, ι (torsionDefect J P Λ x y)⁆ =
      torsionDefect J P Λ (π ⁅a, ι x⁆) y + torsionDefect J P Λ x (π ⁅a, ι y⁆) := by
  have hg : ∀ x, (∀ y, g x y = 0) → x = 0 := fun x hx =>
    h.bijective.1 (by rw [map_zero]; exact LinearMap.ext hx)
  have hPJ := P_J_right hJ hdJ
  refine ⟨fun x y => ?_, fun x y z => ?_, fun a x y ha => ?_⟩
  · have e : Λ x (J y) = P x y + J (Λ x y) := by rw [← hdJ, sub_add_cancel]
    rw [torsionDefect_apply, torsionDefect_apply, hPJ, e, two_smul, two_smul, map_neg, hJ, neg_neg,
      map_sub, map_add, hJ]
    abel
  · have e1 := form_P_right hsymm hΛ hgJ hdJ x y (J z)
    rw [hPJ, map_neg, LinearMap.neg_apply, neg_neg] at e1
    simp only [torsionDefect_apply, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
      smul_eq_mul]
    linear_combination 2 * hΛ x y z - hgJ (P x y) z + e1 + hsymm (J (P x z)) y
  · have hcon := hp.red.connection_invariant hp.torsion hg h2 hsymm hΛ hp.form ha
    have hPi : π ⁅a, ι (P x y)⁆ = P (π ⁅a, ι x⁆) y + P x (π ⁅a, ι y⁆) := by
      rw [← hdJ, ← hdJ, ← hdJ, map_sub, lie_sub, map_sub, hcon, hp.complex _ _ ha,
        hp.complex _ _ ha, hcon, map_add]
      abel
    rw [torsionDefect_apply, torsionDefect_apply, torsionDefect_apply, map_sub, lie_sub, map_sub,
      map_smul, lie_smul, map_smul, hcon, hp.complex _ _ ha, hPi, map_add, smul_add]
    abel

/-- **For isotropy `𝔰𝔬(3)` there is a 3-symmetric complement.** Let `𝔥` contain elements `x i` that
act on `e 0, e 1, e 2` as the rotations. Then some complement `ι'` has the 3-symmetric connection
`2 Λ' x y = J (P x y)`. -/
theorem IsHermitianPair.exists_complement_of_so3 (hp : IsHermitianPair g J Λ ι π)
    (h : IsAdapted g J P μ b) (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y)
    {x : Fin 3 → L} (hx : ∀ i, π (x i) = 0)
    (hX : IsRotation (fun i => b (Sum.inl i)) fun i => isotropyAction ι π (x i))
    (hfaith : ∀ a, π a = 0 → (∀ x, π ⁅a, ι x⁆ = 0) → a = 0) :
    ∃ κ : M →ₗ[R] L, (∀ x, π (κ x) = 0) ∧
      IsHermitianPair g J (Λ - isotropyAction ι π ∘ₗ κ) (ι - κ) π ∧
      ∀ x y, (2 : R) • (Λ - isotropyAction ι π ∘ₗ κ) x y = J (P x y) := by
  obtain ⟨hSJ, hSg, hSe⟩ := hp.torsionDefect_props h h2 hsymm hJ hgJ hΛ hdJ
  obtain ⟨S, hS⟩ : ∃ S, S = torsionDefect J P Λ := ⟨_, rfl⟩
  rw [← hS] at hSJ hSg hSe
  have c2 : ∀ r : R, 2 * r = 0 → r = 0 := fun r hr => h2.mul_right_eq_zero.1 hr
  obtain ⟨u, hu⟩ := h2.exists_right_inv
  -- the trilinear forms of `S`
  let T1 : M →ₗ[R] M →ₗ[R] M →ₗ[R] R := S.compr₂ g
  have inv : ∀ i x' y z, g (S (isotropyAction ι π (x i) x') y) z +
      g (S x' (isotropyAction ι π (x i) y)) z + g (S x' y) (isotropyAction ι π (x i) z) = 0 :=
    fun i x' y z => by
      have e1 := congrArg (fun v => g v z) (hSe (x i) x' y (hx i))
      have e2 := hp.form (x i) (S x' y) z (hx i)
      simp only [map_add, LinearMap.add_apply] at e1
      simp only [isotropyAction_apply]
      linear_combination e2 - e1
  have aJ : ∀ i z, isotropyAction ι π (x i) (J z) = J (isotropyAction ι π (x i) z) := fun i z =>
    hp.complex _ z (hx i)
  have f1 := hX.trilinear T1 inv
  have f2 := hX.trilinear (T1 ∘ₗ J) fun i x' y z => by
    have := inv i (J x') y z
    rwa [aJ] at this
  have f3 := hX.trilinear (S.compr₂ (g.compl₂ J)) fun i x' y z => by
    have := inv i x' y (J z)
    rwa [aJ] at this
  have f4 := hX.trilinear (S.compr₂ (g.compl₂ J) ∘ₗ J) fun i x' y z => by
    have := inv i (J x') y (J z)
    rwa [aJ, aJ] at this
  have sy : ∀ x' y z, g (S x' y) (J z) = g (S x' z) (J y) := fun x' y z => by
    rw [hSg, hSJ, ← hgJ, hsymm]
  obtain ⟨α, hα⟩ : ∃ α, T1 (b (Sum.inl 0)) (b (Sum.inl 1)) (b (Sum.inl 2)) = α := ⟨_, rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β, T1 (J (b (Sum.inl 0))) (b (Sum.inl 1)) (b (Sum.inl 2)) = β := ⟨_, rfl⟩
  have g1 : ∀ i j k, g (S (b (Sum.inl i)) (b (Sum.inl j))) (b (Sum.inl k)) = eps R i j k * α :=
    fun i j k => (f1 i j k).trans (by rw [hα])
  have g2 : ∀ i j k, g (S (J (b (Sum.inl i))) (b (Sum.inl j))) (b (Sum.inl k)) = eps R i j k * β :=
    fun i j k => (f2 i j k).trans (by rw [← hβ]; rfl)
  have z3 : g (S (b (Sum.inl 0)) (b (Sum.inl 1))) (J (b (Sum.inl 2))) = 0 := c2 _ (by
    have k1 : g (S (b (Sum.inl 0)) (b (Sum.inl 2))) (J (b (Sum.inl 1))) =
      -1 * g (S (b (Sum.inl 0)) (b (Sum.inl 1))) (J (b (Sum.inl 2))) := f3 0 2 1
    rw [sy] at k1
    linear_combination k1)
  have z4 : g (S (J (b (Sum.inl 0))) (b (Sum.inl 1))) (J (b (Sum.inl 2))) = 0 := c2 _ (by
    have k1 : g (S (J (b (Sum.inl 0))) (b (Sum.inl 2))) (J (b (Sum.inl 1))) =
      -1 * g (S (J (b (Sum.inl 0))) (b (Sum.inl 1))) (J (b (Sum.inl 2))) := f4 0 2 1
    rw [sy] at k1
    linear_combination k1)
  have g3 : ∀ i j k, g (S (b (Sum.inl i)) (b (Sum.inl j))) (J (b (Sum.inl k))) = 0 :=
    fun i j k => (f3 i j k).trans (mul_eq_zero_of_right _ z3)
  have g4 : ∀ i j k, g (S (J (b (Sum.inl i))) (b (Sum.inl j))) (J (b (Sum.inl k))) = 0 :=
    fun i j k => (f4 i j k).trans (mul_eq_zero_of_right _ z4)
  -- the same components for the rotations
  have x1 : ∀ i j k, g (isotropyAction ι π (x i) (b (Sum.inl j))) (b (Sum.inl k)) = eps R i j k :=
    fun i j k => by
      have s0 := hX.self 0
      have s1 := hX.self 1
      have s2 := hX.self 2
      have r01 := hX.x01
      have r12 := hX.x12
      have r20 := hX.x20
      have r10 := hX.x10
      have r21 := hX.x21
      have r02 := hX.x02
      try simp only at s0 s1 s2 r01 r12 r20 r10 r21 r02
      fin_cases i <;> fin_cases j <;>
        simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, s0, s1, s2, r01, r12, r20, r10, r21,
          r02, map_zero, map_neg, LinearMap.zero_apply, LinearMap.neg_apply, h.orthonormal] <;>
        fin_cases k <;> simp [eps]
  have x2 : ∀ i j k, g (isotropyAction ι π (x i) (b (Sum.inl j))) (J (b (Sum.inl k))) = 0 :=
    fun i j k => by
      have s0 := hX.self 0
      have s1 := hX.self 1
      have s2 := hX.self 2
      have r01 := hX.x01
      have r12 := hX.x12
      have r20 := hX.x20
      have r10 := hX.x10
      have r21 := hX.x21
      have r02 := hX.x02
      try simp only at s0 s1 s2 r01 r12 r20 r10 r21 r02
      rw [← h.inr]
      fin_cases i <;> fin_cases j <;>
        simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, s0, s1, s2, r01, r12, r20, r10, r21,
          r02, map_zero, map_neg, LinearMap.zero_apply, LinearMap.neg_apply, h.orthonormal,
          reduceCtorEq, if_false, neg_zero]
  have hzero : ∀ v w : M, (∀ s, g v (b s) = g w (b s)) → v = w := fun v w hv =>
    h.bijective.1 (b.ext hv)
  have mk : ∀ (A : Module.End R M) (i : Fin 3) (γ : R), (∀ z, A (J z) = J (A z)) →
      (∀ j k, g (A (b (Sum.inl j))) (b (Sum.inl k)) = eps R i j k * γ) →
      (∀ j k, g (A (b (Sum.inl j))) (J (b (Sum.inl k))) = 0) →
      A = γ • isotropyAction ι π (x i) := fun A i γ hA h1 h2' => by
    have key : ∀ j, A (b (Sum.inl j)) = γ • isotropyAction ι π (x i) (b (Sum.inl j)) := fun j =>
      hzero _ _ (Sum.rec (fun k => by
        rw [h1, map_smul, LinearMap.smul_apply, x1, smul_eq_mul, mul_comm]) fun k => by
        rw [h.inr, h2', map_smul, LinearMap.smul_apply, x2, smul_zero])
    exact b.ext (Sum.rec key fun j => by
      rw [h.inr, hA, key, LinearMap.smul_apply, aJ, map_smul])
  have m1 := fun i => mk (S (b (Sum.inl i))) i α (hSJ _) (g1 i) (g3 i)
  have m2 := fun i => mk (S (J (b (Sum.inl i)))) i β (hSJ _) (g2 i) (g4 i)
  -- the change of complement
  let κ : M →ₗ[R] L := b.constr R (Sum.elim (fun i => (u * α) • x i) fun i => (u * β) • x i)
  have k1 : ∀ i, κ (b (Sum.inl i)) = (u * α) • x i := fun i => b.constr_basis R _ _
  have k2 : ∀ i, κ (b (Sum.inr i)) = (u * β) • x i := fun i => b.constr_basis R _ _
  have hκ : ∀ y, π (κ y) = 0 := fun y => by
    have : π ∘ₗ κ = 0 := b.ext (Sum.rec (fun i => by
      rw [LinearMap.comp_apply, k1, map_smul, hx, smul_zero, LinearMap.zero_apply]) fun i => by
      rw [LinearMap.comp_apply, k2, map_smul, hx, smul_zero, LinearMap.zero_apply])
    exact LinearMap.congr_fun this y
  have hκS : ∀ y, isotropyAction ι π (κ y) = u • S y := fun y => by
    have : isotropyAction ι π ∘ₗ κ = u • S := b.ext (Sum.rec (fun i => by
      rw [LinearMap.comp_apply, k1, map_smul, LinearMap.smul_apply, m1, smul_smul]) fun i => by
      rw [LinearMap.comp_apply, k2, map_smul, LinearMap.smul_apply, h.inr, m2, smul_smul])
    exact LinearMap.congr_fun this y
  have hκe : ∀ a y, π a = 0 → ⁅a, κ y⁆ = κ (π ⁅a, ι y⁆) := fun a y ha => by
    rw [← sub_eq_zero]
    refine hfaith _ (by rw [map_sub, hp.red.lie_mem a _ ha (hκ y), hκ, sub_zero]) fun z => ?_
    have e1 : ∀ y z, π ⁅κ y, ι z⁆ = u • S y z := fun y z => LinearMap.congr_fun (hκS y) z
    rw [sub_lie, map_sub, lie_lie, map_sub, ← hp.red.lie_stable _ z (hκ y),
      ← hp.red.lie_stable a z ha, e1, e1, e1, map_smul, lie_smul, map_smul, hSe a y z ha]
    module
  refine ⟨κ, hκ, hp.change_complement hκ hκe, fun y z => ?_⟩
  change (2 : R) • (Λ y z - isotropyAction ι π (κ y) z) = _
  rw [hκS, LinearMap.smul_apply, smul_sub, smul_smul, hu, one_smul, hS, torsionDefect_apply,
    sub_sub_cancel]

/-- **For isotropy `𝔰𝔬(3)` the Lie algebra is determined.** Two pairs with 3-symmetric connection
whose isotropy algebras act by real maps have the same curvature, so a linear bijection that
respects the isotropy actions is an isomorphism of Lie algebras. -/
theorem IsHermitianPair.map_lie_of_so3 (hp : IsHermitianPair g J Λ ι π)
    (hp' : IsHermitianPair g J Λ' ι' π') (h : IsAdapted g J P μ b) (h2 : IsUnit (2 : R))
    (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (h3 : ∀ x y, (2 : R) • Λ x y = J (P x y))
    (h3' : ∀ x y, (2 : R) • Λ' x y = J (P x y)) (φ : L →ₗ[R] L') (hφι : ∀ x, φ (ι x) = ι' x)
    (hφ : ∀ a, π a = 0 → π' (φ a) = 0) (hφπ : ∀ a x, π a = 0 → π' ⁅φ a, ι' x⁆ = π ⁅a, ι x⁆)
    (hfaith : ∀ a, π' a = 0 → (∀ x, π' ⁅a, ι' x⁆ = 0) → a = 0)
    (hreal : ∀ a, π a = 0 → ∀ k l, g (π ⁅a, ι (b (Sum.inl k))⁆) (J (b (Sum.inl l))) = 0)
    (hreal' : ∀ a, π' a = 0 → ∀ k l, g (π' ⁅a, ι' (b (Sum.inl k))⁆) (J (b (Sum.inl l))) = 0)
    (x y : L) : φ ⁅x, y⁆ = ⁅φ x, φ y⁆ := by
  obtain rfl : Λ = Λ' := LinearMap.ext fun x => LinearMap.ext fun y =>
    h2.smul_left_cancel.1 ((h3 x y).trans (h3' x y).symm)
  obtain ⟨hD, hDg, hDJ, hJD, hB⟩ := hp.sub_curvature h h2 hsymm hgJ hp'
  refine hp.map_lie_of_curvature hp' φ hφι hφ hφπ hfaith (sub_eq_zero.1 ?_) x y
  refine eq_zero_of_real h.inr (fun v hv => h.bijective.1 (by rw [map_zero]; exact b.ext hv))
    (fun r hr => h2.mul_right_eq_zero.1 hr) hJ hgJ hsymm hD hDg hDJ hJD hB fun x y k l => ?_
  simp only [LinearMap.sub_apply, map_sub]
  exact (congrArg₂ _ (hreal _ (hp.red.part_mem x y) k l)
    (hreal' _ (hp'.red.part_mem x y) k l)).trans
    (sub_self 0)

end pair

end MathlibExt.ThreeSymmetric
