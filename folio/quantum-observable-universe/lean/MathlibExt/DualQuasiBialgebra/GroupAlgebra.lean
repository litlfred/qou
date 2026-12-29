import MathlibExt.DualQuasiBialgebra.Twist
import MathlibExt.TwistedGroupAlgebra.QuasiMatrix
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra

/-!
# The dual quasi-bialgebra of a group 3-cocycle, and pullback of cocycles

A normalised 3-cocycle `φ` on a monoid `G` makes the monoid algebra `R[G]` a dual quasi-bialgebra
`(R[G], φ)`. If a coalgebra `H` with a product has a multiplicative coalgebra map `π` to a dual
quasi-bialgebra, then the cocycle pulls back along `π`, and `H` is a dual quasi-bialgebra as soon as
its product is quasi-associative for the pulled back cocycle.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2, equation
(9) (arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

theorem coe_pullUnits {R C D : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup D] [Module R D] [Coalgebra R D] (g : C →ₗc[R] D) (u : (Functional R D)ˣ) :
    (pullUnits g u).1 = pull g u.1 := rfl

section Pullback

variable {R H K : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]
  [AddCommGroup K] [Module R K] [Coalgebra R K] (π : H →ₗc[R] K)
  {m : H ⊗[R] H →ₗc[R] H} {m' : K ⊗[R] K →ₗc[R] K}

/-- `π ⊗ π ⊗ π`. -/
noncomputable def cube : H ⊗[R] (H ⊗[R] H) →ₗc[R] K ⊗[R] (K ⊗[R] K) := tmap π (tmap π π)

/-- `π ⊗ π ⊗ π ⊗ π`. -/
noncomputable def fourth :
    H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] K ⊗[R] (K ⊗[R] (K ⊗[R] K)) := tmap π (cube π)

theorem cube_tmul (a b c : H) : cube π (a ⊗ₜ (b ⊗ₜ c)) = π a ⊗ₜ (π b ⊗ₜ π c) := rfl

theorem fourth_tmul (a b c d : H) :
    fourth π (a ⊗ₜ (b ⊗ₜ (c ⊗ₜ d))) = π a ⊗ₜ (π b ⊗ₜ (π c ⊗ₜ π d)) := rfl

theorem cube_face₀ : (cube π).comp (face₀ R H) = (face₀ R K).comp (fourth π) :=
  (dropL_tmap π (cube π)).symm

theorem cube_face₄ : (cube π).comp (face₄ R H) = (face₄ R K).comp (fourth π) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply, face₄_tmul,
      fourth_tmul, face₄_tmul, map_smul, cube_tmul, CoalgHomClass.counit_comp_apply]

theorem cube_face₁ (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b)) :
    (cube π).comp (face₁ m) = (face₁ m').comp (fourth π) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply, face₁_tmul,
      fourth_tmul, face₁_tmul, cube_tmul, h]

theorem cube_face₂ (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b)) :
    (cube π).comp (face₂ m) = (face₂ m').comp (fourth π) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply, face₂_tmul,
      fourth_tmul, face₂_tmul, cube_tmul, h]

