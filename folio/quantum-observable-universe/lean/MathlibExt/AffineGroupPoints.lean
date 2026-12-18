import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.TensorProduct.Basic
import MathlibExt.HopfAntipodeAntimul

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# MathlibExt.AffineGroupPoints — the group of `S`-points of an affine group scheme

An affine group scheme over a commutative ring `R` is a commutative Hopf algebra `H` over `R`;
its functor of points sends a commutative `R`-algebra `S` to the set `H →ₐ[R] S` of algebra
maps. Mathlib has `HopfAlgebra` and the category `CommHopfAlgCat`-style objects but no group
structure on `H →ₐ[R] S`; this file supplies it (Demazure–Gabriel I §2 1.1; Waterhouse,
*Introduction to Affine Group Schemes*, §1.4).

* `Pts R H S`: the type `H →ₐ[R] S` carrying the group structure.
* `Pts.mul f g = (f · g) ∘ Δ`, i.e. `x ↦ Σ f(x₍₁₎) g(x₍₂₎)` (`mulHom`), with unit
  `η_S ∘ ε` and inverse `f ∘ antipode` (this needs `H` commutative, so that the antipode is an
  algebra map; `H` commutative is exactly "the scheme is affine and `S`-points are a group").
* `Pts.map φ`: functoriality in `S`, a monoid hom `Pts R H S →* Pts R H S'`, which is what
  makes `S ↦ Pts R H S` a functor `CommAlgCat R ⥤ Grp`.
* `diagonalizable`: for a commutative group `Γ`, the Hopf algebra `R[Γ]` (the diagonalizable
  group scheme `D(Γ)`) has `Pts R R[Γ] S ≃* (Γ →* Sˣ)`. For `Γ = ℤ` this is `𝔾_m(S) = Sˣ`.

Everything is sorry-free, over a general commutative ring, and contains no numerical input.

-- Ref: [waterhouse1979] §1.4 (functor of points of a Hopf algebra is a group-valued functor)
-/

namespace MathlibExt.AffineGroupPoints

open TensorProduct Coalgebra HopfAlgebra Bialgebra Algebra.TensorProduct

variable {R : Type*} [CommRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]
variable {S : Type*} [CommRing S] [Algebra R S]

/-- The convolution product of two `S`-points: `x ↦ Σ f(x₍₁₎) g(x₍₂₎)`. -/
noncomputable def mulHom (f g : H →ₐ[R] S) : H →ₐ[R] S :=
  (productMap f g).comp (comulAlgHom R H)

/-- The unit `S`-point: `x ↦ ε(x) · 1`. -/
noncomputable def oneHom : H →ₐ[R] S :=
  (Algebra.ofId R S).comp (counitAlgHom R H)

/-- The antipode as an algebra map, for a commutative Hopf algebra. -/
noncomputable def antipodeAlgHom : H →ₐ[R] H :=
  AlgHom.ofLinearMap (antipode R) (by simp)
    (fun a b => by
      rw [MathlibExt.HopfAntipodeAntimul.antipode_mul, mul_comm])

@[simp] lemma antipodeAlgHom_apply (a : H) : antipodeAlgHom (R := R) a = antipode R a := rfl

lemma mulHom_apply (f g : H →ₐ[R] S) (x : H) :
    mulHom f g x = productMap f g (comul (R := R) x) := rfl

lemma oneHom_apply (x : H) : (oneHom (R := R) (H := H) (S := S)) x = algebraMap R S (counit x) :=
  rfl

/-- Convolution as a linear map, in the shape needed for the group axioms. -/
noncomputable def convL (f g : H →ₗ[R] S) : H →ₗ[R] S :=
  LinearMap.mul' R S ∘ₗ TensorProduct.map f g ∘ₗ comul

lemma toLinearMap_mulHom (f g : H →ₐ[R] S) :
    (mulHom f g).toLinearMap = convL f.toLinearMap g.toLinearMap := by
  ext x
  simp only [AlgHom.toLinearMap_apply, mulHom_apply, convL, LinearMap.coe_comp,
    Function.comp_apply]
  generalize comul (R := R) x = y
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp
  | add y z hy hz => simp only [map_add, hy, hz]

