import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The coend of a fibre functor

Let `C` be a monoidal category and `F` a strong monoidal functor from `C` to finitely generated
projective modules over a commutative ring `R` (`FibreFunctor`). The coend `∫^X (F X)^* ⊗ F X` is
built here as the module spanned by the matrix coefficients `t_X(ψ, x)`, with bilinearity and the
relation `t_X(ψ ∘ F f, x) = t_Y(ψ, F f x)` (`Coend`), together with its universal property
(`lift`, `coend_ext`). It is a bialgebra:

* product `t_X(ψ, x) t_Y(φ, y) = t_{X ⊗ Y}(ψ ⊗ φ, x ⊗ y)` (`coeff_mul_coeff`),
* coproduct `Δ t_X(ψ, x) = Σ_i t_X(ψ, e_i) ⊗ t_X(e^i, x)` for a dual basis (`comul_coeff`),
* counit `ε t_X(ψ, x) = ψ(x)` (`counit_coeff`).

Reference: S. Majid, *Foundations of quantum group theory*, Chapter 9.
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory TensorProduct Module

universe w v u

/-- A strong monoidal functor from `C` to finitely generated projective `R`-modules, written out:
the fibres with a finite dual basis, the maps, and the comparison `F X ⊗ F Y ≃ F (X ⊗ Y)`. -/
structure FibreFunctor (R : Type w) [CommRing R] (C : Type u) [Category.{v} C]
    [MonoidalCategory C] where
  obj : C → Type w
  [grp : ∀ X, AddCommGroup (obj X)]
  [mod : ∀ X, Module R (obj X)]
  map : ∀ {X Y : C}, (X ⟶ Y) → obj X →ₗ[R] obj Y
  map_id : ∀ (X : C) (x : obj X), map (𝟙 X) x = x
  map_comp : ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (x : obj X), map (f ≫ g) x = map g (map f x)
  mu : ∀ X Y : C, obj X ⊗[R] obj Y ≃ₗ[R] obj (X ⊗ Y)
  unit : R ≃ₗ[R] obj (𝟙_ C)
  mu_nat : ∀ {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (x : obj X) (y : obj Y),
    map (f ⊗ₘ g) (mu X Y (x ⊗ₜ y)) = mu X' Y' (map f x ⊗ₜ map g y)
  assoc : ∀ (X Y Z : C) (x : obj X) (y : obj Y) (z : obj Z),
    map (α_ X Y Z).hom (mu _ _ (mu _ _ (x ⊗ₜ y) ⊗ₜ z)) = mu _ _ (x ⊗ₜ mu _ _ (y ⊗ₜ z))
  left_unit : ∀ (X : C) (x : obj X), map (λ_ X).hom (mu _ _ (unit 1 ⊗ₜ x)) = x
  right_unit : ∀ (X : C) (x : obj X), map (ρ_ X).hom (mu _ _ (x ⊗ₜ unit 1)) = x
  idx : C → Type
  [fin : ∀ X, Fintype (idx X)]
  e : ∀ X, idx X → obj X
  e' : ∀ X, idx X → Dual R (obj X)
  sum_e : ∀ (X : C) (x : obj X), ∑ i, e' X i x • e X i = x

attribute [instance] FibreFunctor.grp FibreFunctor.mod FibreFunctor.fin

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : FibreFunctor.{w, v, u} R C)

namespace FibreFunctor

theorem sum_e' (X : C) (ψ : Dual R (F.obj X)) : ∑ i, ψ (F.e X i) • F.e' X i = ψ := by
  refine LinearMap.ext fun x => ?_
  conv_rhs => rw [← F.sum_e X x]
  simp [mul_comm]

end FibreFunctor

/-! ## The coend as a module -/

/-- The matrix coefficients, as formal symbols. -/
abbrev Sym : Type max u w := Σ X : C, Dual R (F.obj X) × F.obj X

