import Mathlib.RingTheory.Bialgebra.Basic
import MathlibExt.HopfAntipodeAntimul

/-!
# Maps of bialgebras that preserve a generating comodule

`R` is a commutative ring. A `GeneratedBialgebra` is a bialgebra `A` over `R` with a right comodule `V`
whose coefficients generate `A` as an algebra. `V` is any `R`-module; no basis is chosen. A Hopf algebra
is a special case.

An algebra map `φ : A → B` *covers* an isomorphism `g : V_A ≃ V_B` when `ρ_B g = (g ⊗ φ) ρ_A`: it carries
the comodule `V_A` to a comodule isomorphic to `V_B`.

* `Covers.unique`: `φ` is determined by `g`.
* `Covers.comul`, `Covers.counit`: `φ` is a map of bialgebras.
* `Point`: a character of `A` with a convolution inverse, that is, an `R`-point of the automorphism group of
  the fibre functor. Over a Hopf algebra every character is one (`exists_point_ofHopfAlgebra`).
* `Point.conj`, `Point.covers_conj`: conjugation by a point `χ` is an algebra map, and it covers the action
  of `χ` on `V`.
* `covers_conj_iff`: for `φ` covering `g` and `φ'` covering `g'`, `φ'` is `φ` composed with the conjugation
  by `χ` exactly when `g' = c g χ` for a comodule automorphism `c`.
-/

set_option autoImplicit false

open TensorProduct

universe u v w

namespace MathlibExt.FundamentalComoduleMaps

/-- A bialgebra over `R` with a right comodule `V` whose coefficients generate it. -/
structure GeneratedBialgebra (R : Type u) [CommRing R] where
  /-- The bialgebra. -/
  A : Type v
  [ring : Ring A]
  [bialgebra : Bialgebra R A]
  /-- The comodule. -/
  V : Type w
  [addCommGroup : AddCommGroup V]
  [module : Module R V]
  /-- The coaction. -/
  ρ : V →ₗ[R] V ⊗[R] A
  coassoc : ∀ x, TensorProduct.assoc R V A A (ρ.rTensor A (ρ x)) =
    (Coalgebra.comul (R := R) (A := A)).lTensor V (ρ x)
  counit : ∀ x, (Coalgebra.counit (R := R) (A := A)).lTensor V (ρ x) = x ⊗ₜ 1
  generates : Algebra.adjoin R
    {a | ∃ (f : V →ₗ[R] R) (x : V), TensorProduct.lid R A (f.rTensor A (ρ x)) = a} = ⊤

namespace GeneratedBialgebra

attribute [instance] ring bialgebra addCommGroup module

variable {R : Type u} [CommRing R]

/-- Two algebra maps that agree on the coefficients of `V` are equal. -/
theorem algHom_ext (X : GeneratedBialgebra.{u, v, w} R) {B : Type*} [Semiring B] [Algebra R B]
    {φ ψ : X.A →ₐ[R] B}
    (h : ∀ x, φ.toLinearMap.lTensor X.V (X.ρ x) = ψ.toLinearMap.lTensor X.V (X.ρ x)) : φ = ψ := by
  refine AlgHom.ext_of_adjoin_eq_top X.generates ?_
  rintro _ ⟨f, x, rfl⟩
  have key : ∀ (θ : X.A →ₐ[R] B) (t : X.V ⊗[R] X.A), θ (TensorProduct.lid R X.A (f.rTensor X.A t)) =
      TensorProduct.lid R B (f.rTensor B (θ.toLinearMap.lTensor X.V t)) := by
    intro θ t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul x a => simp
    | add s t hs ht => simp only [map_add, hs, ht]
  rw [key, key, h]

/-- The action on `V` of a character. -/
noncomputable def act (X : GeneratedBialgebra.{u, v, w} R) (χ : X.A →ₐ[R] R) : X.V →ₗ[R] X.V :=
  (TensorProduct.rid R X.V).toLinearMap ∘ₗ χ.toLinearMap.lTensor X.V ∘ₗ X.ρ

/-- Right translation by a character: `a ↦ a₁ χ(a₂)`. -/
noncomputable def right (X : GeneratedBialgebra.{u, v, w} R) (χ : X.A →ₐ[R] R) : X.A →ₐ[R] X.A :=
  (Algebra.TensorProduct.rid R R X.A).toAlgHom.comp
    ((Algebra.TensorProduct.map (AlgHom.id R X.A) χ).comp (Bialgebra.comulAlgHom R X.A))

