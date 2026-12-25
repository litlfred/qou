/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Bialgebra.Hom
import MathlibExt.HopfAntipodeAntimul

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The tangent algebra of a commutative Hopf algebra is a Hopf algebra

Let `R` be a commutative ring and `A` a commutative `R`-algebra. The tangent algebra is
`T(A) = Sym_A(Ω[A⁄R])`, generated over `R` by the elements `ℓ a` (functions pulled back from
the base) and `d a` (their differentials).

* `TangentAlgebra.lift`, `TangentAlgebra.hom_ext`: an `R`-algebra map out of `T(A)` is the
  same as an algebra map `f` on `A` together with a derivation along `f`.
* `TangentAlgebra.instHopfAlgebra`: if `A` is a commutative Hopf algebra, so is `T(A)`, with
  `Δ(ℓ a) = (ℓ ⊗ ℓ)(Δ a)`, `Δ(d a) = (d ⊗ ℓ + ℓ ⊗ d)(Δ a)`, `ε(d a) = 0`, `S(d a) = d(S a)`.
  For `A = 𝒪(G)` this is the coordinate Hopf algebra of the tangent group `TG`.
* `TangentAlgebra.inclHom`, `TangentAlgebra.retrHom`: `ℓ` and `r` are bialgebra maps, and
  `TangentAlgebra.retrHom_comp_inclHom` gives `r ∘ ℓ = id`.
* `TangentAlgebra.tower`: the iterated tangent algebras `A₀ = A`, `Aₙ₊₁ = T(Aₙ)`, each a
  commutative Hopf algebra, with the same split pair at every level.

Everything holds over an arbitrary commutative ring: no fractions, no field, no smoothness.
-/

open TensorProduct Coalgebra

universe u v

/-- The tangent algebra `T(A) = Sym_A(Ω[A⁄R])`. -/
abbrev TangentAlgebra (R : Type u) (A : Type v) [CommRing R] [CommRing A] [Algebra R A] :
    Type v := SymmetricAlgebra A (Ω[A⁄R])

namespace TangentAlgebra

section Algebra

variable (R : Type u) {A : Type v} [CommRing R] [CommRing A] [Algebra R A]
variable {C : Type*} [CommRing C] [Algebra R C]

/-- The structure map `ℓ : A → T(A)`. -/
noncomputable def incl : A →ₐ[R] TangentAlgebra R A :=
  IsScalarTower.toAlgHom R A (TangentAlgebra R A)

/-- The differential `d : A → T(A)`, landing in degree one. -/
noncomputable def diff : A →ₗ[R] TangentAlgebra R A :=
  ((SymmetricAlgebra.ι A (Ω[A⁄R])).restrictScalars R) ∘ₗ (KaehlerDifferential.D R A).toLinearMap

lemma diff_mul (a b : A) :
    diff R (a * b) = incl R a * diff R b + incl R b * diff R a := by
  simp [diff, incl, Algebra.smul_def]

@[simp] lemma diff_algebraMap (r : R) : diff R (algebraMap R A r) = 0 := by
  simp [diff]

variable {R}

/-- The derivation of `A` into `C` along `f` defined by a map satisfying the Leibniz rule. -/
noncomputable def toFactor (f : A →ₐ[R] C) (δ : A →ₗ[R] C)
    (hδ : ∀ a b, δ (a * b) = f a * δ b + f b * δ a) :
    letI := f.toRingHom.toAlgebra
    SymmetricAlgebra A (Ω[A⁄R]) →ₐ[A] C :=
  letI := f.toRingHom.toAlgebra
  haveI : IsScalarTower R A C := .of_algebraMap_eq fun r => (f.commutes r).symm
  SymmetricAlgebra.lift (Derivation.liftKaehlerDifferential
    (Derivation.mk' δ fun a b => by
      rw [hδ, Algebra.smul_def, Algebra.smul_def]; rfl))