section Conv

variable {C : Type*} [AddCommMonoid C] [Module R C] [Coalgebra R C]

noncomputable def convUnitL : C →ₗ[R] S := Algebra.linearMap R S ∘ₗ counit

theorem convL_unit_left (f : C →ₗ[R] S) : LinearMap.mul' R S ∘ₗ TensorProduct.map convUnitL f ∘ₗ
    comul = f := by
  ext x
  have h := LinearMap.congr_fun (rTensor_counit_comp_comul (R := R) (A := C)) x
  simp only [LinearMap.coe_comp, Function.comp_apply, TensorProduct.mk_apply] at h
  have key : ∀ y : C ⊗[R] C, LinearMap.mul' R S (TensorProduct.map convUnitL f y) =
      LinearMap.mul' R S (TensorProduct.map (Algebra.linearMap R S) f (counit.rTensor C y)) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [convUnitL]
    | add y z hy hz => simp only [map_add, hy, hz]
  simp only [LinearMap.coe_comp, Function.comp_apply]
  rw [key, h]
  simp

theorem convL_unit_right (f : C →ₗ[R] S) : LinearMap.mul' R S ∘ₗ TensorProduct.map f convUnitL ∘ₗ
    comul = f := by
  ext x
  have h := LinearMap.congr_fun (lTensor_counit_comp_comul (R := R) (A := C)) x
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.flip_apply,
    TensorProduct.mk_apply] at h
  have key : ∀ y : C ⊗[R] C, LinearMap.mul' R S (TensorProduct.map f convUnitL y) =
      LinearMap.mul' R S (TensorProduct.map f (Algebra.linearMap R S) (counit.lTensor C y)) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [convUnitL]
    | add y z hy hz => simp only [map_add, hy, hz]
  simp only [LinearMap.coe_comp, Function.comp_apply]
  rw [key, h]
  simp

end Conv

lemma toLinearMap_oneHom :
    (oneHom (R := R) (H := H) (S := S)).toLinearMap = convUnitL := rfl

set_option synthInstance.maxHeartbeats 200000 in
theorem mulHom_assoc (f g h : H →ₐ[R] S) :
    mulHom (mulHom f g) h = mulHom f (mulHom g h) := by
  apply AlgHom.toLinearMap_injective
  rw [toLinearMap_mulHom, toLinearMap_mulHom, toLinearMap_mulHom, toLinearMap_mulHom]
  ext x
  -- the two triple-product forms
  let Φ₁ : (H ⊗[R] H) ⊗[R] H →ₗ[R] S :=
    LinearMap.mul' R S ∘ₗ (LinearMap.mul' R S).rTensor S ∘ₗ
      TensorProduct.map (TensorProduct.map f.toLinearMap g.toLinearMap) h.toLinearMap
  let Φ₂ : H ⊗[R] (H ⊗[R] H) →ₗ[R] S :=
    LinearMap.mul' R S ∘ₗ (LinearMap.mul' R S).lTensor S ∘ₗ
      TensorProduct.map f.toLinearMap (TensorProduct.map g.toLinearMap h.toLinearMap)
  have h1 : ∀ y : H ⊗[R] H, LinearMap.mul' R S (TensorProduct.map
      (convL f.toLinearMap g.toLinearMap) h.toLinearMap y) = Φ₁ (comul.rTensor H y) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [Φ₁, convL]
    | add y z hy hz => simp only [map_add, hy, hz]
  have h2 : ∀ y : H ⊗[R] H, LinearMap.mul' R S (TensorProduct.map f.toLinearMap
      (convL g.toLinearMap h.toLinearMap) y) = Φ₂ (comul.lTensor H y) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp [Φ₂, convL]
    | add y z hy hz => simp only [map_add, hy, hz]
  have h3 : ∀ z : H ⊗[R] (H ⊗[R] H), Φ₁ ((TensorProduct.assoc R H H H).symm z) = Φ₂ z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul c yz =>
      induction yz using TensorProduct.induction_on with
      | zero => simp
      | tmul d e => simp [Φ₁, Φ₂, mul_assoc]
      | add y z hy hz => simp only [tmul_add, map_add, hy, hz]
    | add y z hy hz => simp only [map_add, hy, hz]
  change LinearMap.mul' R S (TensorProduct.map (convL f.toLinearMap g.toLinearMap)
      h.toLinearMap (comul x)) = LinearMap.mul' R S (TensorProduct.map f.toLinearMap
      (convL g.toLinearMap h.toLinearMap) (comul x))
  rw [h1, h2, ← coassoc_symm_apply, h3]