/-- Left translation by a character: `a ↦ χ(a₁) a₂`. -/
noncomputable def left (X : GeneratedBialgebra.{u, v, w} R) (χ : X.A →ₐ[R] R) : X.A →ₐ[R] X.A :=
  (Algebra.TensorProduct.lid R X.A).toAlgHom.comp
    ((Algebra.TensorProduct.map χ (AlgHom.id R X.A)).comp (Bialgebra.comulAlgHom R X.A))

/-- The convolution product of two characters: `a ↦ χ(a₁) ψ(a₂)`. -/
noncomputable def mul (X : GeneratedBialgebra.{u, v, w} R) (χ ψ : X.A →ₐ[R] R) : X.A →ₐ[R] R :=
  (Algebra.TensorProduct.lid R R).toAlgHom.comp
    ((Algebra.TensorProduct.map χ ψ).comp (Bialgebra.comulAlgHom R X.A))

variable (X : GeneratedBialgebra.{u, v, w} R)

/-- Apply a linear map to `V ⊗ (A ⊗ A)` after the coproduct, and use coassociativity. -/
theorem lTensor_comul {W : Type*} [AddCommMonoid W] [Module R W] (F : X.V ⊗[R] (X.A ⊗[R] X.A) →ₗ[R] W)
    (x : X.V) : F ((Coalgebra.comul (R := R) (A := X.A)).lTensor X.V (X.ρ x)) =
      F (TensorProduct.assoc R X.V X.A X.A (X.ρ.rTensor X.A (X.ρ x))) := by
  rw [X.coassoc]