/-- **Universal property**: an algebra map `f` on `A` and a derivation `δ` along `f` give an
algebra map on `T(A)`. -/
noncomputable def lift (f : A →ₐ[R] C) (δ : A →ₗ[R] C)
    (hδ : ∀ a b, δ (a * b) = f a * δ b + f b * δ a) : TangentAlgebra R A →ₐ[R] C :=
  letI := f.toRingHom.toAlgebra
  haveI : IsScalarTower R A C := .of_algebraMap_eq fun r => (f.commutes r).symm
  (toFactor f δ hδ).restrictScalars R

@[simp] lemma lift_incl (f : A →ₐ[R] C) (δ : A →ₗ[R] C) (hδ) (a : A) :
    lift f δ hδ (incl R a) = f a := by
  letI := f.toRingHom.toAlgebra
  exact (toFactor f δ hδ).commutes a

@[simp] lemma lift_diff (f : A →ₐ[R] C) (δ : A →ₗ[R] C) (hδ) (a : A) :
    lift f δ hδ (diff R a) = δ a := by
  letI := f.toRingHom.toAlgebra
  haveI : IsScalarTower R A C := .of_algebraMap_eq fun r => (f.commutes r).symm
  change toFactor f δ hδ (SymmetricAlgebra.ι A _ (KaehlerDifferential.D R A a)) = δ a
  unfold toFactor
  rw [SymmetricAlgebra.lift_ι_apply, Derivation.liftKaehlerDifferential_comp_D]
  rfl

/-- Two algebra maps on `T(A)` agree when they agree on all `ℓ a` and all `d a`. -/
theorem hom_ext {F G : TangentAlgebra R A →ₐ[R] C} (h₀ : ∀ a, F (incl R a) = G (incl R a))
    (h₁ : ∀ a, F (diff R a) = G (diff R a)) : F = G := by
  refine AlgHom.ext fun x => ?_
  induction x using SymmetricAlgebra.induction with
  | algebraMap a => exact h₀ a
  | ι ω =>
    have hω : ω ∈ Submodule.span A (Set.range (KaehlerDifferential.D R A)) := by
      rw [KaehlerDifferential.span_range_derivation]; trivial
    induction hω using Submodule.span_induction with
    | mem _ h => obtain ⟨a, rfl⟩ := h; exact h₁ a
    | zero => simp
    | add _ _ _ _ hx hy => rw [map_add, map_add, map_add, hx, hy]
    | smul a ω _ hω =>
      rw [map_smul, Algebra.smul_def, map_mul, map_mul, hω]
      exact congrArg (· * _) (h₀ a)
  | mul _ _ hx hy => rw [map_mul, map_mul, hx, hy]
  | add _ _ hx hy => rw [map_add, map_add, hx, hy]

variable (R)

/-- The retraction `r : T(A) → A`, killing the differentials. -/
noncomputable def retr : TangentAlgebra R A →ₐ[R] A := lift (.id R A) 0 (by simp)

@[simp] lemma retr_incl (a : A) : retr R (incl R a) = a := by simp [retr]

@[simp] lemma retr_diff (a : A) : retr R (diff R a) = 0 := by simp [retr]

/-- `r ∘ ℓ = id`: `A` is a direct summand of `T(A)`. -/
theorem retr_comp_incl : (retr R).comp (incl R) = AlgHom.id R A := by ext; simp

end Algebra

section Hopf

variable (R : Type u) (A : Type v) [CommRing R] [CommRing A] [HopfAlgebra R A]

local notation "T" => TangentAlgebra R A

/-- `ℓ ⊗ ℓ : A ⊗ A → T(A) ⊗ T(A)`. -/
noncomputable def incl₂ : A ⊗[R] A →ₐ[R] T ⊗[R] T :=
  Algebra.TensorProduct.map (incl R) (incl R)

/-- `d ⊗ ℓ + ℓ ⊗ d : A ⊗ A → T(A) ⊗ T(A)`, the differential of a function of two variables. -/
noncomputable def diff₂ : A ⊗[R] A →ₗ[R] T ⊗[R] T :=
  TensorProduct.map (diff R) (incl R).toLinearMap +
    TensorProduct.map (incl R).toLinearMap (diff R)

