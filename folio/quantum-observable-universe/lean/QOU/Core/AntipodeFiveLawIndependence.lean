import QOU.Core.Z2Witness
import Mathlib.RingTheory.OrzechProperty

/-!
# Which of the five antipode laws are independent? (bean `qou-k4zx`, point 1)

`QOU.FrobeniusHopfData` asserts five laws on the antipode `S`
(`def:frobenius-hopf-aether`, axiom 2, after `S² = id` was dropped on 2026-12-05):

1. `antipode_anti_mul`       `S(ab) = S(b) S(a)`
2. `antipode_anti_comul`     `Δ(S x) = S(x₂) ⊗ S(x₁)`
3. `antipode_unit`           `S(1) = 1`
4. `antipode_counit`         `ε ∘ S = ε`
5. `antipode_frobeniusForm`  `λ ∘ S = λ`

The bean asks, for each law, whether it follows from the other four together
with the remaining (non-antipode) laws of the structure.

## Result

* **Law 5 is independent.**  `formCountermodel` is a structure in the braided
  category `FreeFinModuleCat R` satisfying every law of `FrobeniusHopfData`
  except law 5: `A = R²` with the pointwise product, the group-like coproduct
  `Δ(eᵢ) = eᵢ ⊗ eᵢ`, counit `ε(x, y) = x + y`, antipode the swap, and the
  Frobenius form `λ(x, y) = x − y` with copairing `e₀ ⊗ e₀ − e₁ ⊗ e₁`.
  The swap preserves `ε` and not `λ` as soon as `2 ≠ 0` in `R`
  (`formCountermodel_not_formLaw`, `formLaw_not_derivable`).  The point is that
  `λ` and `ε` are separate fields tied by no law, so a model with `λ ≠ ε`
  separates their invariance.

* **Law 3 has no countermodel among finite modules.**
  `unit_of_antiMul_of_invariant`: in an algebra over a commutative ring that is
  finite as a module, an anti-multiplicative `S` that preserves a form `φ` with a
  copairing is bijective and fixes `1`.  The snake identities make `λ` such a form, so laws
  1 and 5 together already force law 3; with `φ = ε` (non-degenerate because
  `ε` is the counit of a Frobenius coalgebra) laws 1 and 4 force it too.

The remaining three laws (1, 2, 4) are also derivable over a field from two of
the others, by arguments recorded in
`docs/audits/2026-12-19-antipode-five-law-independence.md`: laws 1 and 4 force
law 2 (uniqueness of the copairing of `ε`), and by duality laws 2 and 3 force
laws 1 and 4.  Those three derivations are **not** formalised here; they are
tracked in bean `qou-k4zx`.

**Scope.**  The derivations use a finiteness step (a surjective endomorphism of
a finite module over a commutative ring is injective).  In a general braided
rigid category that step has no analogue, so whether laws 1-4 are independent
*categorically* is not settled by this file: no countermodel is known, and none
is claimed.

Pure algebra: no empirical value, no analytic input.

## References

- [kock2004] J. Kock, *Frobenius Algebras and 2D TQFTs*, CUP 2004, §2.3.
- [kassel1995] C. Kassel, *Quantum Groups*, Springer 1995, Ch. III.
-/

open CategoryTheory MonoidalCategory TensorProduct Module

universe u v w

namespace QOU.AntipodeFiveLaw

/-- **`FrobeniusHopfData` without its five antipode laws.**  Every field and
    every non-antipode law of `QOU.FrobeniusHopfData`, copied verbatim; the
    antipode is still present as data.  `toFrobeniusHopfData` shows that adding
    the five laws gives back exactly `FrobeniusHopfData`. -/
structure FrobeniusHopfBase (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] where
  obj : C
  mul : (obj ⊗ obj) ⟶ obj
  unit : (𝟙_ C) ⟶ obj
  comul : obj ⟶ (obj ⊗ obj)
  counit : obj ⟶ (𝟙_ C)
  antipode : obj ⟶ obj
  frobeniusForm : obj ⟶ (𝟙_ C)
  coevaluation : (𝟙_ C) ⟶ (obj ⊗ obj)
  pairing_snake_left :
    (ρ_ obj).inv ≫ (obj ◁ coevaluation) ≫ (α_ obj obj obj).inv ≫
      ((mul ≫ frobeniusForm) ▷ obj) ≫ (λ_ obj).hom = 𝟙 obj
  pairing_snake_right :
    (λ_ obj).inv ≫ (coevaluation ▷ obj) ≫ (α_ obj obj obj).hom ≫
      (obj ◁ (mul ≫ frobeniusForm)) ≫ (ρ_ obj).hom = 𝟙 obj
  frobenius_relation :
    mul ≫ comul = (comul ▷ obj) ≫ (α_ obj obj obj).hom ≫ (obj ◁ mul)
  one_mul : unit ▷ obj ≫ mul = (λ_ obj).hom
  mul_one : obj ◁ unit ≫ mul = (ρ_ obj).hom
  mul_assoc : (mul ▷ obj) ≫ mul = (α_ obj obj obj).hom ≫ (obj ◁ mul) ≫ mul
  counit_comul : comul ≫ counit ▷ obj = (λ_ obj).inv
  comul_counit : comul ≫ obj ◁ counit = (ρ_ obj).inv
  comul_assoc :
    comul ≫ obj ◁ comul = comul ≫ (comul ▷ obj) ≫ (α_ obj obj obj).hom

