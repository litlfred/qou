import Mathlib.Algebra.Star.Pi
import Mathlib.Algebra.Star.StarAlgHom
import MathlibExt.LieCohomology.PlaceCount

/-!
# Unitary invariant forms on the self-adjoint elements of an algebra with involution

Let `A` be an algebra with involution over a commutative ring `R` with trivial involution. This
file counts the alternating forms on the self-adjoint elements of `A` that are killed by the
derivations `y ↦ x y - y x` with `x* = -x` (`commDer`) and fixed by the maps `y ↦ u y u*` with `u`
unitary (`unitarySubst`). The count only depends on `A` up to isomorphism (`HasCount.herm_congr`),
and the count of a finite product is the product of the counts (`HasCount.herm_pi`).

* `hasCount_herm_symmetric`: `A = End(V)` with the adjoint for a symmetric form that has an
  orthonormal basis; one generator in each degree `≡ 1 mod 4`.
* `hasCount_herm_quadratic`: `A = End(V)` over a quadratic extension, with a semilinear involution;
  one generator in each odd degree.
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

/-- A count, carried along an isomorphism that matches the two sets of maps. -/
theorem HasCount.congr_conj {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] {P Q : Type u}
    [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q] {N : ℕ} {φ : PowerSeries ℕ}
    {D A : Set (P →ₗ[R] P)} {D' A' : Set (Q →ₗ[R] Q)} (h : HasCount S D A N φ) (r : Q ≃ₗ[R] P)
    (hD : ∀ d, r.toLinearMap ∘ₗ d ∘ₗ r.symm.toLinearMap ∈ D ↔ d ∈ D')
    (hA : ∀ a, r.toLinearMap ∘ₗ a ∘ₗ r.symm.toLinearMap ∈ A ↔ a ∈ A') : HasCount S D' A' N φ := by
  have h₁ : ∀ d : P →ₗ[R] P, r.toLinearMap ∘ₗ (r.symm.toLinearMap ∘ₗ d ∘ₗ r.toLinearMap) ∘ₗ
      r.symm.toLinearMap = d := fun d => LinearMap.ext fun x => by simp
  have h₂ : ∀ d : P →ₗ[R] P, r.toLinearMap ∘ₗ (r.symm.toLinearMap ∘ₗ d ∘ₗ r.toLinearMap) =
      d ∘ₗ r.toLinearMap := fun d => LinearMap.ext fun x => by simp
  have h₃ : ∀ d : Q →ₗ[R] Q, r.toLinearMap ∘ₗ d =
      (r.toLinearMap ∘ₗ d ∘ₗ r.symm.toLinearMap) ∘ₗ r.toLinearMap :=
    fun d => LinearMap.ext fun x => by simp
  exact h.congr r (fun d hd => ⟨_, (hD _).mp ((h₁ d).symm ▸ hd), h₂ d⟩)
    (fun d hd => ⟨_, (hD d).mpr hd, h₃ d⟩) (fun d hd => ⟨_, (hA _).mp ((h₁ d).symm ▸ hd), h₂ d⟩)
    fun d hd => ⟨_, (hA d).mpr hd, h₃ d⟩

section Defs

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable (R : Type*) [CommRing R] [StarRing R] [TrivialStar R] (A : Type u) [Ring A] [StarRing A]
variable [Algebra R A] [StarModule R A]

/-- The derivations `y ↦ x y - y x` of the self-adjoint elements, for `x* = -x`. -/
def commDer : Set (selfAdjoint.submodule R A →ₗ[R] selfAdjoint.submodule R A) :=
  {d | ∃ x : A, star x = -x ∧ ∀ y, (d y : A) = x * y - y * x}

/-- The maps `y ↦ u y u*` of the self-adjoint elements, for `u` unitary. -/
def unitarySubst : Set (selfAdjoint.submodule R A →ₗ[R] selfAdjoint.submodule R A) :=
  {a | ∃ v : A, star v * v = 1 ∧ v * star v = 1 ∧ ∀ y, (a y : A) = v * y * star v}

theorem zero_mem_commDer : 0 ∈ commDer R A :=
  ⟨0, by rw [star_zero, neg_zero], fun y => by rw [zero_mul, mul_zero, sub_zero]; rfl⟩

theorem id_mem_unitarySubst : LinearMap.id ∈ unitarySubst R A :=
  ⟨1, by rw [star_one, one_mul], by rw [star_one, one_mul], fun y => by
    rw [star_one, one_mul, mul_one]; rfl⟩

end Defs

variable {R : Type*} [CommRing R] [StarRing R] [TrivialStar R] {S : Type*} [CommRing S]
variable [Algebra R S] {N : ℕ}

/-! ## Isomorphisms and products -/

section Congr

variable {A B : Type u} [Ring A] [StarRing A] [Algebra R A] [StarModule R A] [Ring B] [StarRing B]
variable [Algebra R B] [StarModule R B]

/-- An isomorphism of algebras with involution, on the self-adjoint elements. -/
def hermEquiv (e : B ≃⋆ₐ[R] A) : selfAdjoint.submodule R B ≃ₗ[R] selfAdjoint.submodule R A where
  toFun x := ⟨e x, (map_star e (x : B)).symm.trans (congrArg e x.2)⟩
  invFun x := ⟨e.symm x, (map_star e.symm (x : A)).symm.trans (congrArg e.symm x.2)⟩
  map_add' x y := Subtype.ext (map_add e (x : B) y)
  map_smul' c x := Subtype.ext (map_smul e c (x : B))
  left_inv x := Subtype.ext (e.symm_apply_apply x)
  right_inv x := Subtype.ext (e.apply_symm_apply x)

/-- `hermEquiv` matches the two sets of maps. -/
theorem hermEquiv_conj (e : B ≃⋆ₐ[R] A) :
    (∀ d, (hermEquiv e).toLinearMap ∘ₗ d ∘ₗ (hermEquiv e).symm.toLinearMap ∈ commDer R A ↔
      d ∈ commDer R B) ∧
    ∀ a, (hermEquiv e).toLinearMap ∘ₗ a ∘ₗ (hermEquiv e).symm.toLinearMap ∈ unitarySubst R A ↔
      a ∈ unitarySubst R B := by
  refine ⟨fun d => ⟨?_, ?_⟩, fun a => ⟨?_, ?_⟩⟩
  · rintro ⟨x, hx, hd⟩
    refine ⟨e.symm x, by rw [← map_star, hx, map_neg], fun y => EquivLike.injective e ?_⟩
    have := hd (hermEquiv e y)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at this
    rw [map_sub, map_mul, map_mul, e.apply_symm_apply]
    exact this
  · rintro ⟨x, hx, hd⟩
    refine ⟨e x, by rw [← map_star, hx, map_neg], fun y => ?_⟩
    change e (d ((hermEquiv e).symm y)) = _
    rw [hd, map_sub, map_mul, map_mul]
    congr 2 <;> exact e.apply_symm_apply _
  · rintro ⟨v, h₁, h₂, hd⟩
    refine ⟨e.symm v, by rw [← map_star, ← map_mul, h₁, map_one],
      by rw [← map_star, ← map_mul, h₂, map_one], fun y => EquivLike.injective e ?_⟩
    have := hd (hermEquiv e y)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at this
    rw [map_mul, map_mul, map_star, e.apply_symm_apply]
    exact this
  · rintro ⟨v, h₁, h₂, hd⟩
    refine ⟨e v, by rw [← map_star, ← map_mul, h₁, map_one],
      by rw [← map_star, ← map_mul, h₂, map_one], fun y => ?_⟩
    change e (a ((hermEquiv e).symm y)) = _
    rw [hd, map_mul, map_mul, map_star]
    congr 2; exact e.apply_symm_apply _

/-- Isomorphic algebras with involution have the same count. -/
theorem HasCount.herm_congr {φ : PowerSeries ℕ}
    (h : HasCount S (commDer R A) (unitarySubst R A) N φ) (e : B ≃⋆ₐ[R] A) :
    HasCount S (commDer R B) (unitarySubst R B) N φ :=
  h.congr_conj (hermEquiv e) (hermEquiv_conj e).1 (hermEquiv_conj e).2

end Congr

section Pi

variable {ι : Type} {A : ι → Type u} [∀ i, Ring (A i)] [∀ i, StarRing (A i)]
variable [∀ i, Algebra R (A i)] [∀ i, StarModule R (A i)] [StarModule R (∀ i, A i)]

variable (R A) in
/-- The self-adjoint elements of a product. -/
def hermPiEquiv : selfAdjoint.submodule R (∀ i, A i) ≃ₗ[R] ∀ i, selfAdjoint.submodule R (A i) where
  toFun x i := ⟨(x : ∀ i, A i) i, congrFun x.2 i⟩
  invFun x := ⟨fun i => x i, funext fun i => (x i).2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- `hermPiEquiv` matches the two sets of maps. -/
theorem hermPiEquiv_conj [Fintype ι] [DecidableEq ι] :
    (∀ d, (hermPiEquiv R A).toLinearMap ∘ₗ d ∘ₗ (hermPiEquiv R A).symm.toLinearMap ∈
      piSet (fun i => commDer R (A i)) ↔ d ∈ commDer R (∀ i, A i)) ∧
    ∀ a, (hermPiEquiv R A).toLinearMap ∘ₗ a ∘ₗ (hermPiEquiv R A).symm.toLinearMap ∈
      piSet (fun i => unitarySubst R (A i)) ↔ a ∈ unitarySubst R (∀ i, A i) := by
  refine ⟨fun d => ⟨?_, ?_⟩, fun a => ⟨?_, ?_⟩⟩
  · rintro ⟨e, he, hd⟩
    choose x hx hx' using he
    refine ⟨x, funext hx, fun y => funext fun i => ?_⟩
    have := congrArg (fun z => (z i : A i)) (LinearMap.congr_fun hd (hermPiEquiv R A y))
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at this
    exact this.trans (hx' i _)
  · rintro ⟨x, hx, hd⟩
    refine ⟨fun i => LinearMap.proj i ∘ₗ ((hermPiEquiv R A).toLinearMap ∘ₗ d ∘ₗ
      (hermPiEquiv R A).symm.toLinearMap) ∘ₗ LinearMap.single R (fun i => selfAdjoint.submodule R (A i)) i, fun i => ⟨x i, congrFun hx i,
        fun y => ?_⟩, LinearMap.ext fun y => funext fun i => Subtype.ext ?_⟩
    · refine (congrFun (hd _) i).trans ?_
      change x i * ((Pi.single i y : ∀ i, selfAdjoint.submodule R (A i)) i : A i) -
        ((Pi.single i y : ∀ i, selfAdjoint.submodule R (A i)) i : A i) * x i = _
      rw [Pi.single_eq_same]
    · refine (congrFun (hd _) i).trans (Eq.trans ?_ (congrFun (hd _) i).symm)
      change x i * (y i : A i) - (y i : A i) * x i =
        x i * ((Pi.single i (y i) : ∀ i, selfAdjoint.submodule R (A i)) i : A i) -
        ((Pi.single i (y i) : ∀ i, selfAdjoint.submodule R (A i)) i : A i) * x i
      rw [Pi.single_eq_same]
  · rintro ⟨e, he, hd⟩
    choose v h₁ h₂ hv using he
    refine ⟨v, funext h₁, funext h₂, fun y => funext fun i => ?_⟩
    have := congrArg (fun z => (z i : A i)) (LinearMap.congr_fun hd (hermPiEquiv R A y))
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at this
    exact this.trans (hv i _)
  · rintro ⟨v, h₁, h₂, hd⟩
    refine ⟨fun i => LinearMap.proj i ∘ₗ ((hermPiEquiv R A).toLinearMap ∘ₗ a ∘ₗ
      (hermPiEquiv R A).symm.toLinearMap) ∘ₗ LinearMap.single R (fun i => selfAdjoint.submodule R (A i)) i, fun i => ⟨v i, congrFun h₁ i,
        congrFun h₂ i, fun y => ?_⟩, LinearMap.ext fun y => funext fun i => Subtype.ext ?_⟩
    · refine (congrFun (hd _) i).trans ?_
      change v i * ((Pi.single i y : ∀ i, selfAdjoint.submodule R (A i)) i : A i) * star (v i) = _
      rw [Pi.single_eq_same]
    · refine (congrFun (hd _) i).trans (Eq.trans ?_ (congrFun (hd _) i).symm)
      change v i * (y i : A i) * star (v i) =
        v i * ((Pi.single i (y i) : ∀ i, selfAdjoint.submodule R (A i)) i : A i) * star (v i)
      rw [Pi.single_eq_same]

/-- **The count of a finite product is the product of the counts.** -/
theorem HasCount.herm_pi [Fintype ι] [DecidableEq ι] {φ : ι → PowerSeries ℕ}
    (h : ∀ i, HasCount S (commDer R (A i)) (unitarySubst R (A i)) N (φ i)) :
    HasCount S (commDer R (∀ i, A i)) (unitarySubst R (∀ i, A i)) N (∏ i, φ i) :=
  (HasCount.pi h (fun _ => zero_mem_commDer R _) fun _ => id_mem_unitarySubst R _).congr_conj
    (hermPiEquiv R A) hermPiEquiv_conj.1 hermPiEquiv_conj.2

end Pi

/-! ## One place -/

section Symmetric

variable (S) {V : Type u} [AddCommGroup V] [Module R V] {A : Type u} [Ring A] [StarRing A]
variable [Algebra R A] [StarModule R A] {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {B : LinearMap.BilinForm R V} {b : Module.Basis ι R V}

/-- The self-adjoint elements of `A`, as the self-adjoint endomorphisms for the form `B`. The two sets
of maps match. -/
theorem exists_hermEquiv_selfAdjoint (hB : IsOrthonormalBasis B b) (e : A ≃ₐ[R] Module.End R V)
    (hs : ∀ X x y, B (e X x) y = B x (e (star X) y)) :
    ∃ r : selfAdjoint.submodule R A ≃ₗ[R] B.selfAdjointSubmodule,
      (∀ d, r.toLinearMap ∘ₗ d ∘ₗ r.symm.toLinearMap ∈
        pairDer (skewAdjointLieSubalgebra B) B.selfAdjointSubmodule ↔ d ∈ commDer R A) ∧
      ∀ a, r.toLinearMap ∘ₗ a ∘ₗ r.symm.toLinearMap ∈
        pairSubst (orthogonalConj B) B.selfAdjointSubmodule ↔ a ∈ unitarySubst R A := by
  have hn : ∀ {X Y : A}, (∀ x y, B x (e X y) = B x (e Y y)) → X = Y := fun h =>
    e.injective <| LinearMap.ext fun y => b.ext_elem fun i => by
      have := h (b i) y
      rwa [hB.apply_left, hB.apply_left] at this
  have hsa : ∀ X, e X ∈ B.selfAdjointSubmodule ↔ star X = X := fun X => by
    rw [LinearMap.mem_selfAdjointSubmodule]
    exact ⟨fun h => hn fun x y => (hs X x y).symm.trans (h x y), fun h x y => by rw [hs, h]⟩
  have hsk : ∀ X, e X ∈ skewAdjointLieSubalgebra B ↔ star X = -X := fun X => by
    change e X ∈ B.skewAdjointSubmodule ↔ _
    rw [LinearMap.mem_skewAdjointSubmodule]
    exact ⟨fun h => hn fun x y => (hs X x y).symm.trans ((h x y).trans (by rw [map_neg]; rfl)),
      fun h x y => by rw [hs, h, map_neg]; rfl⟩
  have hg : ∀ X, (∀ x y, B (e X x) (e X y) = B x y) ↔ star X * X = 1 := fun X =>
    ⟨fun h => hn fun x y => by
      rw [map_mul, map_one, Module.End.mul_apply, ← hs, h, Module.End.one_apply], fun h x y => by
      rw [hs, ← Module.End.mul_apply, ← map_mul, h, map_one, Module.End.one_apply]⟩
  let r : selfAdjoint.submodule R A ≃ₗ[R] B.selfAdjointSubmodule :=
    e.toLinearEquiv.submoduleMap _ ≪≫ₗ LinearEquiv.ofEq _ _ (Submodule.ext fun X => by
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact (hsa x).mpr hx
      · exact fun hX => ⟨e.symm X, (hsa _).mp (by rwa [e.apply_symm_apply]), e.apply_symm_apply X⟩)
  have hr : ∀ y, (r y : Module.End R V) = e y := fun _ => rfl
  have hr' : ∀ y, e (r.symm y) = y := fun y => by rw [← hr, r.apply_symm_apply]
  refine ⟨r, fun d => ⟨?_, ?_⟩, fun a => ⟨?_, ?_⟩⟩
  · rintro ⟨x, hx, hd⟩
    refine ⟨e.symm x, (hsk _).mp (by rwa [e.apply_symm_apply]), fun y => e.injective ?_⟩
    have := hd (r y)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, hr] at this
    rw [this, map_sub, map_mul, map_mul, e.apply_symm_apply]; rfl
  · rintro ⟨x, hx, hd⟩
    refine ⟨e x, (hsk x).mpr hx, fun y => ?_⟩
    change e (d (r.symm y)) = _
    rw [hd, map_sub, map_mul, map_mul, hr']; rfl
  · rintro ⟨g, hd⟩
    obtain ⟨v, hv⟩ := e.surjective ((g : (Module.End R V)ˣ) : Module.End R V)
    have h₁ : star v * v = 1 := (hg v).mp (by rw [hv]; exact g.2)
    have h₂ : ((g : (Module.End R V)ˣ)⁻¹ : (Module.End R V)ˣ) = e (star v) := by
      rw [← mul_one (e (star v)), ← Units.mul_inv (g : (Module.End R V)ˣ), ← mul_assoc, ← hv,
        ← map_mul, h₁, map_one, one_mul]
    refine ⟨star v, ?_, by rw [star_star, h₁], fun y => e.injective ?_⟩
    · refine e.injective ?_
      rw [star_star, map_mul, hv, ← h₂, Units.mul_inv, map_one]
    · have := hd (r y)
      simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply, hr] at this
      rw [this, star_star, map_mul, map_mul, hv, ← h₂]; rfl
  · rintro ⟨v, h₁, h₂, hd⟩
    refine ⟨⟨⟨e (star v), e v, by rw [← map_mul, h₁, map_one], by rw [← map_mul, h₂, map_one]⟩,
      (hg _).mpr (by rw [star_star]; exact h₂)⟩, fun y => ?_⟩
    change e (a (r.symm y)) = _
    rw [hd, map_mul, map_mul, hr']; rfl

/-- **The count for a symmetric form with an orthonormal basis.** Here `A` is `End(V)`, and its
involution is the adjoint for the form. -/
theorem hasCount_herm_symmetric (hB : IsOrthonormalBasis B b) (hu : IsUnit (2 : R))
    (e : A ≃ₐ[R] Module.End R V) (hs : ∀ X x y, B (e X x) y = B x (e (star X) y))
    (hN : N ≤ Fintype.card ι) :
    HasCount S (commDer R A) (unitarySubst R A) N (realSeries N) := by
  obtain ⟨r, h₁, h₂⟩ := exists_hermEquiv_selfAdjoint hB e hs
  exact (hasCount_orthogonal S hB hu hN).congr_conj r h₁ h₂

end Symmetric

section Quadratic

variable [StarRing S] {V : Type u} [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V]
variable [StarRing (Module.End S V)] [StarModule S (Module.End S V)]
variable [StarModule R (Module.End S V)] {ι : Type*} [Fintype ι] [DecidableEq ι] {ε : Sˣ}

variable (S V) in
/-- The involution `X ↦ -X*`. -/
def negStar : SemilinearInvolution S (Module.End S V) where
  toFun X := -star X
  map_zero' := by rw [star_zero, neg_zero]
  map_add' X Y := by rw [star_add, neg_add]
  map_smul' s X := by
    change -star (s • X) = star s • -star X
    rw [star_smul, smul_neg]
  map_lie' X Y := by
    change -star (X * Y - Y * X) = (-star X) * (-star Y) - (-star Y) * (-star X)
    rw [star_sub, star_mul, star_mul, neg_mul_neg, neg_mul_neg, neg_sub]
  apply_apply' X := by
    rw [star_neg, neg_neg, star_star]

/-- Conjugation by a unitary element, as a map of Lie algebras. -/
def starConj (v : {v : Module.End S V // star v * v = 1 ∧ v * star v = 1}) :
    Module.End S V →ₗ⁅R⁆ Module.End S V where
  toFun X := v.1 * X * star v.1
  map_add' X Y := by rw [mul_add, add_mul]
  map_smul' r X := by rw [RingHom.id_apply, mul_smul_comm, smul_mul_assoc]
  map_lie' {X Y} := by
    have h : ∀ A B : Module.End S V, v.1 * (A * B) * star v.1 =
        v.1 * A * star v.1 * (v.1 * B * star v.1) := fun A B => by
      calc _ = v.1 * A * 1 * B * star v.1 := by noncomm_ring
        _ = v.1 * A * (star v.1 * v.1) * B * star v.1 :=
          congrArg (fun c => v.1 * A * c * B * star v.1) v.2.1.symm
        _ = _ := by noncomm_ring
    change v.1 * (X * Y - Y * X) * star v.1 = _ - _
    rw [mul_sub, sub_mul, h, h]

omit [StarRing R] [TrivialStar R] [StarModule R (Module.End S V)] in
theorem starConj_negStar (g : {v : Module.End S V // star v * v = 1 ∧ v * star v = 1})
    (x : Module.End S V) : starConj (R := R) g ((negStar S V).toAddMonoidHom x) =
      (negStar S V).toAddMonoidHom (starConj (R := R) g x) := by
  change g.1 * (-star x) * star g.1 = -star (g.1 * x * star g.1)
  simp only [star_mul, star_star, mul_neg, neg_mul, mul_assoc]

/-- The self-adjoint elements of `End(V)`, as the elements with `θ X = -X` for `θ X = -X*`. The two
sets of maps match. -/
theorem exists_hermEquiv_antifixed (hq : IsQuadratic R S ε) :
    ∃ r : selfAdjoint.submodule R (Module.End S V) ≃ₗ[R] (negStar S V).antifixed hq,
      (∀ d, r.toLinearMap ∘ₗ d ∘ₗ r.symm.toLinearMap ∈
        pairDer ((negStar S V).fixed hq) ((negStar S V).antifixed hq) ↔
          d ∈ commDer R (Module.End S V)) ∧
      ∀ a, r.toLinearMap ∘ₗ a ∘ₗ r.symm.toLinearMap ∈
        pairSubst starConj ((negStar S V).antifixed hq) ↔ a ∈ unitarySubst R (Module.End S V) := by
  have hp : ∀ X : Module.End S V, X ∈ (negStar S V).antifixed hq ↔ star X = X := fun X =>
    ((negStar S V).mem_antifixed hq).trans neg_inj
  have hk : ∀ X : Module.End S V, X ∈ (negStar S V).fixed hq ↔ star X = -X := fun X =>
    ((negStar S V).mem_fixed hq).trans neg_eq_iff_eq_neg
  let r : selfAdjoint.submodule R (Module.End S V) ≃ₗ[R] (negStar S V).antifixed hq :=
    LinearEquiv.ofEq _ _ (Submodule.ext fun X => (hp X).symm)
  refine ⟨r, fun d => ⟨?_, ?_⟩, fun a => ⟨?_, ?_⟩⟩
  · rintro ⟨x, hx, hd⟩
    exact ⟨x, (hk x).mp hx, fun y => hd (r y)⟩
  · rintro ⟨x, hx, hd⟩
    exact ⟨x, (hk x).mpr hx, fun y => hd (r.symm y)⟩
  · rintro ⟨g, hd⟩
    exact ⟨g.1, g.2.1, g.2.2, fun y => hd (r y)⟩
  · rintro ⟨v, h₁, h₂, hd⟩
    exact ⟨⟨v, h₁, h₂⟩, fun y => hd (r.symm y)⟩

/-- **The count over a quadratic extension.** -/
theorem hasCount_herm_quadratic (hq : IsQuadratic R S ε) (b : Module.Basis ι S V)
    (hN : N ≤ Fintype.card ι) :
    HasCount S (commDer R (Module.End S V)) (unitarySubst R (Module.End S V)) N
      (complexSeries N) := by
  obtain ⟨r, h₁, h₂⟩ := exists_hermEquiv_antifixed (V := V) hq
  exact ((negStar S V).hasCount_end hq b starConj starConj_negStar
    (fun g => ⟨⟨g.1, star g.1, g.2.2, g.2.1⟩, fun _ => rfl⟩) hN).congr_conj r h₁ h₂

end Quadratic

end LieCohomology
