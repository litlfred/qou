/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.TrivSqZeroExt.Basic
import MathlibExt.TangentHopfAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Simplicial structure on the iterated tangent algebras

The tangent tower `A₀ = A`, `Aₙ₊₁ = T(Aₙ)` has one ascent `ℓₙ₊₁` and one restriction `rₙ₊₁` at
each step. This file separates two questions.

* **The pair `(ℓ, r)` is not cosimplicial.** If cofaces act on the tower by `ℓ` and
  codegeneracies by `r`, the identity `σ¹ δ⁰ = δ⁰ σ⁰` on level one reads `r₂ ℓ₂ = ℓ₁ r₁`. The left
  side is the identity and the right side kills the differentials, so the identity holds exactly
  when `Ω[A⁄R] = 0` (`tower_mixed_identity_iff`). Index bookkeeping in a second factor, such as a
  Čech nerve, does not help (`no_cosimplicial_of_kaehler`).
* **The tangent algebra is a comonad.** `T` is functorial (`map`), `r : T(A) → A` is a counit, and
  `lift₂ : T(A) → T(T(A))`, `d a ↦ d(ℓ a) + ℓ(d a)`, is a coassociative comultiplication
  (`retr_comp_lift₂`, `map_retr_comp_lift₂`, `lift₂_coassoc`). On points it is the addition of
  the two tangent vectors, `T²X → TX`. For a Hopf algebra `lift₂` is a map of bialgebras
  (`lift₂Hom`).
-/

open TensorProduct Coalgebra

universe u v

namespace TangentAlgebra

/-- The square-zero truncation `Sym(M) → S ⊕ M` shows that `M → Sym(M)` is injective, for a
module with the central right action. -/
private lemma ι_injective_aux (S M : Type*) [CommRing S] [AddCommGroup M] [Module S M]
    [Module Sᵐᵒᵖ M] [IsCentralScalar S M] : Function.Injective (SymmetricAlgebra.ι S M) := by
  intro x y h
  have h' := congrArg (SymmetricAlgebra.lift (TrivSqZeroExt.inrHom S M)) h
  rw [SymmetricAlgebra.lift_ι_apply, SymmetricAlgebra.lift_ι_apply] at h'
  exact TrivSqZeroExt.inr_injective h'

/-- A module embeds in its symmetric algebra. -/
lemma symmetricAlgebra_ι_injective (S M : Type*) [CommRing S] [AddCommGroup M] [Module S M] :
    Function.Injective (SymmetricAlgebra.ι S M) := by
  letI : Module Sᵐᵒᵖ M := Module.compHom M ((RingHom.id S).fromOpposite mul_comm)
  haveI : IsCentralScalar S M := ⟨fun _ _ => rfl⟩
  exact ι_injective_aux S M

section Algebra

variable (R : Type u) {A B C : Type v} [CommRing R] [CommRing A] [Algebra R A]
  [CommRing B] [Algebra R B] [CommRing C] [Algebra R C]

/-! ### The pair `(ℓ, r)` -/

variable {R}

/-- `d a` vanishes in `T(A)` only if it vanishes in `Ω[A⁄R]`. -/
lemma diff_eq_zero_iff (a : A) : diff R a = 0 ↔ KaehlerDifferential.D R A a = 0 :=
  ⟨fun h => symmetricAlgebra_ι_injective A _ (h.trans (map_zero _).symm),
    fun h => by simp [diff, h]⟩

/-- `ℓ ∘ r = id` only when there are no differentials. -/
theorem incl_comp_retr_eq_id_iff :
    (incl R).comp (retr R) = AlgHom.id R (TangentAlgebra R A) ↔ Subsingleton (Ω[A⁄R]) := by
  constructor
  · intro h
    have hD : ∀ a : A, KaehlerDifferential.D R A a = 0 := fun a => by
      have := DFunLike.congr_fun h (diff R a)
      rw [AlgHom.comp_apply, retr_diff, map_zero, AlgHom.id_apply] at this
      exact (diff_eq_zero_iff a).mp this.symm
    have hspan := KaehlerDifferential.span_range_derivation R A
    have hrange : Set.range (KaehlerDifferential.D R A) ⊆ {0} := by
      rintro _ ⟨a, rfl⟩
      exact hD a
    rw [eq_bot_iff.mpr ((Submodule.span_mono hrange).trans (by simp))] at hspan
    exact (Submodule.subsingleton_iff A).mp (subsingleton_of_bot_eq_top hspan)
  · intro h
    refine hom_ext (fun a => by simp) (fun a => ?_)
    rw [AlgHom.comp_apply, retr_diff, map_zero, AlgHom.id_apply]
    exact ((diff_eq_zero_iff a).mpr (Subsingleton.elim _ _)).symm