variable {R A}

@[simp] lemma incl₂_tmul (a b : A) : incl₂ R A (a ⊗ₜ b) = incl R a ⊗ₜ incl R b := rfl

@[simp] lemma diff₂_tmul (a b : A) :
    diff₂ R A (a ⊗ₜ b) = diff R a ⊗ₜ incl R b + incl R a ⊗ₜ diff R b := rfl

lemma diff₂_mul (x y : A ⊗[R] A) :
    diff₂ R A (x * y) = incl₂ R A x * diff₂ R A y + incl₂ R A y * diff₂ R A x := by
  induction x with
  | add x₁ x₂ h₁ h₂ => simp only [add_mul, map_add, h₁, h₂, mul_add]; abel
  | tmul a b =>
    induction y with
    | zero => simp
    | add y₁ y₂ h₁ h₂ => simp only [add_mul, map_add, h₁, h₂, mul_add]; abel
    | tmul c d =>
      simp only [Algebra.TensorProduct.tmul_mul_tmul, diff₂_tmul, incl₂_tmul, diff_mul, map_mul,
        mul_add, add_tmul, tmul_add, mul_comm (incl R c), mul_comm (incl R d)]
      abel

variable (R A)

/-- The comultiplication of `T(A)`. -/
noncomputable def comulHom : T →ₐ[R] T ⊗[R] T :=
  lift ((incl₂ R A).comp (Bialgebra.comulAlgHom R A)) (diff₂ R A ∘ₗ comul) fun a b => by
    simp [diff₂_mul]

/-- The counit of `T(A)`. -/
noncomputable def counitHom : T →ₐ[R] R := lift (Bialgebra.counitAlgHom R A) 0 (by simp)

variable {R A}

@[simp] lemma comulHom_incl (a : A) : comulHom R A (incl R a) = incl₂ R A (comul a) := by
  simp [comulHom]

@[simp] lemma comulHom_diff (a : A) : comulHom R A (diff R a) = diff₂ R A (comul a) := by
  simp [comulHom]

@[simp] lemma counitHom_incl (a : A) : counitHom R A (incl R a) = counit a := by
  simp [counitHom]

@[simp] lemma counitHom_diff (a : A) : counitHom R A (diff R a) = 0 := by
  simp [counitHom]

/-! ### The bialgebra axioms

Each axiom is checked on the generators `ℓ a` and `d a`, where it is the corresponding axiom of
`A` transported by a linear map; the transport is checked on pure tensors. -/

/-- `ℓ ⊗ ℓ ⊗ ℓ`. -/
noncomputable def incl₃ : A ⊗[R] (A ⊗[R] A) →ₗ[R] T ⊗[R] (T ⊗[R] T) :=
  TensorProduct.map (incl R).toLinearMap (incl₂ R A).toLinearMap

/-- `d ⊗ ℓ ⊗ ℓ + ℓ ⊗ d ⊗ ℓ + ℓ ⊗ ℓ ⊗ d`. -/
noncomputable def diff₃ : A ⊗[R] (A ⊗[R] A) →ₗ[R] T ⊗[R] (T ⊗[R] T) :=
  TensorProduct.map (diff R) (incl₂ R A).toLinearMap +
    TensorProduct.map (incl R).toLinearMap (diff₂ R A)

@[simp] lemma incl₃_tmul (a : A) (x : A ⊗[R] A) :
    incl₃ (a ⊗ₜ x) = incl R a ⊗ₜ[R] incl₂ R A x := rfl

@[simp] lemma diff₃_tmul (a : A) (x : A ⊗[R] A) :
    diff₃ (a ⊗ₜ x) = diff R a ⊗ₜ[R] incl₂ R A x + incl R a ⊗ₜ[R] diff₂ R A x := rfl