namespace FrobeniusHopfBase

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  (B : FrobeniusHopfBase C)

/-- Law 1: `S` reverses multiplication. -/
def AntiMul : Prop :=
  B.mul ≫ B.antipode = (B.antipode ⊗ₘ B.antipode) ≫ (β_ B.obj B.obj).hom ≫ B.mul
/-- Law 2: `S` reverses comultiplication. -/
def AntiComul : Prop :=
  B.antipode ≫ B.comul = B.comul ≫ (β_ B.obj B.obj).hom ≫ (B.antipode ⊗ₘ B.antipode)
/-- Law 3: `S` fixes the unit. -/
def UnitLaw : Prop := B.unit ≫ B.antipode = B.unit
/-- Law 4: `S` preserves the counit. -/
def CounitLaw : Prop := B.antipode ≫ B.counit = B.counit
/-- Law 5: `S` preserves the Frobenius form. -/
def FormLaw : Prop := B.antipode ≫ B.frobeniusForm = B.frobeniusForm

/-- Adding the five laws to a `FrobeniusHopfBase` gives a `FrobeniusHopfData`
    with the same data. -/
def toFrobeniusHopfData (h1 : B.AntiMul) (h2 : B.AntiComul) (h3 : B.UnitLaw)
    (h4 : B.CounitLaw) (h5 : B.FormLaw) : QOU.FrobeniusHopfData C :=
  { obj := B.obj, mul := B.mul, unit := B.unit, comul := B.comul, counit := B.counit,
    antipode := B.antipode, frobeniusForm := B.frobeniusForm,
    coevaluation := B.coevaluation,
    pairing_snake_left := B.pairing_snake_left,
    pairing_snake_right := B.pairing_snake_right,
    frobenius_relation := B.frobenius_relation,
    one_mul := B.one_mul, mul_one := B.mul_one, mul_assoc := B.mul_assoc,
    counit_comul := B.counit_comul, comul_counit := B.comul_counit,
    comul_assoc := B.comul_assoc,
    antipode_anti_mul := h1, antipode_anti_comul := h2, antipode_unit := h3,
    antipode_counit := h4, antipode_frobeniusForm := h5 }

end FrobeniusHopfBase

/-- Every `FrobeniusHopfData` forgets to a `FrobeniusHopfBase` satisfying all
    five laws. -/
def ofFrobeniusHopfData {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [BraidedCategory C] (F : QOU.FrobeniusHopfData C) : FrobeniusHopfBase C :=
  { obj := F.obj, mul := F.mul, unit := F.unit, comul := F.comul, counit := F.counit,
    antipode := F.antipode, frobeniusForm := F.frobeniusForm,
    coevaluation := F.coevaluation,
    pairing_snake_left := F.pairing_snake_left,
    pairing_snake_right := F.pairing_snake_right,
    frobenius_relation := F.frobenius_relation,
    one_mul := F.one_mul, mul_one := F.mul_one, mul_assoc := F.mul_assoc,
    counit_comul := F.counit_comul, comul_counit := F.comul_counit,
    comul_assoc := F.comul_assoc }

/-! ## Law 5 is independent: the countermodel -/

section countermodel

open QOU.FreeFin QOU.Z2Witness

variable (R : Type w) [CommRing R]

/-- The Frobenius form `λ(x, y) = x − y`, which differs from the counit
    `ε(x, y) = x + y`. -/
def lamL : F2 R →ₗ[R] R where
  toFun x := x 0 - x 1
  map_add' x y := by simp only [Pi.add_apply]; ring
  map_smul' r x := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- The copairing of `λ`: `1 ↦ e₀ ⊗ e₀ − e₁ ⊗ e₁`. -/
def coevLamL : R →ₗ[R] F2 R ⊗[R] F2 R :=
  LinearMap.toSpanSingleton R _ (e 0 ⊗ₜ[R] e 0 - e 1 ⊗ₜ[R] e 1)

@[simp] lemma lamL_apply (x : F2 R) : lamL R x = x 0 - x 1 := rfl
@[simp] lemma coevLamL_apply (r : R) :
    coevLamL R r = r • (e 0 ⊗ₜ[R] e 0 - e 1 ⊗ₜ[R] e 1) := rfl

set_option synthInstance.maxHeartbeats 200000 in
lemma snake_left_lam :
    (TensorProduct.lid R (F2 R)).toLinearMap ∘ₗ (lamL R ∘ₗ mulL).rTensor (F2 R) ∘ₗ
      (TensorProduct.assoc R (F2 R) (F2 R) (F2 R)).symm.toLinearMap ∘ₗ
      (coevLamL R).lTensor (F2 R) ∘ₗ
      (TensorProduct.rid R (F2 R)).symm.toLinearMap = LinearMap.id := by
  apply LinearMap.ext; intro x
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe, rid_symm_apply,
    LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, coevLamL_apply,
    tmul_sub, sub_tmul, map_sub, assoc_symm_tmul,
    mulL_apply, lamL_apply, lid_tmul, LinearMap.id_apply, one_smul]
  ext i; fin_cases i <;> simp