/-- **The mixed cosimplicial identity on the tower.** The tower component of `σ¹ δ⁰ = δ⁰ σ⁰` on
level one is `r₂ ∘ ℓ₂ = ℓ₁ ∘ r₁`; it holds exactly when `Ω[A⁄R] = 0`. -/
theorem tower_mixed_identity_iff :
    (retr R (A := TangentAlgebra R A)).comp (incl R) = (incl R (A := A)).comp (retr R) ↔
      Subsingleton (Ω[A⁄R]) := by
  rw [retr_comp_incl, eq_comm, incl_comp_retr_eq_id_iff]

/-- **No bookkeeping of indices repairs the pair `(ℓ, r)`.** Let the levels be `Aₙ × Cₙ`, with
cofaces `(ℓ, δᵢ)` and codegeneracies `(r, σⱼ)`, where the second factor is arbitrary, for example
a Čech nerve. If `Ω[A⁄R] ≠ 0` the identity `σ¹ δ⁰ = δ⁰ σ⁰` fails on level one. -/
theorem no_cosimplicial_of_kaehler [Nontrivial (Ω[A⁄R])] {C₀ C₁ C₂ : Type*} [Nonempty C₁]
    (δ₀ : C₀ → C₁) (δ₀' : C₁ → C₂) (σ₀ : C₁ → C₀) (σ₁ : C₂ → C₁) :
    Prod.map (retr R (A := TangentAlgebra R A)) σ₁ ∘ Prod.map (incl R) δ₀' ≠
      Prod.map (incl R (A := A)) δ₀ ∘ Prod.map (retr R) σ₀ := by
  intro h
  refine not_subsingleton (Ω[A⁄R]) (tower_mixed_identity_iff.mp (AlgHom.ext fun x => ?_))
  obtain ⟨c⟩ := ‹Nonempty C₁›
  exact congrArg Prod.fst (congrFun h (x, c))

/-! ### Functoriality -/

/-- `T(f) : T(A) → T(B)`, with `ℓ a ↦ ℓ (f a)` and `d a ↦ d (f a)`. -/
noncomputable def map (f : A →ₐ[R] B) : TangentAlgebra R A →ₐ[R] TangentAlgebra R B :=
  lift ((incl R).comp f) (diff R ∘ₗ f.toLinearMap) fun a b => by simp [diff_mul]

@[simp] lemma map_incl (f : A →ₐ[R] B) (a : A) : map f (incl R a) = incl R (f a) := by simp [map]

@[simp] lemma map_diff (f : A →ₐ[R] B) (a : A) : map f (diff R a) = diff R (f a) := by simp [map]

theorem map_id : map (AlgHom.id R A) = AlgHom.id R (TangentAlgebra R A) :=
  hom_ext (fun a => by simp) (fun a => by simp)

theorem map_comp (g : B →ₐ[R] C) (f : A →ₐ[R] B) : map (g.comp f) = (map g).comp (map f) :=
  hom_ext (fun a => by simp) (fun a => by simp)

/-- `r` is natural. -/
theorem retr_natural (f : A →ₐ[R] B) : (retr R).comp (map f) = f.comp (retr R) :=
  hom_ext (fun a => by simp) (fun a => by simp)

/-! ### The comultiplication -/

variable (R A) in
/-- `T(A) → T(T(A))`, `ℓ a ↦ ℓ(ℓ a)`, `d a ↦ d(ℓ a) + ℓ(d a)`: pull-back along the addition of the
two tangent vectors `T²X → TX`. -/
noncomputable def lift₂ : TangentAlgebra R A →ₐ[R] TangentAlgebra R (TangentAlgebra R A) :=
  lift ((incl R).comp (incl R))
    (diff R ∘ₗ (incl R).toLinearMap + (incl R).toLinearMap ∘ₗ diff R) fun a b => by
    simp [diff_mul]; ring

@[simp] lemma lift₂_incl (a : A) : lift₂ R A (incl R a) = incl R (incl R a) := by simp [lift₂]

@[simp] lemma lift₂_diff (a : A) :
    lift₂ R A (diff R a) = diff R (incl R a) + incl R (diff R a) := by simp [lift₂]

/-- `lift₂` is natural. -/
theorem lift₂_natural (f : A →ₐ[R] B) :
    (map (map f)).comp (lift₂ R A) = (lift₂ R B).comp (map f) :=
  hom_ext (fun a => by simp) (fun a => by simp)

/-- First counit law of the tangent comonad. -/
theorem retr_comp_lift₂ : (retr R).comp (lift₂ R A) = AlgHom.id R (TangentAlgebra R A) :=
  hom_ext (fun a => by simp) (fun a => by simp)

/-- Second counit law of the tangent comonad. -/
theorem map_retr_comp_lift₂ :
    (map (retr R)).comp (lift₂ R A) = AlgHom.id R (TangentAlgebra R A) :=
  hom_ext (fun a => by simp) (fun a => by simp)

/-- **Coassociativity of the tangent comonad.** -/
theorem lift₂_coassoc :
    (map (lift₂ R A)).comp (lift₂ R A) = (lift₂ R (TangentAlgebra R A)).comp (lift₂ R A) :=
  hom_ext (fun a => by simp) (fun a => by simp [add_assoc])

end Algebra

section Hopf

variable (R : Type u) (A : Type v) [CommRing R] [CommRing A] [HopfAlgebra R A]

lemma map_lift₂_incl₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (lift₂ R A) (lift₂ R A) (incl₂ R A t) =
      incl₂ R (TangentAlgebra R A) (incl₂ R A t) := by
  induction t with
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul a b => simp

lemma map_lift₂_diff₂ (t : A ⊗[R] A) :
    Algebra.TensorProduct.map (lift₂ R A) (lift₂ R A) (diff₂ R A t) =
      diff₂ R (TangentAlgebra R A) (incl₂ R A t) + incl₂ R (TangentAlgebra R A) (diff₂ R A t) := by
  induction t with
  | add x y hx hy =>
    simp only [map_add, hx, hy]
    exact add_add_add_comm _ _ _ _
  | tmul a b =>
    simp only [diff₂_tmul, incl₂_tmul, map_add, Algebra.TensorProduct.map_tmul, lift₂_incl,
      lift₂_diff, add_tmul, tmul_add]
    exact add_add_add_comm _ _ _ _

lemma comul_lift₂_diff (a : A) : comul (R := R) (lift₂ R A (diff R a)) =
    diff₂ R (TangentAlgebra R A) (incl₂ R A (comul a)) +
      incl₂ R (TangentAlgebra R A) (diff₂ R A (comul a)) := by
  have h₁ : comul (R := R) (diff R (incl R a)) =
      diff₂ R (TangentAlgebra R A) (incl₂ R A (comul a)) :=
    (comul_diff _).trans (congrArg _ (comul_incl a))
  have h₂ : comul (R := R) (incl R (diff R a)) =
      incl₂ R (TangentAlgebra R A) (diff₂ R A (comul a)) :=
    (comul_incl _).trans (congrArg _ (comul_diff a))
  refine (congrArg _ (lift₂_diff a)).trans ?_
  exact (LinearMap.map_add _ _ _).trans (congrArg₂ (· + ·) h₁ h₂)

/-- **The comultiplication of the tangent comonad is a map of bialgebras**, so the comonad acts
on commutative Hopf algebras. -/
noncomputable def lift₂Hom :
    TangentAlgebra R A →ₐc[R] TangentAlgebra R (TangentAlgebra R A) :=
  BialgHom.ofAlgHom (lift₂ R A)
    (by
      refine hom_ext (fun a => ?_) (fun a => ?_)
      · change counit (R := R) (lift₂ R A (incl R a)) = counit (R := R) (incl R a)
        rw [lift₂_incl, counit_incl]
      · change counit (R := R) (lift₂ R A (diff R a)) = counit (R := R) (diff R a)
        rw [lift₂_diff, map_add, counit_diff, counit_incl, counit_diff, add_zero])
    (by
      refine hom_ext (fun a => ?_) (fun a => ?_)
      · change Algebra.TensorProduct.map _ _ (comul (R := R) (incl R a)) =
          comul (R := R) (lift₂ R A (incl R a))
        rw [lift₂_incl, comul_incl, comul_incl, comul_incl, map_lift₂_incl₂]
      · exact (congrArg _ (comul_diff a)).trans
          ((map_lift₂_diff₂ R A _).trans (comul_lift₂_diff R A a).symm))

end Hopf

end TangentAlgebra