set_option synthInstance.maxHeartbeats 100000 in
lemma assoc_incl₂_tmul (x : A ⊗[R] A) (b : A) :
    Algebra.TensorProduct.assoc R R T T T (incl₂ R A x ⊗ₜ[R] incl R b) =
      incl₃ (TensorProduct.assoc R A A A (x ⊗ₜ b)) := by
  induction x with
  | zero => simp only [map_zero, zero_tmul]
  | add x y hx hy => simp only [map_add, add_tmul, hx, hy]
  | tmul a c => simp

set_option synthInstance.maxHeartbeats 100000 in
lemma assoc_diff₂_tmul (x : A ⊗[R] A) (b : A) :
    Algebra.TensorProduct.assoc R R T T T
        (diff₂ R A x ⊗ₜ[R] incl R b + incl₂ R A x ⊗ₜ[R] diff R b) =
      diff₃ (TensorProduct.assoc R A A A (x ⊗ₜ b)) := by
  induction x with
  | zero => simp only [map_zero, zero_tmul, add_zero]
  | add x y hx hy =>
    simp only [map_add, add_tmul] at hx hy ⊢
    rw [← hx, ← hy]; abel
  | tmul a c => simp [add_tmul, tmul_add, add_assoc]

set_option synthInstance.maxHeartbeats 100000 in
lemma assoc_map_comulHom_incl₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.assoc R R T T T
        (Algebra.TensorProduct.map (comulHom R A) (.id R T) (incl₂ R A t)) =
      incl₃ (TensorProduct.assoc R A A A (comul.rTensor A t)) := by
  induction t with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simpa using assoc_incl₂_tmul (R := R) (comul a) b

set_option synthInstance.maxHeartbeats 100000 in
lemma assoc_map_comulHom_diff₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.assoc R R T T T
        (Algebra.TensorProduct.map (comulHom R A) (.id R T) (diff₂ R A t)) =
      diff₃ (TensorProduct.assoc R A A A (comul.rTensor A t)) := by
  induction t with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simpa using assoc_diff₂_tmul (R := R) (comul a) b

set_option synthInstance.maxHeartbeats 100000 in
lemma map_id_comulHom_incl₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (.id R T) (comulHom R A) (incl₂ R A t) =
      incl₃ (comul.lTensor A t) := by
  induction t with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

set_option synthInstance.maxHeartbeats 100000 in
lemma map_id_comulHom_diff₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (.id R T) (comulHom R A) (diff₂ R A t) =
      diff₃ (comul.lTensor A t) := by
  induction t with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

theorem comulHom_coassoc :
    (Algebra.TensorProduct.assoc R R T T T).toAlgHom.comp
        ((Algebra.TensorProduct.map (comulHom R A) (.id R T)).comp (comulHom R A)) =
      (Algebra.TensorProduct.map (.id R T) (comulHom R A)).comp (comulHom R A) := by
  refine hom_ext (R := R) (A := A) (C := T ⊗[R] (T ⊗[R] T)) (fun a => ?_) (fun a => ?_)
  · have h := (assoc_map_comulHom_incl₂ (R := R) (comul a)).trans
      ((congrArg incl₃ (coassoc_apply a)).trans (map_id_comulHom_incl₂ (comul a)).symm)
    rwa [← comulHom_incl] at h
  · have h := (assoc_map_comulHom_diff₂ (R := R) (comul a)).trans
      ((congrArg diff₃ (coassoc_apply a)).trans (map_id_comulHom_diff₂ (comul a)).symm)
    rwa [← comulHom_diff] at h

lemma map_counitHom_id_incl₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (counitHom R A) (.id R T) (incl₂ R A t) =
      (incl R).toLinearMap.lTensor R (counit.rTensor A t) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

lemma map_counitHom_id_diff₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (counitHom R A) (.id R T) (diff₂ R A t) =
      (diff R).lTensor R (counit.rTensor A t) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

lemma map_id_counitHom_incl₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (.id R T) (counitHom R A) (incl₂ R A t) =
      (incl R).toLinearMap.rTensor R (counit.lTensor A t) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