theorem cube_face₃ (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b)) :
    (cube π).comp (face₃ m) = (face₃ m').comp (fourth π) :=
  hom_ext₄ fun a b c d => by
    rw [CoalgHom.coe_comp, Function.comp_apply, CoalgHom.coe_comp, Function.comp_apply, face₃_tmul,
      fourth_tmul, face₃_tmul, cube_tmul, h]

theorem cocycle_pullback (φ : (Functional R (K ⊗[R] (K ⊗[R] K)))ˣ)
    (h : ∀ a b, π (m (a ⊗ₜ b)) = m' (π a ⊗ₜ π b))
    (hφ : pullUnits (face₀ R K) φ * pullUnits (face₂ m') φ * pullUnits (face₄ R K) φ =
      pullUnits (face₃ m') φ * pullUnits (face₁ m') φ) :
    pullUnits (face₀ R H) (pullUnits (cube π) φ) * pullUnits (face₂ m) (pullUnits (cube π) φ) *
        pullUnits (face₄ R H) (pullUnits (cube π) φ) =
      pullUnits (face₃ m) (pullUnits (cube π) φ) * pullUnits (face₁ m) (pullUnits (cube π) φ) := by
  rw [← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp, ← pullUnits_comp,
    cube_face₀, cube_face₄, cube_face₁ π h, cube_face₂ π h, cube_face₃ π h, pullUnits_comp,
    pullUnits_comp, pullUnits_comp, pullUnits_comp, pullUnits_comp, ← map_mul, ← map_mul, hφ,
    map_mul]

end Pullback

section GroupLike

variable {R C D : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D]

/-- `x` is group-like: `Δ x = x ⊗ x` and `ε x = 1`. -/
def GroupLike (R : Type*) {C : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (x : C) : Prop := comul (R := R) x = x ⊗ₜ x ∧ counit (R := R) x = 1

theorem GroupLike.tmul {x : C} {y : D} (hx : GroupLike R x) (hy : GroupLike R y) :
    GroupLike R (x ⊗ₜ[R] y) := by
  constructor
  · rw [TensorProduct.comul_tmul, hx.1, hy.1]; rfl
  · rw [TensorProduct.counit_tmul, hx.2, hy.2, smul_eq_mul, _root_.mul_one]

theorem GroupLike.actR {x : C} (hx : GroupLike R x) (u : Functional R C) :
    actR u x = u x • x := by rw [actR_apply, hx.1]; rfl

theorem GroupLike.actL {x : C} (hx : GroupLike R x) (u : Functional R C) :
    actL u x = u x • x := by rw [actL_apply, hx.1]; rfl

theorem GroupLike.mul_apply {x : C} (hx : GroupLike R x) (u v : Functional R C) :
    (u * v) x = u x * v x := by
  rw [mul_eq_actR, hx.actR, map_smul, smul_eq_mul, mul_comm]

end GroupLike

section GroupAlgebra

variable {R G : Type*} [CommRing R] [Monoid G]

/-- The basis element of `R[G]`. -/
noncomputable def δ (R : Type*) {G : Type*} [CommRing R] (g : G) : MonoidAlgebra R G :=
  MonoidAlgebra.single g 1

omit [Monoid G] in
theorem groupLike_δ (g : G) : GroupLike R (δ R g) := by
  constructor
  · rw [δ, MonoidAlgebra.comul_single]; simp
  · rw [δ, MonoidAlgebra.counit_single]; simp

omit [Monoid G] in
theorem δ_ext {M : Type*} [AddCommGroup M] [Module R M] {f f' : MonoidAlgebra R G →ₗ[R] M}
    (h : ∀ g, f (δ R g) = f' (δ R g)) : f = f' := by
  have h1 : f ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap =
      f' ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap :=
    Finsupp.lhom_ext' fun g => LinearMap.ext_ring (h g)
  exact LinearMap.ext fun x => LinearMap.congr_fun h1 x.coeff

omit [Monoid G] in
theorem δ_ext₂ {M V : Type*} [AddCommGroup M] [Module R M] [AddCommGroup V] [Module R V]
    {f f' : MonoidAlgebra R G ⊗[R] V →ₗ[R] M}
    (h : ∀ g v, f (δ R g ⊗ₜ v) = f' (δ R g ⊗ₜ v)) : f = f' :=
  TensorProduct.ext (δ_ext fun g => LinearMap.ext (h g))

omit [Monoid G] in
theorem δ_ext_right {M V : Type*} [AddCommGroup M] [Module R M] [AddCommGroup V] [Module R V]
    {f f' : MonoidAlgebra R G ⊗[R] V →ₗ[R] M}
    (h : ∀ g, f ∘ₗ TensorProduct.mk R _ V (δ R g) = f' ∘ₗ TensorProduct.mk R _ V (δ R g)) : f = f' :=
  δ_ext₂ fun g => LinearMap.congr_fun (h g)

/-- The product of `R[G]`, as a coalgebra map. -/
noncomputable def groupMul (R G : Type*) [CommRing R] [Monoid G] :
    MonoidAlgebra R G ⊗[R] MonoidAlgebra R G →ₗc[R] MonoidAlgebra R G :=
  have h : ∀ g h : G, LinearMap.mul' R (MonoidAlgebra R G) (δ R g ⊗ₜ δ R h) = δ R (g * h) :=
    fun g h => by simp [δ, MonoidAlgebra.single_mul_single]
  { LinearMap.mul' R (MonoidAlgebra R G) with
    counit_comp := δ_ext_right fun g => δ_ext fun k => by
      change counit (R := R) (LinearMap.mul' R (MonoidAlgebra R G) (δ R g ⊗ₜ δ R k)) =
        counit (R := R) (δ R g ⊗ₜ[R] δ R k)
      rw [h, (groupLike_δ _).2, ((groupLike_δ g).tmul (groupLike_δ k)).2]
    map_comp_comul := δ_ext_right fun g => δ_ext fun k => by
      change TensorProduct.map _ _ (comul (δ R g ⊗ₜ[R] δ R k)) =
        comul (LinearMap.mul' R (MonoidAlgebra R G) (δ R g ⊗ₜ δ R k))
      rw [h, (groupLike_δ _).1, ((groupLike_δ g).tmul (groupLike_δ k)).1, TensorProduct.map_tmul]
      exact congrArg₂ _ (h g k) (h g k) }

@[simp] theorem groupMul_δ (g h : G) : groupMul R G (δ R g ⊗ₜ δ R h) = δ R (g * h) := by
  change LinearMap.mul' R (MonoidAlgebra R G) (δ R g ⊗ₜ δ R h) = _
  simp [δ, MonoidAlgebra.single_mul_single]

/-- The linear extension of a function on `G` to `R[G]`. -/
noncomputable def linExt {M : Type*} [AddCommGroup M] [Module R M] (F : G → M) :
    MonoidAlgebra R G →ₗ[R] M :=
  Finsupp.linearCombination R F ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

/-- The trilinear extension of a function on `G × G × G`. -/
noncomputable def functional₃ (f : G → G → G → R) :
    Functional R (MonoidAlgebra R G ⊗[R] (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G)) :=
  Convolution.of (TensorProduct.lift (linExt fun g =>
    TensorProduct.lift (linExt fun h => linExt (f g h))))

/-- The bilinear extension of a function on `G × G`. -/
noncomputable def functional₂ (f : G → G → R) :
    Functional R (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G) :=
  Convolution.of (TensorProduct.lift (linExt fun g =>
    linExt (f g)))

omit [Monoid G] in
theorem linearCombination_δ {M : Type*} [AddCommGroup M] [Module R M] (F : G → M) (g : G) :
    linExt F (δ R g) = F g :=
  (Finsupp.linearCombination_single R 1 g).trans (one_smul R _)

omit [Monoid G] in
@[simp] theorem functional₃_δ (f : G → G → G → R) (g h k : G) :
    functional₃ f (δ R g ⊗ₜ (δ R h ⊗ₜ δ R k)) = f g h k := by
  refine (LinearMap.congr_fun (linearCombination_δ (fun g => TensorProduct.lift
    (linExt fun h => linExt (f g h))) g) _).trans ?_
  exact (LinearMap.congr_fun (linearCombination_δ
    (fun h => linExt (f g h)) h) _).trans (linearCombination_δ _ k)

omit [Monoid G] in
@[simp] theorem functional₂_δ (f : G → G → R) (g h : G) :
    functional₂ f (δ R g ⊗ₜ δ R h) = f g h := by
  exact (LinearMap.congr_fun (linearCombination_δ
    (fun g => linExt (f g)) g) _).trans (linearCombination_δ _ h)

omit [Monoid G] in
theorem groupLike₂ (g h : G) : GroupLike R (δ R g ⊗ₜ[R] δ R h) := (groupLike_δ g).tmul (groupLike_δ h)

omit [Monoid G] in
theorem groupLike₃ (g h k : G) : GroupLike R (δ R g ⊗ₜ[R] (δ R h ⊗ₜ[R] δ R k)) :=
  (groupLike_δ g).tmul (groupLike₂ h k)

omit [Monoid G] in
theorem groupLike₄ (g h k l : G) :
    GroupLike R (δ R g ⊗ₜ[R] (δ R h ⊗ₜ[R] (δ R k ⊗ₜ[R] δ R l))) :=
  (groupLike_δ g).tmul (groupLike₃ h k l)

omit [Monoid G] in
theorem functional_ext₂ {u v : Functional R (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G)}
    (h : ∀ g h, u (δ R g ⊗ₜ δ R h) = v (δ R g ⊗ₜ δ R h)) : u = v :=
  δ_ext_right fun g => δ_ext (h g)

omit [Monoid G] in
theorem functional_ext₃
    {u v : Functional R (MonoidAlgebra R G ⊗[R] (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G))}
    (h : ∀ g h k, u (δ R g ⊗ₜ (δ R h ⊗ₜ δ R k)) = v (δ R g ⊗ₜ (δ R h ⊗ₜ δ R k))) : u = v :=
  δ_ext_right fun g => δ_ext_right fun k => δ_ext (h g k)

omit [Monoid G] in
theorem functional_ext₄ {u v : Functional R
      (MonoidAlgebra R G ⊗[R] (MonoidAlgebra R G ⊗[R] (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G)))}
    (h : ∀ g h k l, u (δ R g ⊗ₜ (δ R h ⊗ₜ (δ R k ⊗ₜ δ R l))) =
      v (δ R g ⊗ₜ (δ R h ⊗ₜ (δ R k ⊗ₜ δ R l)))) : u = v :=
  δ_ext_right fun g => δ_ext_right fun k => δ_ext_right fun l => δ_ext (h g k l)

/-- An invertible function on `G × G × G`, as an invertible functional. -/
noncomputable def units₃ (f : G → G → G → Rˣ) :
    (Functional R (MonoidAlgebra R G ⊗[R] (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G)))ˣ where
  val := functional₃ fun g h k => (f g h k : R)
  inv := functional₃ fun g h k => ((f g h k)⁻¹ : Rˣ)
  val_inv := functional_ext₃ fun g h k => by
    rw [(groupLike₃ g h k).mul_apply, functional₃_δ, functional₃_δ, Units.mul_inv]
    exact (groupLike₃ g h k).2.symm
  inv_val := functional_ext₃ fun g h k => by
    rw [(groupLike₃ g h k).mul_apply, functional₃_δ, functional₃_δ, Units.inv_mul]
    exact (groupLike₃ g h k).2.symm

/-- An invertible function on `G × G`, as an invertible functional. -/
noncomputable def units₂ (f : G → G → Rˣ) :
    (Functional R (MonoidAlgebra R G ⊗[R] MonoidAlgebra R G))ˣ where
  val := functional₂ fun g h => (f g h : R)
  inv := functional₂ fun g h => ((f g h)⁻¹ : Rˣ)
  val_inv := functional_ext₂ fun g h => by
    rw [(groupLike₂ g h).mul_apply, functional₂_δ, functional₂_δ, Units.mul_inv]
    exact (groupLike₂ g h).2.symm
  inv_val := functional_ext₂ fun g h => by
    rw [(groupLike₂ g h).mul_apply, functional₂_δ, functional₂_δ, Units.inv_mul]
    exact (groupLike₂ g h).2.symm

omit [Monoid G] in
@[simp] theorem units₃_δ (f : G → G → G → Rˣ) (g h k : G) :
    (units₃ f).1 (δ R g ⊗ₜ (δ R h ⊗ₜ δ R k)) = f g h k := functional₃_δ _ g h k

omit [Monoid G] in
@[simp] theorem units₂_δ (f : G → G → Rˣ) (g h : G) :
    (units₂ f).1 (δ R g ⊗ₜ δ R h) = f g h := functional₂_δ _ g h

/-- The dual quasi-bialgebra `(R[G], φ)` of a normalised 3-cocycle `φ` on `G`. -/
noncomputable def ofGroupCocycle (φ : UnitCocycle₃ G R) :
    DualQuasiBialgebra R (MonoidAlgebra R G) where
  mul := groupMul R G
  one := δ R 1
  counit_one := (groupLike_δ 1).2
  comul_one := (groupLike_δ 1).1
  one_mul a := _root_.one_mul a
  mul_one a := _root_.mul_one a
  φ := units₃ φ
  quasi_assoc := by
    refine LinearMap.congr_fun (f := (groupMul R G).toLinearMap ∘ₗ (right₃ (groupMul R G)).toLinearMap ∘ₗ
      actR (units₃ φ).1) (g := (groupMul R G).toLinearMap ∘ₗ (left₃ (groupMul R G)).toLinearMap ∘ₗ
        actL (units₃ φ).1) (δ_ext_right fun g => δ_ext_right fun h => δ_ext fun k => ?_)
    change groupMul R G (right₃ (groupMul R G) (actR (units₃ φ).1 (δ R g ⊗ₜ (δ R h ⊗ₜ δ R k)))) =
      groupMul R G (left₃ (groupMul R G) (actL (units₃ φ).1 (δ R g ⊗ₜ (δ R h ⊗ₜ δ R k))))
    rw [(groupLike₃ g h k).actR, (groupLike₃ g h k).actL, map_smul, map_smul, map_smul, map_smul,
      right₃_tmul, left₃_tmul, groupMul_δ, groupMul_δ, groupMul_δ, groupMul_δ, mul_assoc]
  cocycle := Units.ext <| functional_ext₄ fun g h k l => by
    have hg := groupLike₄ (R := R) g h k l
    rw [Units.val_mul, Units.val_mul, Units.val_mul, hg.mul_apply, hg.mul_apply, hg.mul_apply,
      coe_pullUnits, coe_pullUnits, coe_pullUnits, coe_pullUnits, coe_pullUnits, pull_apply, pull_apply, pull_apply, pull_apply,
      pull_apply, face₀_tmul, face₁_tmul, face₂_tmul, face₃_tmul, face₄_tmul, (groupLike_δ g).2,
      (groupLike_δ l).2, one_smul, one_smul, groupMul_δ, groupMul_δ, groupMul_δ, units₃_δ, units₃_δ,
      units₃_δ, units₃_δ, units₃_δ]
    exact_mod_cast congrArg Units.val (φ.pentagon g h k l)
  φ_one := by
    intro a b
    have h : (units₃ φ).1.lin ∘ₗ TensorProduct.map LinearMap.id (TensorProduct.mk R _ _ (δ R 1)) =
        (counit : MonoidAlgebra R G ⊗[R] MonoidAlgebra R G →ₗ[R] R) :=
      δ_ext_right fun g => δ_ext fun h => by
        change (units₃ φ).1 (δ R g ⊗ₜ (δ R 1 ⊗ₜ δ R h)) = counit (R := R) (δ R g ⊗ₜ[R] δ R h)
        rw [units₃_δ, φ.one_mid, (groupLike₂ g h).2, Units.val_one]
    refine (LinearMap.congr_fun h (a ⊗ₜ b)).trans ?_
    rw [TensorProduct.counit_tmul, smul_eq_mul, mul_comm]

end GroupAlgebra

section PullbackStructure

variable {R H K : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]
  [AddCommGroup K] [Module R K] [Coalgebra R K]

/-- The dual quasi-bialgebra structure on `H` with the cocycle pulled back along `π : H → K`. -/
noncomputable def pullback (Q : DualQuasiBialgebra R K) (π : H →ₗc[R] K) (m : H ⊗[R] H →ₗc[R] H)
    (e : H) (counit_e : counit (R := R) e = 1) (comul_e : comul (R := R) e = e ⊗ₜ e)
    (e_mul : ∀ a, m (e ⊗ₜ a) = a) (mul_e : ∀ a, m (a ⊗ₜ e) = a)
    (hπ : ∀ a b, π (m (a ⊗ₜ b)) = Q.mul (π a ⊗ₜ π b)) (hπ₁ : π e = Q.one)
    (hm : ∀ t, m (right₃ m (actR (pullUnits (cube π) Q.φ).1 t)) =
      m (left₃ m (actL (pullUnits (cube π) Q.φ).1 t))) : DualQuasiBialgebra R H where
  mul := m
  one := e
  counit_one := counit_e
  comul_one := comul_e
  one_mul := e_mul
  mul_one := mul_e
  φ := pullUnits (cube π) Q.φ
  quasi_assoc := hm
  cocycle := cocycle_pullback π Q.φ hπ Q.cocycle
  φ_one a b := by
    change Q.φ.1 (cube π _) = _
    rw [cube_tmul, hπ₁, Q.φ_one, CoalgHomClass.counit_comp_apply, CoalgHomClass.counit_comp_apply]

end PullbackStructure

end DualQuasiBialgebra