theorem oneHom_mul (f : H →ₐ[R] S) : mulHom oneHom f = f := by
  apply AlgHom.toLinearMap_injective
  rw [toLinearMap_mulHom, toLinearMap_oneHom]
  exact convL_unit_left f.toLinearMap

theorem mul_oneHom (f : H →ₐ[R] S) : mulHom f oneHom = f := by
  apply AlgHom.toLinearMap_injective
  rw [toLinearMap_mulHom, toLinearMap_oneHom]
  exact convL_unit_right f.toLinearMap

/-- The inverse of an `S`-point is its composite with the antipode. -/
theorem inv_mul (f : H →ₐ[R] S) : mulHom (f.comp antipodeAlgHom) f = oneHom := by
  ext x
  rw [mulHom_apply, oneHom_apply]
  have h := mul_antipode_rTensor_comul_apply (R := R) x
  have key : ∀ y : H ⊗[R] H, productMap (f.comp antipodeAlgHom) f y =
      f (LinearMap.mul' R H ((antipode R).rTensor H y)) := by
    intro y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => simp
    | add y z hy hz => simp only [map_add, hy, hz]
  rw [key, h]
  simp [Algebra.algebraMap_eq_smul_one]


variable (R H S) in
/-- The `S`-points of the affine group scheme `Spec H`, with the convolution group law. -/
def Pts : Type _ := H →ₐ[R] S

namespace Pts

/-- A point as an algebra map. -/
def toAlgHom (f : Pts R H S) : H →ₐ[R] S := f

noncomputable instance : Group (Pts R H S) where
  mul f g := mulHom f.toAlgHom g.toAlgHom
  one := oneHom
  inv f := f.toAlgHom.comp antipodeAlgHom
  mul_assoc := mulHom_assoc
  one_mul := oneHom_mul
  mul_one := mul_oneHom
  inv_mul_cancel := inv_mul

lemma mul_def (f g : Pts R H S) : f * g = (mulHom f.toAlgHom g.toAlgHom : Pts R H S) := rfl
lemma one_def : (1 : Pts R H S) = (oneHom : H →ₐ[R] S) := rfl
lemma inv_def (f : Pts R H S) :
    f⁻¹ = (f.toAlgHom.comp antipodeAlgHom : H →ₐ[R] S) := rfl

variable {S' : Type*} [CommRing S'] [Algebra R S']

lemma map_mulHom (φ : S →ₐ[R] S') (f g : H →ₐ[R] S) :
    φ.comp (mulHom f g) = mulHom (φ.comp f) (φ.comp g) := by
  ext x
  simp only [AlgHom.comp_apply, mulHom_apply]
  generalize comul (R := R) x = y
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp
  | add y z hy hz => simp only [map_add, hy, hz]

/-- Functoriality in `S`: base change of points along a ring map, a group homomorphism. -/
noncomputable def map (φ : S →ₐ[R] S') : Pts R H S →* Pts R H S' where
  toFun f := φ.comp f.toAlgHom
  map_one' := by
    show φ.comp oneHom = oneHom
    ext x; simp [oneHom_apply]
  map_mul' f g := map_mulHom φ f.toAlgHom g.toAlgHom

@[simp] lemma map_apply (φ : S →ₐ[R] S') (f : Pts R H S) (x : H) :
    (map φ f).toAlgHom x = φ (f.toAlgHom x) := rfl

lemma map_id (f : Pts R H S) : map (AlgHom.id R S) f = f := rfl

lemma map_comp {S'' : Type*} [CommRing S''] [Algebra R S''] (φ : S →ₐ[R] S')
    (ψ : S' →ₐ[R] S'') (f : Pts R H S) : map (ψ.comp φ) f = map ψ (map φ f) := rfl

end Pts

/-! ### The diagonalizable group scheme `D(Γ)` and `𝔾_m` -/

section Diagonalizable

variable (Γ : Type*) [CommGroup Γ]

/-- The point of `D(Γ) = Spec R[Γ]` over `S` attached to a character `χ : Γ → Sˣ`. -/
noncomputable def ofChar (χ : Γ →* Sˣ) : Pts R (MonoidAlgebra R Γ) S :=
  MonoidAlgebra.lift R Γ S ((Units.coeHom S).comp χ)

lemma ofChar_single (χ : Γ →* Sˣ) (g : Γ) :
    (ofChar (R := R) (S := S) Γ χ).toAlgHom (MonoidAlgebra.single g 1) = (χ g : S) := by
  simp [ofChar, Pts.toAlgHom, MonoidAlgebra.lift_single]

/-- A point of `D(Γ)` gives a character into the units. -/
noncomputable def toChar (f : Pts R (MonoidAlgebra R Γ) S) : Γ →* Sˣ :=
  MonoidHom.toHomUnits (f.toAlgHom.toMonoidHom.comp (MonoidAlgebra.of R Γ))

lemma coe_toChar (f : Pts R (MonoidAlgebra R Γ) S) (g : Γ) :
    (toChar Γ f g : S) = f.toAlgHom (MonoidAlgebra.single g 1) := rfl

lemma ofChar_toChar (f : Pts R (MonoidAlgebra R Γ) S) : ofChar (R := R) Γ (toChar Γ f) = f := by
  apply MonoidAlgebra.algHom_ext
  intro g
  exact (ofChar_single Γ (toChar Γ f) g).trans (coe_toChar Γ f g)

lemma toChar_ofChar (χ : Γ →* Sˣ) : toChar (R := R) Γ (ofChar Γ χ) = χ := by
  ext g
  rw [coe_toChar, ofChar_single]

lemma ofChar_mul (χ₁ χ₂ : Γ →* Sˣ) :
    ofChar (R := R) Γ (χ₁ * χ₂) = ofChar Γ χ₁ * ofChar Γ χ₂ := by
  apply MonoidAlgebra.algHom_ext
  intro g
  refine (ofChar_single Γ _ g).trans ?_
  show _ = (mulHom (ofChar (R := R) Γ χ₁).toAlgHom (ofChar Γ χ₂).toAlgHom)
    (MonoidAlgebra.single g 1)
  rw [mulHom_apply]
  simp [MonoidAlgebra.comul_single, ofChar_single]

/-- **The functor of points of the diagonalizable group scheme `D(Γ)`**:
`D(Γ)(S) ≃* Hom(Γ, Sˣ)`, naturally in `S` (Demazure–Gabriel II §1 2.1; Waterhouse §2.2). -/
noncomputable def diagonalizable :
    (Γ →* Sˣ) ≃* Pts R (MonoidAlgebra R Γ) S where
  toFun := ofChar Γ
  invFun := toChar Γ
  left_inv := toChar_ofChar Γ
  right_inv := ofChar_toChar Γ
  map_mul' := ofChar_mul Γ


/-- Units of a commutative ring are characters of `ℤ`: `u ↦ (n ↦ uⁿ)`, multiplicatively. -/
noncomputable def unitsToChar : Sˣ ≃* (Multiplicative ℤ →* Sˣ) :=
  { zpowersHom Sˣ with
    map_mul' := fun a b => by
      ext
      simp [zpowersHom] }

/-- **`𝔾_m(S) ≃* Sˣ`**: the multiplicative group `𝔾_m = D(ℤ)` has `S`-points the units of `S`,
with the convolution product corresponding to multiplication of units. -/
noncomputable def gm : Sˣ ≃* Pts R (MonoidAlgebra R (Multiplicative ℤ)) S :=
  unitsToChar.trans (diagonalizable (R := R) (S := S) (Multiplicative ℤ))

end Diagonalizable

end MathlibExt.AffineGroupPoints