set_option synthInstance.maxHeartbeats 200000 in
lemma snake_right_lam :
    (TensorProduct.rid R (F2 R)).toLinearMap ∘ₗ (lamL R ∘ₗ mulL).lTensor (F2 R) ∘ₗ
      (TensorProduct.assoc R (F2 R) (F2 R) (F2 R)).toLinearMap ∘ₗ
      (coevLamL R).rTensor (F2 R) ∘ₗ
      (TensorProduct.lid R (F2 R)).symm.toLinearMap = LinearMap.id := by
  apply LinearMap.ext; intro x
  simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe, lid_symm_apply,
    LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, coevLamL_apply,
    tmul_sub, sub_tmul, map_sub, assoc_tmul,
    mulL_apply, lamL_apply, rid_tmul, LinearMap.id_apply, one_smul]
  ext i; fin_cases i <;> simp

/-- `λ ∘ swap ≠ λ` once `2 ≠ 0`: `λ(swap e₀) = λ(e₁) = −1` and `λ(e₀) = 1`. -/
lemma lam_swap_ne (h2 : (2 : R) ≠ 0) : lamL R ∘ₗ swapL ≠ lamL R := by
  intro h
  have h0 := LinearMap.congr_fun h (e 0)
  simp only [LinearMap.coe_comp, Function.comp_apply, swap_e0, lamL_apply, e00, e01, e10,
    e11] at h0
  apply h2
  linear_combination -h0

/-- The object `R²` of `FreeFinModuleCat R`. -/
abbrev objF : FreeFinModuleCat R := ff (R := R) (F2 R)