lemma map_id_counitHom_diff₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (.id R T) (counitHom R A) (diff₂ R A t) =
      (diff R).rTensor R (counit.lTensor A t) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

/-- **`T(A)` is a bialgebra** when `A` is a commutative Hopf algebra. -/
noncomputable instance instBialgebra : Bialgebra R T :=
  Bialgebra.ofAlgHom (comulHom R A) (counitHom R A) comulHom_coassoc
    (by
      refine hom_ext (R := R) (fun a => ?_) (fun a => ?_)
      · rw [AlgHom.comp_apply, comulHom_incl, map_counitHom_id_incl₂, rTensor_counit_comul]
        simp
      · rw [AlgHom.comp_apply, comulHom_diff, map_counitHom_id_diff₂, rTensor_counit_comul]
        simp)
    (by
      refine hom_ext (R := R) (fun a => ?_) (fun a => ?_)
      · rw [AlgHom.comp_apply, comulHom_incl, map_id_counitHom_incl₂, lTensor_counit_comul]
        simp
      · rw [AlgHom.comp_apply, comulHom_diff, map_id_counitHom_diff₂, lTensor_counit_comul]
        simp)

lemma comul_incl (a : A) : comul (R := R) (incl R a) = incl₂ R A (comul a) := comulHom_incl a

lemma comul_diff (a : A) : comul (R := R) (diff R a) = diff₂ R A (comul a) := comulHom_diff a

lemma counit_incl (a : A) : counit (R := R) (incl R a) = counit (R := R) a := counitHom_incl a

lemma counit_diff (a : A) : counit (R := R) (diff R a) = 0 := counitHom_diff a

/-! ### The antipode -/

variable (R A) in
/-- The antipode of a commutative Hopf algebra, as an algebra map. -/
noncomputable def antipodeHom : A →ₐ[R] A :=
  AlgHom.ofLinearMap (HopfAlgebra.antipode R) HopfAlgebra.antipode_one fun a b => by
    rw [MathlibExt.HopfAntipodeAntimul.antipode_mul, mul_comm]

variable (R A) in
/-- The antipode of `T(A)`: `ℓ a ↦ ℓ (S a)`, `d a ↦ d (S a)`. -/
noncomputable def antipodeT : T →ₐ[R] T :=
  lift ((incl R).comp (antipodeHom R A)) (diff R ∘ₗ (antipodeHom R A).toLinearMap) fun a b => by
    simp [diff_mul]

@[simp] lemma antipodeT_incl (a : A) :
    antipodeT R A (incl R a) = incl R (HopfAlgebra.antipode R a) := by
  simp [antipodeT, antipodeHom]

@[simp] lemma antipodeT_diff (a : A) :
    antipodeT R A (diff R a) = diff R (HopfAlgebra.antipode R a) := by
  simp [antipodeT, antipodeHom]