/-- The relations: bilinearity, and dinaturality `t(ψ ∘ F f, x) = t(ψ, F f x)`. -/
inductive Rel : (Sym F →₀ R) → Prop
  | add_left (X : C) (ψ φ : Dual R (F.obj X)) (x : F.obj X) :
      Rel (.single ⟨X, ψ + φ, x⟩ 1 - (.single ⟨X, ψ, x⟩ 1 + .single ⟨X, φ, x⟩ 1))
  | smul_left (X : C) (r : R) (ψ : Dual R (F.obj X)) (x : F.obj X) :
      Rel (.single ⟨X, r • ψ, x⟩ 1 - r • .single ⟨X, ψ, x⟩ 1)
  | add_right (X : C) (ψ : Dual R (F.obj X)) (x y : F.obj X) :
      Rel (.single ⟨X, ψ, x + y⟩ 1 - (.single ⟨X, ψ, x⟩ 1 + .single ⟨X, ψ, y⟩ 1))
  | smul_right (X : C) (r : R) (ψ : Dual R (F.obj X)) (x : F.obj X) :
      Rel (.single ⟨X, ψ, r • x⟩ 1 - r • .single ⟨X, ψ, x⟩ 1)
  | dinat {X Y : C} (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) (x : F.obj X) :
      Rel (.single ⟨X, ψ ∘ₗ F.map f, x⟩ 1 - .single ⟨Y, ψ, F.map f x⟩ 1)

/-- **The coend** `∫^X (F X)^* ⊗ F X`. -/
def Coend : Type max u w := (Sym F →₀ R) ⧸ Submodule.span R {a | Rel F a}

noncomputable instance : AddCommGroup (Coend F) := inferInstanceAs (AddCommGroup (_ ⧸ _))
noncomputable instance : Module R (Coend F) := inferInstanceAs (Module R (_ ⧸ _))

variable {F}

/-- The matrix coefficient `t_X(ψ, x)`, the image of `ψ ⊗ x` under the universal map of `X`. -/
noncomputable def coeff (X : C) : Dual R (F.obj X) →ₗ[R] F.obj X →ₗ[R] Coend F :=
  LinearMap.mk₂ R (fun ψ x => Submodule.Quotient.mk (.single ⟨X, ψ, x⟩ 1))
    (fun ψ φ x => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.add_left X ψ φ x)))
    (fun r ψ x => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.smul_left X r ψ x)))
    (fun ψ x y => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.add_right X ψ x y)))
    (fun r ψ x => (Submodule.Quotient.eq _).2 (Submodule.subset_span (.smul_right X r ψ x)))

theorem coeff_dinat {X Y : C} (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) (x : F.obj X) :
    coeff X (ψ ∘ₗ F.map f) x = coeff Y ψ (F.map f x) :=
  (Submodule.Quotient.eq _).2 (Submodule.subset_span (.dinat f ψ x))

variable {W : Type*} [AddCommGroup W] [Module R W]