macro "ff_reduce" : tactic => `(tactic| (
  simp only [assoc_hom_eq, assoc_inv_eq, leftUnitor_hom_eq, leftUnitor_inv_eq,
    rightUnitor_hom_eq, rightUnitor_inv_eq, braiding_hom_eq, id_eq, fh_comp, fh_tensorHom,
    fh_whiskerLeft, fh_whiskerRight]
  apply fh_inj))

/-- **The countermodel for law 5.**  All non-antipode laws of
    `FrobeniusHopfData` hold, and so do laws 1-4 (below); law 5 fails. -/
noncomputable def formCountermodel : FrobeniusHopfBase (FreeFinModuleCat R) where
  obj := objF R
  mul := fh (X := objF R ⊗ objF R) (Y := objF R) mulL
  unit := fh (X := 𝟙_ (FreeFinModuleCat R)) (Y := objF R) unitL
  comul := fh (X := objF R) (Y := objF R ⊗ objF R) comulL
  counit := fh (X := objF R) (Y := 𝟙_ (FreeFinModuleCat R)) counitL
  antipode := fh (X := objF R) (Y := objF R) swapL
  frobeniusForm := fh (X := objF R) (Y := 𝟙_ (FreeFinModuleCat R)) (lamL R)
  coevaluation := fh (X := 𝟙_ (FreeFinModuleCat R)) (Y := objF R ⊗ objF R) (coevLamL R)
  pairing_snake_left := by ff_reduce; exact snake_left_lam R
  pairing_snake_right := by ff_reduce; exact snake_right_lam R
  frobenius_relation := by ff_reduce; exact frob_lin R
  one_mul := by ff_reduce; exact one_mul_lin R
  mul_one := by ff_reduce; exact mul_one_lin R
  mul_assoc := by ff_reduce; exact mul_assoc_lin R
  counit_comul := by ff_reduce; exact counit_comul_lin R
  comul_counit := by ff_reduce; exact comul_counit_lin R
  comul_assoc := by ff_reduce; exact comul_assoc_lin R

theorem formCountermodel_antiMul : (formCountermodel R).AntiMul := by
  unfold FrobeniusHopfBase.AntiMul formCountermodel; ff_reduce; exact anti_mul_lin R

theorem formCountermodel_antiComul : (formCountermodel R).AntiComul := by
  unfold FrobeniusHopfBase.AntiComul formCountermodel; ff_reduce; exact anti_comul_lin R

theorem formCountermodel_unitLaw : (formCountermodel R).UnitLaw := by
  unfold FrobeniusHopfBase.UnitLaw formCountermodel; ff_reduce; exact anti_unit_lin R

theorem formCountermodel_counitLaw : (formCountermodel R).CounitLaw := by
  unfold FrobeniusHopfBase.CounitLaw formCountermodel; ff_reduce; exact anti_counit_lin R

theorem formCountermodel_not_formLaw (h2 : (2 : R) ≠ 0) :
    ¬ (formCountermodel R).FormLaw := by
  unfold FrobeniusHopfBase.FormLaw formCountermodel
  simp only [fh_comp]
  intro h
  apply lam_swap_ne R h2
  exact congrArg ModuleCat.Hom.hom h

/-- **Law 5 does not follow from laws 1-4 and the rest of the structure**,
    already in `FreeFinModuleCat ℤ`. -/
theorem formLaw_not_derivable :
    ¬ ∀ B : FrobeniusHopfBase (FreeFinModuleCat.{0} ℤ),
      B.AntiMul → B.AntiComul → B.UnitLaw → B.CounitLaw → B.FormLaw := fun h =>
  formCountermodel_not_formLaw ℤ (by norm_num)
    (h _ (formCountermodel_antiMul ℤ) (formCountermodel_antiComul ℤ)
      (formCountermodel_unitLaw ℤ) (formCountermodel_counitLaw ℤ))

end countermodel

/-! ## Law 3 has no countermodel among finite modules -/

section unitDerivation

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] [Module.Finite R A]

/-- **An anti-multiplicative map preserving a non-degenerate form is bijective
    and fixes `1`.**  Over a commutative ring, for an algebra that is finite as a
    module.  Non-degeneracy is given as a copairing `(u, v)`:
    `z = Σᵢ φ(z uᵢ) vᵢ` for every `z`, which is what the snake identities say
    elementwise.

    Left inverse: `φ(z uᵢ) = φ(S(z uᵢ)) = φ(S uᵢ · S z)`, so
    `L w = Σᵢ φ(S uᵢ · w) vᵢ` satisfies `L (S z) = z`.  Then `L` is surjective,
    hence injective (Orzech property of finite modules over a commutative
    ring), so `S` is surjective.  Finally `S y = S(y · 1) = S 1 · S y` for all
    `y`, and surjectivity gives `S 1 = 1`.

    Applied with `φ = λ` this derives law 3 from laws 1 and 5; with `φ = ε`, from
    laws 1 and 4. -/
theorem unit_of_antiMul_of_invariant (S : A →ₗ[R] A) (φ : A →ₗ[R] R)
    {n : ℕ} (u v : Fin n → A) (hcop : ∀ z : A, z = ∑ i, φ (z * u i) • v i)
    (hS : ∀ a b : A, S (a * b) = S b * S a) (hφ : ∀ a : A, φ (S a) = φ a) :
    Function.Bijective S ∧ S 1 = 1 := by
  let L : A →ₗ[R] A := ∑ i, (LinearMap.toSpanSingleton R A (v i)) ∘ₗ
    (φ ∘ₗ LinearMap.mulLeft R (S (u i)))
  have hL : ∀ z, L (S z) = z := by
    intro z
    conv_rhs => rw [hcop z]
    simp only [L, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.coe_comp,
      Function.comp_apply, LinearMap.mulLeft_apply, LinearMap.toSpanSingleton_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← hS, hφ]
  have hLsurj : Function.Surjective L := fun z => ⟨S z, hL z⟩
  have hLinj : Function.Injective L :=
    OrzechProperty.injective_of_surjective_endomorphism L hLsurj
  have hsurj : Function.Surjective S := fun w => ⟨L w, hLinj (hL (L w))⟩
  have hinj : Function.Injective S := fun a b h => by rw [← hL a, ← hL b, h]
  refine ⟨⟨hinj, hsurj⟩, ?_⟩
  obtain ⟨y, hy⟩ := hsurj 1
  have h := hS y 1
  rw [mul_one, hy, mul_one] at h
  exact h.symm

end unitDerivation

end QOU.AntipodeFiveLaw