lemma lift_antipodeT_id (t : A ⊗[R] A) :
    Algebra.TensorProduct.lift (antipodeT R A) (.id R T) (fun _ => .all _) (incl₂ R A t) =
        incl R (LinearMap.mul' R A ((HopfAlgebra.antipode R).rTensor A t)) ∧
      Algebra.TensorProduct.lift (antipodeT R A) (.id R T) (fun _ => .all _) (diff₂ R A t) =
        diff R (LinearMap.mul' R A ((HopfAlgebra.antipode R).rTensor A t)) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx.1, hx.2, hy.1, hy.2, and_self]
  | tmul a b => constructor <;> simp [diff_mul, mul_comm, add_comm]

lemma lift_id_antipodeT (t : A ⊗[R] A) :
    Algebra.TensorProduct.lift (.id R T) (antipodeT R A) (fun _ _ => .all _ _) (incl₂ R A t) =
        incl R (LinearMap.mul' R A ((HopfAlgebra.antipode R).lTensor A t)) ∧
      Algebra.TensorProduct.lift (.id R T) (antipodeT R A) (fun _ _ => .all _ _) (diff₂ R A t) =
        diff R (LinearMap.mul' R A ((HopfAlgebra.antipode R).lTensor A t)) := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx.1, hx.2, hy.1, hy.2, and_self]
  | tmul a b => constructor <;> simp [diff_mul, mul_comm, add_comm]

/-- **`T(A)` is a Hopf algebra** when `A` is a commutative Hopf algebra: for `A = 𝒪(G)` it is
the coordinate Hopf algebra of the tangent group. -/
noncomputable instance instHopfAlgebra : HopfAlgebra R T :=
  HopfAlgebra.ofAlgHom (antipodeT R A)
    (by
      refine hom_ext (R := R) (fun a => ?_) (fun a => ?_)
      · change Algebra.TensorProduct.lift (antipodeT R A) (.id R T) (fun _ => .all _) (comul (R := R) (incl R a)) =
          algebraMap R T (counit (R := R) (incl R a))
        rw [comul_incl, (lift_antipodeT_id _).1, HopfAlgebra.mul_antipode_rTensor_comul_apply,
          counit_incl, AlgHom.commutes]
      · change Algebra.TensorProduct.lift (antipodeT R A) (.id R T) (fun _ => .all _) (comul (R := R) (diff R a)) =
          algebraMap R T (counit (R := R) (diff R a))
        rw [comul_diff, (lift_antipodeT_id _).2, HopfAlgebra.mul_antipode_rTensor_comul_apply,
          counit_diff, diff_algebraMap, map_zero])
    (by
      refine hom_ext (R := R) (fun a => ?_) (fun a => ?_)
      · change Algebra.TensorProduct.lift (.id R T) (antipodeT R A) (fun _ _ => .all _ _) (comul (R := R) (incl R a)) =
          algebraMap R T (counit (R := R) (incl R a))
        rw [comul_incl, (lift_id_antipodeT _).1, HopfAlgebra.mul_antipode_lTensor_comul_apply,
          counit_incl, AlgHom.commutes]
      · change Algebra.TensorProduct.lift (.id R T) (antipodeT R A) (fun _ _ => .all _ _) (comul (R := R) (diff R a)) =
          algebraMap R T (counit (R := R) (diff R a))
        rw [comul_diff, (lift_id_antipodeT _).2, HopfAlgebra.mul_antipode_lTensor_comul_apply,
          counit_diff, diff_algebraMap, map_zero])

lemma antipode_incl (a : A) : HopfAlgebra.antipode R (incl R a) =
    incl R (HopfAlgebra.antipode R a) := antipodeT_incl a

lemma antipode_diff (a : A) : HopfAlgebra.antipode R (diff R a) =
    diff R (HopfAlgebra.antipode R a) := antipodeT_diff a

/-! ### The split pair consists of Hopf maps -/

lemma map_retr_incl₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (retr R) (retr R) (incl₂ R A t) = t := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

lemma map_retr_diff₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (retr R) (retr R) (diff₂ R A t) = 0 := by
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, add_zero]
  | tmul a b => simp

variable (R A)

/-- **`ℓ` is a map of bialgebras**, hence of Hopf algebras. -/
noncomputable def inclHom : A →ₐc[R] T :=
  BialgHom.ofAlgHom (incl R) (by ext a; exact counit_incl a) (by ext a; exact (comul_incl a).symm)

/-- **`r` is a map of bialgebras**, hence of Hopf algebras. -/
noncomputable def retrHom : T →ₐc[R] A :=
  BialgHom.ofAlgHom (retr R)
    (by
      refine hom_ext (R := R) (fun a => ?_) (fun a => ?_)
      · change counit (R := R) (retr R (incl R a)) = counit (R := R) (incl R a)
        rw [retr_incl, counit_incl]
      · change counit (R := R) (retr R (diff R a)) = counit (R := R) (diff R a)
        rw [retr_diff, counit_diff, map_zero])
    (by
      refine hom_ext (R := R) (fun a => ?_) (fun a => ?_)
      · change Algebra.TensorProduct.map _ _ (comul (R := R) (incl R a)) =
          comul (R := R) (retr R (incl R a))
        rw [retr_incl, comul_incl, map_retr_incl₂]
      · change Algebra.TensorProduct.map _ _ (comul (R := R) (diff R a)) =
          comul (R := R) (retr R (diff R a))
        rw [retr_diff, comul_diff, map_retr_diff₂, map_zero])

/-- **The tangent algebra splits over `A` as a Hopf algebra**: `r ∘ ℓ = id`, with `ℓ` and `r`
both maps of bialgebras. -/
theorem retrHom_comp_inclHom : (retrHom R A).comp (inclHom R A) = BialgHom.id R A := by
  ext a
  exact retr_incl R a

variable {R A}

@[simp] lemma inclHom_apply (a : A) : inclHom R A a = incl R a := rfl

@[simp] lemma retrHom_apply (x : T) : retrHom R A x = retr R x := rfl

end Hopf

section Tower

variable (R : Type u) [CommRing R]

/-- A commutative Hopf algebra over `R`, bundled so that the tower can be defined by recursion. -/
structure CommHopf where
  /-- The underlying type. -/
  carrier : Type v
  [commRing : CommRing carrier]
  [hopf : HopfAlgebra R carrier]

attribute [instance] CommHopf.commRing CommHopf.hopf

variable {R}

/-- One step of the tower: `B ↦ T(B)`. -/
noncomputable def CommHopf.tangent (B : CommHopf.{u, v} R) : CommHopf.{u, v} R :=
  ⟨TangentAlgebra R B.carrier⟩

/-- **The brane tower** `A₀ = A`, `Aₙ₊₁ = T(Aₙ)`; every level is a commutative Hopf algebra. -/
noncomputable def tower (A : CommHopf.{u, v} R) : ℕ → CommHopf.{u, v} R
  | 0 => A
  | n + 1 => (tower A n).tangent

/-- The ascent `ℓₙ₊₁ : Aₙ → Aₙ₊₁`, a map of bialgebras. -/
noncomputable def towerIncl (A : CommHopf.{u, v} R) (n : ℕ) :
    (tower A n).carrier →ₐc[R] (tower A (n + 1)).carrier := inclHom R (tower A n).carrier

/-- The restriction `rₙ₊₁ : Aₙ₊₁ → Aₙ`, a map of bialgebras. -/
noncomputable def towerRetr (A : CommHopf.{u, v} R) (n : ℕ) :
    (tower A (n + 1)).carrier →ₐc[R] (tower A n).carrier := retrHom R (tower A n).carrier

/-- **Every level of the tower is a direct summand of the next**: `rₙ₊₁ ∘ ℓₙ₊₁ = id`. -/
theorem towerRetr_towerIncl (A : CommHopf.{u, v} R) (n : ℕ) (a : (tower A n).carrier) :
    towerRetr A n (towerIncl A n a) = a := retr_incl R a

/-- The restriction commutes with the antipodes. -/
theorem towerRetr_antipode (A : CommHopf.{u, v} R) (n : ℕ) (x : (tower A (n + 1)).carrier) :
    towerRetr A n (HopfAlgebra.antipode R x) = HopfAlgebra.antipode R (towerRetr A n x) := by
  have h : (retr R).comp (antipodeT R (tower A n).carrier) =
      (antipodeHom R (tower A n).carrier).comp (retr R) :=
    hom_ext (fun a => by simp [antipodeHom]) (fun a => by simp [antipodeHom])
  exact DFunLike.congr_fun h x

/-- The ascent commutes with the antipodes. -/
theorem towerIncl_antipode (A : CommHopf.{u, v} R) (n : ℕ) (a : (tower A n).carrier) :
    towerIncl A n (HopfAlgebra.antipode R a) = HopfAlgebra.antipode R (towerIncl A n a) :=
  (antipode_incl a).symm

end Tower

end TangentAlgebra