theorem lTensor_right (χ : X.A →ₐ[R] R) (x : X.V) :
    (X.right χ).toLinearMap.lTensor X.V (X.ρ x) = X.ρ (X.act χ x) := by
  let G : X.A ⊗[R] X.A →ₗ[R] X.A :=
    (TensorProduct.rid R X.A).toLinearMap ∘ₗ TensorProduct.map LinearMap.id χ.toLinearMap
  have h0 : (X.right χ).toLinearMap = G ∘ₗ Coalgebra.comul := rfl
  have h1 : ∀ (s : X.V ⊗[R] X.A) (a : X.A),
      G.lTensor X.V (TensorProduct.assoc R X.V X.A X.A (s ⊗ₜ a)) = χ a • s := by
    intro s a
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul x b => simp [G]
    | add s t hs ht => simp only [add_tmul, map_add, hs, ht, smul_add]
  have h2 : ∀ t : X.V ⊗[R] X.A,
      G.lTensor X.V (TensorProduct.assoc R X.V X.A X.A (X.ρ.rTensor X.A t)) =
        X.ρ (TensorProduct.rid R X.V (χ.toLinearMap.lTensor X.V t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul x a => simp [h1]
    | add s t hs ht => simp only [map_add, hs, ht]
  rw [h0, LinearMap.lTensor_comp_apply, X.lTensor_comul, h2]
  rfl

theorem lTensor_left (χ : X.A →ₐ[R] R) (x : X.V) :
    (X.left χ).toLinearMap.lTensor X.V (X.ρ x) = (X.act χ).rTensor X.A (X.ρ x) := by
  let G : X.A ⊗[R] X.A →ₗ[R] X.A :=
    (TensorProduct.lid R X.A).toLinearMap ∘ₗ TensorProduct.map χ.toLinearMap LinearMap.id
  have h0 : (X.left χ).toLinearMap = G ∘ₗ Coalgebra.comul := rfl
  have h1 : ∀ (s : X.V ⊗[R] X.A) (a : X.A),
      G.lTensor X.V (TensorProduct.assoc R X.V X.A X.A (s ⊗ₜ a)) =
        (TensorProduct.rid R X.V (χ.toLinearMap.lTensor X.V s)) ⊗ₜ a := by
    intro s a
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul x b => simp [G, smul_tmul]
    | add s t hs ht => simp only [add_tmul, map_add, hs, ht]
  have h2 : ∀ t : X.V ⊗[R] X.A,
      G.lTensor X.V (TensorProduct.assoc R X.V X.A X.A (X.ρ.rTensor X.A t)) =
        (X.act χ).rTensor X.A t := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul x a => simp [h1, act]
    | add s t hs ht => simp only [map_add, hs, ht]
  rw [h0, LinearMap.lTensor_comp_apply, X.lTensor_comul, h2]

theorem act_mul (χ ψ : X.A →ₐ[R] R) (x : X.V) : X.act (X.mul χ ψ) x = X.act χ (X.act ψ x) := by
  let G : X.A ⊗[R] X.A →ₗ[R] R :=
    (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map χ.toLinearMap ψ.toLinearMap
  have h0 : (X.mul χ ψ).toLinearMap = G ∘ₗ Coalgebra.comul := rfl
  have h1 : ∀ (s : X.V ⊗[R] X.A) (a : X.A),
      TensorProduct.rid R X.V (G.lTensor X.V (TensorProduct.assoc R X.V X.A X.A (s ⊗ₜ a))) =
        ψ a • TensorProduct.rid R X.V (χ.toLinearMap.lTensor X.V s) := by
    intro s a
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul x b => simp [G, smul_smul, mul_comm]
    | add s t hs ht => simp only [add_tmul, map_add, hs, ht, smul_add]
  have h2 : ∀ t : X.V ⊗[R] X.A,
      TensorProduct.rid R X.V
        (G.lTensor X.V (TensorProduct.assoc R X.V X.A X.A (X.ρ.rTensor X.A t))) =
        X.act χ (TensorProduct.rid R X.V (ψ.toLinearMap.lTensor X.V t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul x a => simp [h1, act]
    | add s t hs ht => simp only [map_add, hs, ht]
  change TensorProduct.rid R X.V ((X.mul χ ψ).toLinearMap.lTensor X.V (X.ρ x)) = _
  rw [h0, LinearMap.lTensor_comp_apply, X.lTensor_comul, h2]
  rfl

theorem act_counit (x : X.V) : X.act (Bialgebra.counitAlgHom R X.A) x = x := by
  change TensorProduct.rid R X.V ((Coalgebra.counit (R := R) (A := X.A)).lTensor X.V (X.ρ x)) = x
  rw [X.counit]; simp

/-- Two characters with the same action on `V` are equal. -/
theorem act_injective {χ ψ : X.A →ₐ[R] R} (h : X.act χ = X.act ψ) : χ = ψ :=
  X.algHom_ext fun x => (TensorProduct.rid R X.V).injective (LinearMap.congr_fun h x)

/-! ### Algebra maps over an isomorphism of comodules -/

variable {X} {Y Z : GeneratedBialgebra.{u, v, w} R}

/-- `φ` covers `g`: `ρ_Y g = (g ⊗ φ) ρ_X`. -/
def Covers (φ : X.A →ₐ[R] Y.A) (g : X.V ≃ₗ[R] Y.V) : Prop :=
  ∀ x, Y.ρ (g x) = TensorProduct.map g.toLinearMap φ.toLinearMap (X.ρ x)

theorem Covers.refl (X : GeneratedBialgebra.{u, v, w} R) :
    Covers (AlgHom.id R X.A) (LinearEquiv.refl R X.V) := fun x => by
  have : TensorProduct.map (LinearEquiv.refl R X.V).toLinearMap (AlgHom.id R X.A).toLinearMap =
    LinearMap.id := TensorProduct.map_id
  rw [this]; rfl

theorem Covers.trans {φ : X.A →ₐ[R] Y.A} {g : X.V ≃ₗ[R] Y.V} {ψ : Y.A →ₐ[R] Z.A}
    {h : Y.V ≃ₗ[R] Z.V} (hφ : Covers φ g) (hψ : Covers ψ h) :
    Covers (ψ.comp φ) (g.trans h) := fun x => by
  rw [LinearEquiv.trans_apply, hψ, hφ]
  rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
  rfl

theorem map_eq_rTensor_lTensor {V V' A B : Type*} [AddCommMonoid V] [AddCommMonoid V']
    [AddCommMonoid A] [AddCommMonoid B] [Module R V] [Module R V'] [Module R A] [Module R B]
    (g : V →ₗ[R] V') (φ : A →ₗ[R] B) (t : V ⊗[R] A) :
    TensorProduct.map g φ t = g.rTensor B (φ.lTensor V t) := by
  rw [← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor]

theorem rTensor_injective {V V' : Type*} [AddCommMonoid V] [AddCommMonoid V'] [Module R V]
    [Module R V'] (g : V ≃ₗ[R] V') (B : Type*) [AddCommMonoid B] [Module R B] :
    Function.Injective (g.toLinearMap.rTensor B) := (LinearEquiv.rTensor B g).injective

/-- **An algebra map is determined by the isomorphism of comodules that it covers.** -/
theorem Covers.unique {φ ψ : X.A →ₐ[R] Y.A} {g : X.V ≃ₗ[R] Y.V} (hφ : Covers φ g)
    (hψ : Covers ψ g) : φ = ψ := X.algHom_ext fun x => by
  have h := (hφ x).symm.trans (hψ x)
  rw [map_eq_rTensor_lTensor, map_eq_rTensor_lTensor] at h
  exact rTensor_injective g _ h

/-- An algebra map that covers an isomorphism preserves the counit. -/
theorem Covers.counit {φ : X.A →ₐ[R] Y.A} {g : X.V ≃ₗ[R] Y.V} (hφ : Covers φ g) :
    (Bialgebra.counitAlgHom R Y.A).comp φ = Bialgebra.counitAlgHom R X.A := X.algHom_ext fun x => by
  refine rTensor_injective g R ?_
  have h1 := Y.counit (g x)
  rw [hφ x, ← LinearMap.comp_apply, LinearMap.lTensor_comp_map] at h1
  have h2 : (Bialgebra.counitAlgHom R X.A).toLinearMap.lTensor X.V (X.ρ x) = x ⊗ₜ 1 := X.counit x
  rw [h2, ← map_eq_rTensor_lTensor]
  exact h1

/-- An algebra map that covers an isomorphism preserves the coproduct. -/
theorem Covers.comul {φ : X.A →ₐ[R] Y.A} {g : X.V ≃ₗ[R] Y.V} (hφ : Covers φ g) :
    (Bialgebra.comulAlgHom R Y.A).comp φ =
      (Algebra.TensorProduct.map φ φ).comp (Bialgebra.comulAlgHom R X.A) := X.algHom_ext fun x => by
  refine rTensor_injective g _ ?_
  have h1 : g.toLinearMap.rTensor _ (((Bialgebra.comulAlgHom R Y.A).comp φ).toLinearMap.lTensor X.V
      (X.ρ x)) = (Coalgebra.comul (R := R) (A := Y.A)).lTensor Y.V (Y.ρ (g x)) := by
    rw [hφ x, ← map_eq_rTensor_lTensor, ← LinearMap.comp_apply (LinearMap.lTensor _ _),
      LinearMap.lTensor_comp_map]
    rfl
  have h2 : ((Algebra.TensorProduct.map φ φ).comp (Bialgebra.comulAlgHom R X.A)).toLinearMap =
      TensorProduct.map φ.toLinearMap φ.toLinearMap ∘ₗ Coalgebra.comul := rfl
  have h3 : ∀ t : (X.V ⊗[R] X.A) ⊗[R] X.A,
      g.toLinearMap.rTensor _ ((TensorProduct.map φ.toLinearMap φ.toLinearMap).lTensor X.V
        (TensorProduct.assoc R X.V X.A X.A t)) =
      TensorProduct.assoc R Y.V Y.A Y.A
        (TensorProduct.map (TensorProduct.map g.toLinearMap φ.toLinearMap) φ.toLinearMap t) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul s a =>
      induction s using TensorProduct.induction_on with
      | zero => simp
      | tmul x b => simp
      | add s t hs ht => simp only [add_tmul, map_add, hs, ht]
    | add s t hs ht => simp only [map_add, hs, ht]
  have h4 : ∀ t : X.V ⊗[R] X.A,
      TensorProduct.map (TensorProduct.map g.toLinearMap φ.toLinearMap) φ.toLinearMap
        (X.ρ.rTensor X.A t) = Y.ρ.rTensor Y.A (TensorProduct.map g.toLinearMap φ.toLinearMap t) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul x a => simp [← hφ x]
    | add s t hs ht => simp only [map_add, hs, ht]
  rw [h1, ← Y.coassoc, h2, LinearMap.lTensor_comp_apply, ← X.coassoc, h3, h4, hφ x]

/-- The action of a character of `Y` through `g` is the action of its pullback. -/
theorem Covers.act {φ : X.A →ₐ[R] Y.A} {g : X.V ≃ₗ[R] Y.V} (hφ : Covers φ g) (χ : Y.A →ₐ[R] R)
    (x : X.V) : Y.act χ (g x) = g (X.act (χ.comp φ) x) := by
  have key : ∀ t : X.V ⊗[R] X.A, TensorProduct.rid R Y.V (χ.toLinearMap.lTensor Y.V
      (TensorProduct.map g.toLinearMap φ.toLinearMap t)) =
      g (TensorProduct.rid R X.V ((χ.comp φ).toLinearMap.lTensor X.V t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul x a => simp
    | add s t hs ht => simp only [map_add, hs, ht]
  change TensorProduct.rid R Y.V (χ.toLinearMap.lTensor Y.V (Y.ρ (g x))) = _
  rw [hφ x, key]; rfl

/-! ### Points and conjugation -/

variable (X)

/-- A character with a convolution inverse. -/
structure Point where
  /-- The character. -/
  χ : X.A →ₐ[R] R
  /-- Its inverse. -/
  inv : X.A →ₐ[R] R
  mul_inv : X.mul χ inv = Bialgebra.counitAlgHom R X.A
  inv_mul : X.mul inv χ = Bialgebra.counitAlgHom R X.A

variable {X}

/-- The action of a point on `V`. -/
noncomputable def Point.act (P : X.Point) : X.V ≃ₗ[R] X.V :=
  LinearEquiv.ofLinear (X.act P.χ) (X.act P.inv)
    (LinearMap.ext fun x => by
      rw [LinearMap.comp_apply, ← X.act_mul, P.mul_inv, X.act_counit]; rfl)
    (LinearMap.ext fun x => by
      rw [LinearMap.comp_apply, ← X.act_mul, P.inv_mul, X.act_counit]; rfl)

theorem Point.act_apply (P : X.Point) (x : X.V) : P.act x = X.act P.χ x := rfl

/-- Conjugation by a point: `a ↦ χ⁻¹(a₁) a₂ χ(a₃)`. -/
noncomputable def Point.conj (P : X.Point) : X.A →ₐ[R] X.A := (X.left P.inv).comp (X.right P.χ)

/-- **Conjugation by a point covers the action of the point on `V`.** -/
theorem Point.covers_conj (P : X.Point) : Covers P.conj P.act := fun x => by
  have h1 : P.conj.toLinearMap.lTensor X.V (X.ρ x) =
      (X.act P.inv).rTensor X.A (X.ρ (X.act P.χ x)) := by
    have : P.conj.toLinearMap = (X.left P.inv).toLinearMap ∘ₗ (X.right P.χ).toLinearMap := rfl
    rw [this, LinearMap.lTensor_comp_apply, X.lTensor_right, X.lTensor_left]
  have h2 : P.act.toLinearMap ∘ₗ X.act P.inv = LinearMap.id := LinearMap.ext P.act.apply_symm_apply
  rw [map_eq_rTensor_lTensor, h1, ← LinearMap.comp_apply, ← LinearMap.rTensor_comp, h2,
    LinearMap.rTensor_id]
  rfl

/-- Two characters that act on `V` by inverse maps form a point. -/
def Point.ofAct (χ χ' : X.A →ₐ[R] R) (h₁ : ∀ x, X.act χ (X.act χ' x) = x)
    (h₂ : ∀ x, X.act χ' (X.act χ x) = x) : X.Point where
  χ := χ
  inv := χ'
  mul_inv := X.act_injective (LinearMap.ext fun x => by rw [X.act_mul, h₁, X.act_counit])
  inv_mul := X.act_injective (LinearMap.ext fun x => by rw [X.act_mul, h₂, X.act_counit])

/-- The unit point. -/
noncomputable def Point.one (X : GeneratedBialgebra.{u, v, w} R) : X.Point where
  χ := Bialgebra.counitAlgHom R X.A
  inv := Bialgebra.counitAlgHom R X.A
  mul_inv := X.act_injective (LinearMap.ext fun x => by rw [X.act_mul, X.act_counit])
  inv_mul := X.act_injective (LinearMap.ext fun x => by rw [X.act_mul, X.act_counit])

/-- The inverse point. -/
def Point.symm (P : X.Point) : X.Point := ⟨P.inv, P.χ, P.inv_mul, P.mul_inv⟩

/-- The product of two points. -/
noncomputable def Point.prod (P Q : X.Point) : X.Point where
  χ := X.mul P.χ Q.χ
  inv := X.mul Q.inv P.inv
  mul_inv := X.act_injective (LinearMap.ext fun x => by
    simp only [X.act_mul, X.act_counit]
    rw [← X.act_mul Q.χ, Q.mul_inv, X.act_counit, ← X.act_mul, P.mul_inv, X.act_counit])
  inv_mul := X.act_injective (LinearMap.ext fun x => by
    simp only [X.act_mul, X.act_counit]
    rw [← X.act_mul P.inv, P.inv_mul, X.act_counit, ← X.act_mul, Q.inv_mul, X.act_counit])

/-- The pullback of a point along an algebra map that covers an isomorphism. -/
def Point.comap (P : Y.Point) {φ : X.A →ₐ[R] Y.A} {g : X.V ≃ₗ[R] Y.V} (hφ : Covers φ g) :
    X.Point where
  χ := P.χ.comp φ
  inv := P.inv.comp φ
  mul_inv := X.act_injective (LinearMap.ext fun x => g.injective (by
    rw [X.act_mul, ← hφ.act, ← hφ.act, ← Y.act_mul, P.mul_inv, Y.act_counit, X.act_counit]))
  inv_mul := X.act_injective (LinearMap.ext fun x => g.injective (by
    rw [X.act_mul, ← hφ.act, ← hφ.act, ← Y.act_mul, P.inv_mul, Y.act_counit, X.act_counit]))

theorem Point.conj_one : (Point.one X).conj = AlgHom.id R X.A := by
  have h : (Point.one X).act = LinearEquiv.refl R X.V := LinearEquiv.ext X.act_counit
  exact Covers.unique (h ▸ (Point.one X).covers_conj) (Covers.refl X)

theorem Point.conj_prod (P Q : X.Point) : P.conj.comp Q.conj = (P.prod Q).conj := by
  have h : Q.act.trans P.act = (P.prod Q).act :=
    LinearEquiv.ext fun x => (X.act_mul P.χ Q.χ x).symm
  exact Covers.unique (h ▸ Q.covers_conj.trans P.covers_conj) (P.prod Q).covers_conj

theorem Point.conj_symm (P : X.Point) : P.conj.comp P.symm.conj = AlgHom.id R X.A := by
  have h : P.symm.act.trans P.act = LinearEquiv.refl R X.V :=
    LinearEquiv.ext fun x => P.act.apply_symm_apply x
  exact Covers.unique (h ▸ P.symm.covers_conj.trans P.covers_conj) (Covers.refl X)

/-- Conjugations pass through maps that cover isomorphisms. -/
theorem Point.conj_comp (P : Y.Point) {φ : X.A →ₐ[R] Y.A} {g : X.V ≃ₗ[R] Y.V} (hφ : Covers φ g) :
    P.conj.comp φ = φ.comp (P.comap hφ).conj := by
  have h : g.trans P.act = (P.comap hφ).act.trans g := LinearEquiv.ext fun x => hφ.act P.χ x
  exact Covers.unique (h ▸ hφ.trans P.covers_conj) ((P.comap hφ).covers_conj.trans hφ)

/-- **When two maps differ by a conjugation.** Let `φ` cover `g` and `φ'` cover `g'`. Then
`φ' = φ ∘ (conjugation by P)` if and only if `g' = c g P` for an automorphism `c` of the comodule. -/
theorem covers_conj_iff {φ φ' : X.A →ₐ[R] Y.A} {g g' : X.V ≃ₗ[R] Y.V} (hφ : Covers φ g)
    (hφ' : Covers φ' g') (P : X.Point) : φ' = φ.comp P.conj ↔
      ∃ c : Y.V ≃ₗ[R] Y.V, Covers (AlgHom.id R Y.A) c ∧ g' = (P.act.trans g).trans c := by
  have h0 : Covers (φ.comp P.conj) (P.act.trans g) := P.covers_conj.trans hφ
  have hs : ∀ x, (P.act.trans g).symm ((P.act.trans g) x) = x := (P.act.trans g).symm_apply_apply
  constructor
  · intro h
    refine ⟨(P.act.trans g).symm.trans g', fun y => ?_, ?_⟩
    · obtain ⟨x, rfl⟩ := (P.act.trans g).surjective y
      have e : ((P.act.trans g).symm.trans g').toLinearMap ∘ₗ (P.act.trans g).toLinearMap =
          g'.toLinearMap := LinearMap.ext fun x => congrArg g' (hs x)
      rw [h0 x, ← LinearMap.comp_apply, ← TensorProduct.map_comp, e, LinearEquiv.trans_apply,
        hs, hφ' x, h]
      rfl
    · refine LinearEquiv.ext fun x => ?_
      change g' x = g' ((P.act.trans g).symm ((P.act.trans g) x))
      rw [hs]
  · rintro ⟨c, hc, rfl⟩
    have h1 := h0.trans hc
    rw [AlgHom.id_comp] at h1
    exact hφ'.unique h1

/-! ### Hopf algebras -/

/-- A Hopf algebra with a comodule whose coefficients generate it. -/
def ofHopfAlgebra (A : Type v) [Ring A] [HopfAlgebra R A] (V : Type w) [AddCommGroup V] [Module R V]
    (ρ : V →ₗ[R] V ⊗[R] A)
    (coassoc : ∀ x, TensorProduct.assoc R V A A (ρ.rTensor A (ρ x)) =
      (Coalgebra.comul (R := R) (A := A)).lTensor V (ρ x))
    (counit : ∀ x, (Coalgebra.counit (R := R) (A := A)).lTensor V (ρ x) = x ⊗ₜ 1)
    (generates : Algebra.adjoin R
      {a | ∃ (f : V →ₗ[R] R) (x : V), TensorProduct.lid R A (f.rTensor A (ρ x)) = a} = ⊤) :
    GeneratedBialgebra.{u, v, w} R := ⟨A, V, ρ, coassoc, counit, generates⟩

/-- A character composed with the antipode is a character. -/
noncomputable def charAntipode {A : Type v} [Ring A] [HopfAlgebra R A] (χ : A →ₐ[R] R) : A →ₐ[R] R :=
  AlgHom.ofLinearMap (χ.toLinearMap ∘ₗ HopfAlgebra.antipode R) (by simp) fun a b => by
    simp [HopfAntipodeAntimul.antipode_mul, mul_comm]

/-- **Over a Hopf algebra every character is a point.** Its inverse is its composite with the
antipode. -/
theorem exists_point_ofHopfAlgebra (A : Type v) [Ring A] [HopfAlgebra R A] (V : Type w)
    [AddCommGroup V] [Module R V] (ρ : V →ₗ[R] V ⊗[R] A) (h₁ h₂ h₃) (χ : A →ₐ[R] R) :
    ∃ P : (ofHopfAlgebra A V ρ h₁ h₂ h₃).Point, P.χ = χ := by
  have k1 : ∀ t : A ⊗[R] A, TensorProduct.lid R R
      (TensorProduct.map χ.toLinearMap (charAntipode χ).toLinearMap t) =
      χ (LinearMap.mul' R A ((HopfAlgebra.antipode R).lTensor A t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => (simp [charAntipode]) <;> rfl
    | add s t hs ht => simp only [map_add, hs, ht]
  have k2 : ∀ t : A ⊗[R] A, TensorProduct.lid R R
      (TensorProduct.map (charAntipode χ).toLinearMap χ.toLinearMap t) =
      χ (LinearMap.mul' R A ((HopfAlgebra.antipode R).rTensor A t)) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => (simp [charAntipode]) <;> rfl
    | add s t hs ht => simp only [map_add, hs, ht]
  refine ⟨⟨χ, charAntipode (A := A) χ, AlgHom.ext fun (a : A) => ?_, AlgHom.ext fun (a : A) => ?_⟩, rfl⟩
  · refine (k1 (Coalgebra.comul (R := R) a)).trans ?_
    rw [HopfAlgebra.mul_antipode_lTensor_comul_apply (R := R) (A := A) a]
    exact χ.commutes _
  · refine (k2 (Coalgebra.comul (R := R) a)).trans ?_
    rw [HopfAlgebra.mul_antipode_rTensor_comul_apply (R := R) (A := A) a]
    exact χ.commutes _

end GeneratedBialgebra

end MathlibExt.FundamentalComoduleMaps