/-- **Universal property, uniqueness.** -/
theorem coend_ext {f g : Coend F →ₗ[R] W} (h : ∀ X ψ x, f (coeff X ψ x) = g (coeff X ψ x)) :
    f = g := by
  refine Submodule.linearMap_qext _ (Finsupp.lhom_ext' fun s => LinearMap.ext_ring ?_)
  exact h s.1 s.2.1 s.2.2

/-- A dinatural family of bilinear maps. -/
def Dinatural (b : ∀ X, Dual R (F.obj X) →ₗ[R] F.obj X →ₗ[R] W) : Prop :=
  ∀ (X Y : C) (f : X ⟶ Y) (ψ : Dual R (F.obj Y)) (x : F.obj X),
    b X (ψ ∘ₗ F.map f) x = b Y ψ (F.map f x)

/-- **Universal property, existence.** -/
noncomputable def lift (b : ∀ X, Dual R (F.obj X) →ₗ[R] F.obj X →ₗ[R] W) (hb : Dinatural b) :
    Coend F →ₗ[R] W :=
  Submodule.liftQ _ (Finsupp.linearCombination R fun s : Sym F => b s.1 s.2.1 s.2.2) <| by
    rw [Submodule.span_le]
    intro a ha
    rw [SetLike.mem_coe, LinearMap.mem_ker]
    cases ha <;> simp [hb _ _ _ _ _]

@[simp] theorem lift_coeff (b : ∀ X, Dual R (F.obj X) →ₗ[R] F.obj X →ₗ[R] W) (hb : Dinatural b)
    (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) : lift b hb (coeff X ψ x) = b X ψ x := by
  change Finsupp.linearCombination R (fun s : Sym F => b s.1 s.2.1 s.2.2) (.single ⟨X, ψ, x⟩ 1) = _
  simp

theorem coend_ext₂ {W' : Type*} [AddCommGroup W'] [Module R W']
    {f g : Coend F →ₗ[R] Coend F →ₗ[R] W'}
    (h : ∀ X ψ x Y φ y, f (coeff X ψ x) (coeff Y φ y) = g (coeff X ψ x) (coeff Y φ y)) : f = g :=
  coend_ext fun X ψ x => coend_ext fun Y φ y => h X ψ x Y φ y

/-- Every element is a sum of matrix coefficients. -/
theorem coend_induction {p : Coend F → Prop} (h0 : p 0) (h : ∀ X ψ x, p (coeff X ψ x))
    (ha : ∀ a b, p a → p b → p (a + b)) (a : Coend F) : p a := by
  obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ a
  induction a using Finsupp.induction_linear with
  | zero => exact h0
  | add a b h1 h2 => exact ha _ _ h1 h2
  | single s r =>
    have h1 : (Submodule.Quotient.mk (.single s r) : Coend F) = coeff s.1 (r • s.2.1) s.2.2 := by
      rw [map_smul, LinearMap.smul_apply]
      change _ = r • Submodule.Quotient.mk (Finsupp.single s (1 : R))
      rw [← Submodule.Quotient.mk_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
    exact h1 ▸ h _ _ _

/-! ## The product -/

/-- `ψ ⊠ φ` on `F (X ⊗ Y)`. -/
noncomputable def dtens (X Y : C) :
    Dual R (F.obj X) →ₗ[R] Dual R (F.obj Y) →ₗ[R] Dual R (F.obj (X ⊗ Y)) :=
  LinearMap.mk₂ R (fun ψ φ => (LinearMap.mul' R R ∘ₗ TensorProduct.map ψ φ) ∘ₗ (F.mu X Y).symm.toLinearMap)
    (fun ψ ψ' φ => by simp only [TensorProduct.map_add_left, LinearMap.comp_add, LinearMap.add_comp])
    (fun r ψ φ => by simp only [TensorProduct.map_smul_left, LinearMap.comp_smul, LinearMap.smul_comp])
    (fun ψ φ φ' => by simp only [TensorProduct.map_add_right, LinearMap.comp_add, LinearMap.add_comp])
    (fun r ψ φ => by simp only [TensorProduct.map_smul_right, LinearMap.comp_smul, LinearMap.smul_comp])

@[simp] theorem dtens_mu (X Y : C) (ψ : Dual R (F.obj X)) (φ : Dual R (F.obj Y)) (x : F.obj X)
    (y : F.obj Y) : dtens X Y ψ φ (F.mu X Y (x ⊗ₜ y)) = ψ x * φ y := by
  simp [dtens]

/-- Two functionals on `F (X ⊗ Y)` that agree on the products are equal. -/
theorem dual_ext_mu {X Y : C} {M : Type*} [AddCommGroup M] [Module R M]
    {f g : F.obj (X ⊗ Y) →ₗ[R] M}
    (h : ∀ x y, f (F.mu X Y (x ⊗ₜ y)) = g (F.mu X Y (x ⊗ₜ y))) : f = g := by
  have h1 : f ∘ₗ (F.mu X Y).toLinearMap = g ∘ₗ (F.mu X Y).toLinearMap := TensorProduct.ext' h
  refine LinearMap.ext fun z => ?_
  simpa using LinearMap.congr_fun h1 ((F.mu X Y).symm z)

theorem dtens_map {X Y X' Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') (ψ : Dual R (F.obj X'))
    (φ : Dual R (F.obj Y')) :
    dtens X' Y' ψ φ ∘ₗ F.map (f ⊗ₘ g) = dtens X Y (ψ ∘ₗ F.map f) (φ ∘ₗ F.map g) :=
  dual_ext_mu fun x y => by simp [F.mu_nat]

/-- `mu` as a bilinear map. -/
noncomputable def mu₂ (X Y : C) : F.obj X →ₗ[R] F.obj Y →ₗ[R] F.obj (X ⊗ Y) :=
  (TensorProduct.mk R (F.obj X) (F.obj Y)).compr₂ (F.mu X Y).toLinearMap

@[simp] theorem mu₂_apply (X Y : C) (x : F.obj X) (y : F.obj Y) :
    mu₂ X Y x y = F.mu X Y (x ⊗ₜ y) := rfl

theorem comp_map_id {X : C} {M : Type*} [AddCommGroup M] [Module R M] (ψ : F.obj X →ₗ[R] M) :
    ψ ∘ₗ F.map (𝟙 X) = ψ := LinearMap.ext fun x => by simp [F.map_id]

/-- Left multiplication by a matrix coefficient. -/
noncomputable def mulCoeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) : Coend F →ₗ[R] Coend F :=
  lift (fun Y => LinearMap.mk₂ R (fun φ y => coeff (X ⊗ Y) (dtens X Y ψ φ) (mu₂ X Y x y))
      (fun _ _ _ => by simp only [map_add, LinearMap.add_apply])
      (fun _ _ _ => by simp only [map_smul, LinearMap.smul_apply])
      (fun _ _ _ => by simp only [map_add])
      (fun _ _ _ => by simp only [map_smul]))
    fun Y Y' f φ y => by
      change coeff _ (dtens X Y ψ (φ ∘ₗ F.map f)) (F.mu X Y (x ⊗ₜ y))
        = coeff _ (dtens X Y' ψ φ) (F.mu X Y' (x ⊗ₜ F.map f y))
      conv_lhs => rw [← comp_map_id ψ, ← dtens_map, coeff_dinat, F.mu_nat, F.map_id]

theorem mulCoeff_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) (Y : C)
    (φ : Dual R (F.obj Y)) (y : F.obj Y) :
    mulCoeff X ψ x (coeff Y φ y) = coeff (X ⊗ Y) (dtens X Y ψ φ) (F.mu X Y (x ⊗ₜ y)) :=
  lift_coeff _ _ Y φ y

/-- The product `t_X(ψ, x) t_Y(φ, y) = t_{X ⊗ Y}(ψ ⊗ φ, x ⊗ y)`. -/
noncomputable def mul : Coend F →ₗ[R] Coend F →ₗ[R] Coend F :=
  lift (fun X => LinearMap.mk₂ R (mulCoeff X)
      (fun _ _ _ => coend_ext fun _ _ _ => by
        simp only [mulCoeff_coeff, map_add, LinearMap.add_apply])
      (fun _ _ _ => coend_ext fun _ _ _ => by
        simp only [mulCoeff_coeff, map_smul, LinearMap.smul_apply])
      (fun _ _ _ => coend_ext fun _ _ _ => by
        simp only [mulCoeff_coeff, map_add, LinearMap.add_apply, TensorProduct.add_tmul])
      (fun _ _ _ => coend_ext fun _ _ _ => by
        simp only [mulCoeff_coeff, map_smul, LinearMap.smul_apply, ← TensorProduct.smul_tmul']))
    fun X X' f ψ x => coend_ext fun Y φ y => by
      change mulCoeff X (ψ ∘ₗ F.map f) x _ = mulCoeff X' ψ (F.map f x) _
      rw [mulCoeff_coeff, mulCoeff_coeff]
      conv_lhs => rw [← comp_map_id φ, ← dtens_map, coeff_dinat, F.mu_nat, F.map_id]

theorem mul_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) (Y : C)
    (φ : Dual R (F.obj Y)) (y : F.obj Y) :
    mul (coeff X ψ x) (coeff Y φ y) = coeff (X ⊗ Y) (dtens X Y ψ φ) (F.mu X Y (x ⊗ₜ y)) := by
  rw [mul, lift_coeff]
  exact mulCoeff_coeff X ψ x Y φ y

/-- The unit `t_𝟙(1, 1)`. -/
noncomputable def one : Coend F := coeff (𝟙_ C) F.unit.symm.toLinearMap (F.unit 1)

theorem mul_assoc' (a b c : Coend F) : mul (mul a b) c = mul a (mul b c) := by
  have h : (LinearMap.compr₂ mul mul : Coend F →ₗ[R] Coend F →ₗ[R] Coend F →ₗ[R] Coend F)
      = (LinearMap.llcomp R (Coend F) (Coend F) (Coend F) ∘ₗ mul).compl₂ mul := by
    refine coend_ext₂ fun X ψ x Y φ y => coend_ext fun Z χ z => ?_
    simp only [LinearMap.compr₂_apply, LinearMap.comp_apply, LinearMap.compl₂_apply,
      LinearMap.llcomp_apply, mul_coeff]
    rw [← F.assoc X Y Z, ← coeff_dinat]
    congr 2
    refine dual_ext_mu fun u z => ?_
    obtain ⟨u, rfl⟩ := (F.mu X Y).surjective u
    induction u with
    | zero => simp
    | add u v hu hv => simp only [map_add, TensorProduct.add_tmul, hu, hv]
    | tmul x y => simp [F.assoc, _root_.mul_assoc]
  exact LinearMap.congr_fun (LinearMap.congr_fun₂ h a b) c

theorem one_mul' (a : Coend F) : mul one a = a := by
  have h : mul one = (LinearMap.id : Coend F →ₗ[R] Coend F) := coend_ext fun X ψ x => by
    rw [one, mul_coeff, LinearMap.id_apply]
    conv_rhs => rw [← F.left_unit X x, ← coeff_dinat]
    congr 2
    refine dual_ext_mu fun u x => ?_
    obtain ⟨r, rfl⟩ := F.unit.surjective u
    have h1 : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
    simp only [LinearMap.comp_apply, dtens_mu, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply]
    rw [h1, ← TensorProduct.smul_tmul', map_smul, map_smul, map_smul, F.left_unit, smul_eq_mul]
  exact LinearMap.congr_fun h a

theorem mul_one' (a : Coend F) : mul a one = a := by
  have h : mul.flip one = (LinearMap.id : Coend F →ₗ[R] Coend F) := coend_ext fun X ψ x => by
    rw [LinearMap.flip_apply, one, mul_coeff, LinearMap.id_apply]
    conv_rhs => rw [← F.right_unit X x, ← coeff_dinat]
    congr 2
    refine dual_ext_mu fun x u => ?_
    obtain ⟨r, rfl⟩ := F.unit.surjective u
    have h1 : F.unit r = r • F.unit 1 := by rw [← map_smul, smul_eq_mul, mul_one]
    simp only [LinearMap.comp_apply, dtens_mu, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply]
    rw [h1, TensorProduct.tmul_smul, map_smul, map_smul, map_smul, F.right_unit, smul_eq_mul,
      mul_comm]
  exact LinearMap.congr_fun h a

noncomputable instance : Mul (Coend F) := ⟨fun a b => mul a b⟩
noncomputable instance : One (Coend F) := ⟨one⟩

theorem mul_def (a b : Coend F) : a * b = mul a b := rfl

noncomputable instance : Ring (Coend F) :=
  { (inferInstance : AddCommGroup (Coend F)) with
    mul := (· * ·)
    one := 1
    mul_assoc := mul_assoc'
    one_mul := one_mul'
    mul_one := mul_one'
    left_distrib := fun a b c => map_add (mul a) b c
    right_distrib := fun a b c => LinearMap.map_add₂ mul a b c
    zero_mul := fun a => LinearMap.map_zero₂ mul a
    mul_zero := fun a => map_zero (mul a) }

noncomputable instance : Algebra R (Coend F) :=
  Algebra.ofModule (fun r a b => LinearMap.map_smul₂ mul r a b) fun r a b => map_smul (mul a) r b

theorem coeff_mul_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) (Y : C)
    (φ : Dual R (F.obj Y)) (y : F.obj Y) :
    coeff X ψ x * coeff Y φ y = coeff (X ⊗ Y) (dtens X Y ψ φ) (F.mu X Y (x ⊗ₜ y)) :=
  mul_coeff X ψ x Y φ y

theorem one_eq : (1 : Coend F) = coeff (𝟙_ C) F.unit.symm.toLinearMap (F.unit 1) := rfl

/-! ## The coproduct -/

/-- The value of the coproduct on `t_X(ψ, x)` does not depend on the dual basis. -/
theorem sum_coeff_tmul_eq {X : C} {ι κ : Type*} [Fintype ι] [Fintype κ]
    (b : ι → F.obj X) (b' : ι → Dual R (F.obj X)) (hb : ∀ x, ∑ i, b' i x • b i = x)
    (c : κ → F.obj X) (c' : κ → Dual R (F.obj X)) (hc : ∀ x, ∑ i, c' i x • c i = x)
    (ψ : Dual R (F.obj X)) (x : F.obj X) :
    ∑ i, coeff X ψ (b i) ⊗ₜ[R] coeff X (b' i) x = ∑ k, coeff X ψ (c k) ⊗ₜ[R] coeff X (c' k) x := by
  have h1 : ∀ k, c' k = ∑ i, c' k (b i) • b' i := fun k => LinearMap.ext fun x => by
    conv_lhs => rw [← hb x]
    simp [mul_comm]
  have h2 : ∀ i, coeff X ψ (b i) ⊗ₜ[R] coeff X (b' i) x
      = ∑ k, c' k (b i) • (coeff X ψ (c k) ⊗ₜ[R] coeff X (b' i) x) := fun i => by
    conv_lhs => rw [← hc (b i)]
    simp only [map_sum, map_smul, TensorProduct.sum_tmul, TensorProduct.smul_tmul']
  have h3 : ∀ k, coeff X ψ (c k) ⊗ₜ[R] coeff X (c' k) x
      = ∑ i, c' k (b i) • (coeff X ψ (c k) ⊗ₜ[R] coeff X (b' i) x) := fun k => by
    conv_lhs => rw [h1 k]
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
      TensorProduct.tmul_sum, TensorProduct.tmul_smul]
  simp only [h2, h3]
  exact Finset.sum_comm

/-- The coproduct `Δ t_X(ψ, x) = Σ_i t_X(ψ, e_i) ⊗ t_X(e^i, x)`, as a linear map. -/
noncomputable def comulLin : Coend F →ₗ[R] Coend F ⊗[R] Coend F :=
  lift (fun X => LinearMap.mk₂ R
      (fun ψ x => ∑ i, coeff X ψ (F.e X i) ⊗ₜ[R] coeff X (F.e' X i) x)
      (fun _ _ _ => by simp only [map_add, LinearMap.add_apply, TensorProduct.add_tmul,
        Finset.sum_add_distrib])
      (fun _ _ _ => by simp only [map_smul, LinearMap.smul_apply, ← TensorProduct.smul_tmul',
        Finset.smul_sum])
      (fun _ _ _ => by simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib])
      (fun _ _ _ => by simp only [map_smul, TensorProduct.tmul_smul, Finset.smul_sum]))
    fun X Y f ψ x => by
      change ∑ i, coeff X (ψ ∘ₗ F.map f) (F.e X i) ⊗ₜ[R] coeff X (F.e' X i) x
        = ∑ j, coeff Y ψ (F.e Y j) ⊗ₜ[R] coeff Y (F.e' Y j) (F.map f x)
      have h1 : ∀ j, coeff Y (F.e' Y j) (F.map f x)
          = ∑ i, F.e' Y j (F.map f (F.e X i)) • coeff X (F.e' X i) x := fun j => by
        rw [← coeff_dinat, ← F.sum_e' X (F.e' Y j ∘ₗ F.map f)]
        simp
      have h2 : ∀ i, coeff X (ψ ∘ₗ F.map f) (F.e X i)
          = ∑ j, F.e' Y j (F.map f (F.e X i)) • coeff Y ψ (F.e Y j) := fun i => by
        rw [coeff_dinat]
        conv_lhs => rw [← F.sum_e Y (F.map f (F.e X i))]
        simp only [map_sum, map_smul]
      simp only [h1, h2, TensorProduct.sum_tmul, TensorProduct.tmul_sum, TensorProduct.tmul_smul,
        ← TensorProduct.smul_tmul']
      exact Finset.sum_comm

theorem comulLin_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    comulLin (coeff X ψ x) = ∑ i, coeff X ψ (F.e X i) ⊗ₜ[R] coeff X (F.e' X i) x := by
  rw [comulLin, lift_coeff]; rfl

/-- The counit `ε t_X(ψ, x) = ψ(x)`. -/
noncomputable def counitLin : Coend F →ₗ[R] R := lift (fun _ => LinearMap.id) fun _ _ _ _ _ => rfl

@[simp] theorem counitLin_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    counitLin (coeff X ψ x) = ψ x := by
  rw [counitLin, lift_coeff]; rfl

theorem counitLin_mul (a b : Coend F) : counitLin (a * b) = counitLin a * counitLin b := by
  have h : mul.compr₂ (counitLin (F := F)) = (LinearMap.mul R R).compl₁₂ counitLin counitLin :=
    coend_ext₂ fun X ψ x Y φ y => by simp [mul_coeff]
  exact LinearMap.congr_fun₂ h a b

theorem counitLin_one : counitLin (1 : Coend F) = 1 := by
  rw [one_eq, counitLin_coeff]; simp

theorem comulLin_one : comulLin (1 : Coend F) = 1 := by
  rw [one_eq, comulLin_coeff, sum_coeff_tmul_eq (F.e _) (F.e' _) (F.sum_e _)
    (fun _ : Unit => F.unit 1) (fun _ => F.unit.symm.toLinearMap) fun x => ?_]
  · simp [Algebra.TensorProduct.one_def, one_eq]
  · obtain ⟨r, rfl⟩ := F.unit.surjective x
    simp [← map_smul]

theorem comulLin_mul (a b : Coend F) : comulLin (a * b) = comulLin a * comulLin b := by
  have h : mul.compr₂ (comulLin (F := F))
      = (LinearMap.mul R (Coend F ⊗[R] Coend F)).compl₁₂ comulLin comulLin := by
    refine coend_ext₂ fun X ψ x Y φ y => ?_
    simp only [LinearMap.compr₂_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply', mul_coeff,
      comulLin_coeff]
    rw [sum_coeff_tmul_eq (F.e _) (F.e' _) (F.sum_e _)
      (fun p : F.idx X × F.idx Y => F.mu X Y (F.e X p.1 ⊗ₜ F.e Y p.2))
      (fun p => dtens X Y (F.e' X p.1) (F.e' Y p.2)) fun z => ?_]
    · simp only [Finset.sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul, coeff_mul_coeff,
        Fintype.sum_prod_type]
    · obtain ⟨z, rfl⟩ := (F.mu X Y).surjective z
      induction z with
      | zero => simp
      | add u v hu hv => simp only [map_add, add_smul, Finset.sum_add_distrib, hu, hv]
      | tmul x y =>
        simp only [dtens_mu, ← map_smul, ← map_sum]
        congr 1
        conv_rhs => rw [← F.sum_e X x, ← F.sum_e Y y]
        simp only [Fintype.sum_prod_type, TensorProduct.sum_tmul, TensorProduct.tmul_sum,
          TensorProduct.smul_tmul_smul]
        exact Finset.sum_comm
  exact LinearMap.congr_fun₂ h a b

noncomputable instance : Bialgebra R (Coend F) :=
  Bialgebra.ofAlgHom (AlgHom.ofLinearMap comulLin comulLin_one comulLin_mul)
    (AlgHom.ofLinearMap counitLin counitLin_one counitLin_mul)
    (by
      refine AlgHom.toLinearMap_injective (coend_ext fun X ψ x => ?_)
      simp only [AlgHom.toLinearMap_apply, AlgHom.comp_apply, AlgHom.ofLinearMap_apply,
        comulLin_coeff, map_sum, Algebra.TensorProduct.map_tmul, TensorProduct.sum_tmul,
        TensorProduct.tmul_sum, AlgHom.id_apply]
      exact Finset.sum_comm)
    (by
      refine AlgHom.toLinearMap_injective (coend_ext fun X ψ x => ?_)
      simp only [AlgHom.toLinearMap_apply, AlgHom.comp_apply, AlgHom.ofLinearMap_apply,
        comulLin_coeff, map_sum, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, counitLin_coeff]
      change _ = (1 : R) ⊗ₜ[R] coeff X ψ x
      conv_rhs => rw [← F.sum_e' X ψ]
      simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
        TensorProduct.tmul_sum, ← TensorProduct.smul_tmul, smul_eq_mul, mul_one])
    (by
      refine AlgHom.toLinearMap_injective (coend_ext fun X ψ x => ?_)
      simp only [AlgHom.toLinearMap_apply, AlgHom.comp_apply, AlgHom.ofLinearMap_apply,
        comulLin_coeff, map_sum, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, counitLin_coeff]
      change _ = coeff X ψ x ⊗ₜ[R] (1 : R)
      conv_rhs => rw [← F.sum_e X x]
      simp only [map_sum, map_smul, TensorProduct.sum_tmul, TensorProduct.smul_tmul, smul_eq_mul,
        mul_one])

theorem comul_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    Coalgebra.comul (R := R) (coeff X ψ x)
      = ∑ i, coeff X ψ (F.e X i) ⊗ₜ[R] coeff X (F.e' X i) x := comulLin_coeff X ψ x

theorem counit_coeff (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    Coalgebra.counit (R := R) (coeff X ψ x) = ψ x := counitLin_coeff X ψ x

end MathlibExt.FibreCoend
