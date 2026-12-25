import MathlibExt.DualQuasiBialgebra.ComoduleAlgebra
import MathlibExt.DualQuasiBialgebra.Quasitriangular

/-!
# Tensor products of comodules over a dual quasi-bialgebra

The product of a dual quasi-bialgebra `H` makes the tensor product of two `H`-comodules an
`H`-comodule. The associator `(v ⊗ w) ⊗ u ↦ v₀ ⊗ (w₀ ⊗ u₀) φ(v₁, w₁, u₁)` is a map of comodules and
satisfies the pentagon and triangle identities. A dual quasitriangular structure `𝓡` gives the
braiding `v ⊗ w ↦ w₀ ⊗ v₀ 𝓡(v₁, w₁)`, which satisfies the hexagon identities.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2
(arXiv:math/9802116).
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

section MapMap

variable {R M₁ M₂ M₃ N₁ N₂ N₃ : Type*} [CommRing R] [AddCommGroup M₁] [Module R M₁]
  [AddCommGroup M₂] [Module R M₂] [AddCommGroup M₃] [Module R M₃] [AddCommGroup N₁] [Module R N₁]
  [AddCommGroup N₂] [Module R N₂] [AddCommGroup N₃] [Module R N₃]

theorem map_map_apply (f' : M₂ →ₗ[R] M₃) (g' : N₂ →ₗ[R] N₃) (f : M₁ →ₗ[R] M₂) (g : N₁ →ₗ[R] N₂)
    (t : M₁ ⊗[R] N₁) : TensorProduct.map f' g' (TensorProduct.map f g t) =
      TensorProduct.map (f' ∘ₗ f) (g' ∘ₗ g) t := by
  rw [TensorProduct.map_comp, LinearMap.comp_apply]

end MapMap

namespace Coaction

variable {R C D E V W U : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup E] [Module R E] [Coalgebra R E]
  [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U]

/-- The coaction pushed forward along a coalgebra map. -/
noncomputable def push (A : Coaction R C V) (g : C →ₗc[R] D) : Coaction R D V where
  ρ := TensorProduct.map LinearMap.id g.toLinearMap ∘ₗ A.ρ
  coassoc v := by
    have h1 : (TensorProduct.assoc R V D D).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.map LinearMap.id g.toLinearMap ∘ₗ A.ρ) LinearMap.id ∘ₗ
          TensorProduct.map LinearMap.id g.toLinearMap =
        TensorProduct.map LinearMap.id (TensorProduct.map g.toLinearMap g.toLinearMap) ∘ₗ
          (TensorProduct.assoc R V C C).toLinearMap ∘ₗ TensorProduct.map A.ρ LinearMap.id := by
      refine TensorProduct.ext' fun v c => ?_
      change TensorProduct.assoc R V D D (TensorProduct.map LinearMap.id g.toLinearMap (A.ρ v) ⊗ₜ g c) =
        TensorProduct.map LinearMap.id (TensorProduct.map g.toLinearMap g.toLinearMap)
          (TensorProduct.assoc R V C C (A.ρ v ⊗ₜ c))
      generalize A.ρ v = t
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul a b => rfl
    refine (LinearMap.congr_fun h1 (A.ρ v)).trans ((congrArg _ (A.coassoc v)).trans ?_)
    refine (map_map_apply _ _ _ _ _).trans (Eq.trans ?_ (map_map_apply _ _ _ _ _).symm)
    rw [g.map_comp_comul]
  rid_counit v := by
    refine Eq.trans (congrArg _ ?_) (A.rid_counit v)
    rw [LinearMap.comp_apply, map_map_apply, g.counit_comp]
    rfl

theorem covariant_push (A : Coaction R C V) (g : C →ₗc[R] D) :
    A.Covariant (A.push g) LinearMap.id g := fun _ => rfl

theorem Covariant.comp {A : Coaction R C V} {B : Coaction R D W} {K : Coaction R E U}
    {f : V →ₗ[R] W} {g : C →ₗc[R] D} {f' : W →ₗ[R] U} {g' : D →ₗc[R] E} (h' : B.Covariant K f' g')
    (h : A.Covariant B f g) : A.Covariant K (f' ∘ₗ f) (g'.comp g) := fun v => by
  rw [LinearMap.comp_apply, h', h, map_map_apply]
  rfl

/-- Composition of maps of comodules over one coalgebra. -/
theorem Covariant.trans {A : Coaction R C V} {B : Coaction R C W} {K : Coaction R C U}
    {f : V →ₗ[R] W} {f' : W →ₗ[R] U} (h : A.Covariant B f (CoalgHom.id R C))
    (h' : B.Covariant K f' (CoalgHom.id R C)) : A.Covariant K (f' ∘ₗ f) (CoalgHom.id R C) :=
  fun v => by
    rw [LinearMap.comp_apply, h', h, map_map_apply]
    rfl

/-- Pushing forward a covariant map. -/
theorem Covariant.push {C' D' : Type*} [AddCommGroup C'] [Module R C'] [Coalgebra R C']
    [AddCommGroup D'] [Module R D'] [Coalgebra R D'] {A : Coaction R C V} {B : Coaction R D W}
    {f : V →ₗ[R] W} {g : C →ₗc[R] D} (h : A.Covariant B f g) {p : C →ₗc[R] C'} {p' : D →ₗc[R] D'}
    {g' : C' →ₗc[R] D'} (hg : g'.comp p = p'.comp g) : (A.push p).Covariant (B.push p') f g' :=
  fun v => by
    change TensorProduct.map LinearMap.id p'.toLinearMap (B.ρ (f v)) =
      TensorProduct.map f g'.toLinearMap (TensorProduct.map LinearMap.id p.toLinearMap (A.ρ v))
    have hg' : g'.toLinearMap ∘ₗ p.toLinearMap = p'.toLinearMap ∘ₗ g.toLinearMap :=
      congrArg CoalgHom.toLinearMap hg
    rw [h, map_map_apply, map_map_apply, hg', LinearMap.id_comp, LinearMap.comp_id]

/-- The inverse of a covariant bijection over the identity is covariant. -/
theorem Covariant.symm {A : Coaction R C V} {B : Coaction R C W} {e : V ≃ₗ[R] W}
    (h : A.Covariant B e.toLinearMap (CoalgHom.id R C)) :
    B.Covariant A e.symm.toLinearMap (CoalgHom.id R C) := fun w => by
  have h1 := h (e.symm w)
  rw [LinearEquiv.coe_coe, e.apply_symm_apply] at h1
  rw [h1, map_map_apply, LinearEquiv.symm_comp]
  exact (LinearMap.congr_fun TensorProduct.map_id _).symm

/-- The action of an invertible functional, as a linear equivalence. -/
noncomputable def actEquiv (A : Coaction R C V) (u : (Functional R C)ˣ) : V ≃ₗ[R] V :=
  LinearEquiv.ofLinear (A.act u.1) (A.act (u⁻¹).1)
    (LinearMap.ext fun v => by
      rw [LinearMap.comp_apply, ← act_mul, Units.mul_inv, act_one, LinearMap.id_apply])
    (LinearMap.ext fun v => by
      rw [LinearMap.comp_apply, ← act_mul, Units.inv_mul, act_one, LinearMap.id_apply])

theorem act_act₃ (A : Coaction R C V) (u v w : (Functional R C)ˣ) (x : V) :
    A.act u.1 (A.act v.1 (A.act w.1 x)) = A.act (u * v * w).1 x := by
  rw [Units.val_mul, Units.val_mul, act_mul, act_mul]

theorem act_push (A : Coaction R C V) (g : C →ₗc[R] D) (u : Functional R D) :
    (A.push g).act u = A.act (pull g u) :=
  LinearMap.ext fun v => ((A.covariant_push g).map_act u v).symm

/-- `u` acts as a covariant map over its coinner automorphism. -/
theorem covariant_act (A : Coaction R C V) (u : (Functional R C)ˣ) :
    A.Covariant A (A.act u.1) (coinner u) := A.ρ_act_units u

end Coaction

open Coaction

variable {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]
  (Q : DualQuasiBialgebra R H) {V W U Z : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W]
  [Module R W] [AddCommGroup U] [Module R U] [AddCommGroup Z] [Module R Z]
  (A : Coaction R H V) (B : Coaction R H W) (K : Coaction R H U) (L : Coaction R H Z)

/-- The tensor product of two comodules. -/
noncomputable def tens : Coaction R H (V ⊗[R] W) := (A.tensor B).push Q.mul

/-- The associator `(v ⊗ w) ⊗ u ↦ v₀ ⊗ (w₀ ⊗ u₀) φ(v₁, w₁, u₁)`. -/
noncomputable def assocEquiv : (V ⊗[R] W) ⊗[R] U ≃ₗ[R] V ⊗[R] (W ⊗[R] U) :=
  (TensorProduct.assoc R V W U).trans ((A.tensor (B.tensor K)).actEquiv Q.φ)

theorem assocEquiv_symm_apply (t : V ⊗[R] (W ⊗[R] U)) :
    assocEquiv Q A B K ((TensorProduct.assoc R V W U).symm t) =
      (A.tensor (B.tensor K)).act Q.φ.1 t := by
  change (A.tensor (B.tensor K)).act Q.φ.1 (TensorProduct.assoc R V W U _) = _
  rw [LinearEquiv.apply_symm_apply]

/-- Quasi-associativity: the two bracketings differ by the coinner automorphism of `φ`. -/
theorem right_comp_coinner : (Q.mul.comp (right₃ Q.mul)).comp (coinner Q.φ) =
    Q.mul.comp (left₃ Q.mul) := by
  ext t
  have h := Q.quasi_assoc (actL (Q.φ⁻¹).1 t)
  rw [← actL_mul, Units.inv_mul, actL_one, ← actL_actR] at h
  exact h

theorem covariant_left : (A.tensor (B.tensor K)).Covariant (tens Q (tens Q A B) K)
    (TensorProduct.assoc R V W U).symm.toLinearMap (Q.mul.comp (left₃ Q.mul)) := by
  have h := (((A.tensor B).covariant_push Q.mul).tensor K.covariant_id).comp (covariant_assoc A B K)
  have h' := ((tens Q A B).tensor K).covariant_push Q.mul |>.comp h
  rw [TensorProduct.map_id, LinearMap.id_comp, LinearMap.id_comp] at h'
  exact h'

theorem covariant_right : (A.tensor (B.tensor K)).Covariant (tens Q A (tens Q B K))
    LinearMap.id (Q.mul.comp (right₃ Q.mul)) := by
  have h := A.covariant_id.tensor ((B.tensor K).covariant_push Q.mul)
  have h' := (A.tensor (tens Q B K)).covariant_push Q.mul |>.comp h
  rw [TensorProduct.map_id, LinearMap.id_comp] at h'
  exact h'

/-- The associator is a map of comodules. -/
theorem covariant_assocEquiv : (tens Q (tens Q A B) K).Covariant (tens Q A (tens Q B K))
    (assocEquiv Q A B K).toLinearMap (CoalgHom.id R H) := by
  intro x
  obtain ⟨y, rfl⟩ := (TensorProduct.assoc R V W U).symm.surjective x
  have h1 := (covariant_right Q A B K).comp ((A.tensor (B.tensor K)).covariant_act Q.φ) y
  rw [right_comp_coinner, LinearMap.id_comp] at h1
  have h2 := covariant_left Q A B K y
  rw [LinearEquiv.coe_coe] at h2
  rw [LinearEquiv.coe_coe, assocEquiv_symm_apply, h1, h2, map_map_apply]
  exact congrArg (fun f => TensorProduct.map f _ _)
    (LinearMap.ext fun t => (assocEquiv_symm_apply Q A B K t).symm)

/-- The associator on a tensor product whose first factor is a product. -/
theorem act_tens_left (u : Functional R (H ⊗[R] (H ⊗[R] H))) :
    ((tens Q A B).tensor (K.tensor L)).act u =
      ((A.tensor B).tensor (K.tensor L)).act (pull (tmap Q.mul (CoalgHom.id R (H ⊗[R] H))) u) := by
  have h := ((A.tensor B).covariant_push Q.mul).tensor (K.tensor L).covariant_id
  rw [TensorProduct.map_id] at h
  exact LinearMap.ext fun t => (h.map_act u t).symm

theorem act_tens_mid (u : Functional R (H ⊗[R] (H ⊗[R] H))) :
    (A.tensor ((tens Q B K).tensor L)).act u =
      (A.tensor ((B.tensor K).tensor L)).act
        (pull (tmap (CoalgHom.id R H) (tmap Q.mul (CoalgHom.id R H))) u) := by
  have h := A.covariant_id.tensor (((B.tensor K).covariant_push Q.mul).tensor L.covariant_id)
  rw [TensorProduct.map_id, TensorProduct.map_id] at h
  exact LinearMap.ext fun t => (h.map_act u t).symm

theorem act_tens_right (u : Functional R (H ⊗[R] (H ⊗[R] H))) :
    (A.tensor (B.tensor (tens Q K L))).act u =
      (A.tensor (B.tensor (K.tensor L))).act (pull (face₃ Q.mul) u) := by
  have h := A.covariant_id.tensor (B.covariant_id.tensor ((K.tensor L).covariant_push Q.mul))
  rw [TensorProduct.map_id, TensorProduct.map_id] at h
  exact LinearMap.ext fun t => (h.map_act u t).symm

section Pentagon

/-- `v ⊗ (w ⊗ (u ⊗ z)) ↦ v ⊗ ((w ⊗ u) ⊗ z)`. -/
noncomputable def regroup₂ (R V W U Z : Type*) [CommRing R] [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U] [AddCommGroup Z] [Module R Z] :
    V ⊗[R] (W ⊗[R] (U ⊗[R] Z)) →ₗ[R] V ⊗[R] ((W ⊗[R] U) ⊗[R] Z) :=
  TensorProduct.map LinearMap.id (TensorProduct.assoc R W U Z).symm.toLinearMap

/-- `v ⊗ (w ⊗ (u ⊗ z)) ↦ (v ⊗ (w ⊗ u)) ⊗ z`. -/
noncomputable def regroup₁ (R V W U Z : Type*) [CommRing R] [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U] [AddCommGroup Z] [Module R Z] :
    V ⊗[R] (W ⊗[R] (U ⊗[R] Z)) →ₗ[R] (V ⊗[R] (W ⊗[R] U)) ⊗[R] Z :=
  (TensorProduct.assoc R V (W ⊗[R] U) Z).symm.toLinearMap ∘ₗ regroup₂ R V W U Z

theorem covariant_regroup₂ : (A.tensor (B.tensor (K.tensor L))).Covariant
    (A.tensor ((B.tensor K).tensor L)) (regroup₂ R V W U Z)
      (tmap (CoalgHom.id R H) (assocInv R H H H)) :=
  A.covariant_id.tensor (covariant_assoc B K L)

theorem covariant_regroup₁ : (A.tensor (B.tensor (K.tensor L))).Covariant
    ((A.tensor (B.tensor K)).tensor L) (regroup₁ R V W U Z) (split₄ R H) :=
  (covariant_assoc A (B.tensor K) L).comp (covariant_regroup₂ A B K L)

theorem pentagon₄ (x : V ⊗[R] (W ⊗[R] (U ⊗[R] Z))) :
    TensorProduct.map (assocEquiv Q A B K).toLinearMap LinearMap.id
      ((TensorProduct.assoc R (V ⊗[R] W) U Z).symm
        ((TensorProduct.assoc R V W (U ⊗[R] Z)).symm x)) =
      regroup₁ R V W U Z
        ((A.tensor (B.tensor (K.tensor L))).act (pull (face₄ R H) Q.φ.1) x) := by
  have e : (TensorProduct.assoc R (V ⊗[R] W) U Z).symm
      ((TensorProduct.assoc R V W (U ⊗[R] Z)).symm x) =
      TensorProduct.map (TensorProduct.assoc R V W U).symm.toLinearMap LinearMap.id
        (regroup₁ R V W U Z x) :=
    LinearMap.congr_fun (f := (TensorProduct.assoc R (V ⊗[R] W) U Z).symm.toLinearMap ∘ₗ
      (TensorProduct.assoc R V W (U ⊗[R] Z)).symm.toLinearMap)
      (g := TensorProduct.map (TensorProduct.assoc R V W U).symm.toLinearMap LinearMap.id ∘ₗ
        regroup₁ R V W U Z) (by ext; rfl) x
  have e' : (assocEquiv Q A B K).toLinearMap ∘ₗ (TensorProduct.assoc R V W U).symm.toLinearMap =
      (A.tensor (B.tensor K)).act Q.φ.1 := LinearMap.ext (assocEquiv_symm_apply Q A B K)
  have e'' : (dropR R (H ⊗[R] (H ⊗[R] H)) H).comp (split₄ R H) = face₄ R H :=
    hom_ext₄ fun a b c d => (face₄_tmul a b c d).symm
  rw [e, map_map_apply, e', LinearMap.id_comp, ← Coaction.act_dropR (A.tensor (B.tensor K)) L,
    ← (covariant_regroup₁ A B K L).map_act, ← pull_comp, e'']

theorem pentagon₂ (x : V ⊗[R] (W ⊗[R] (U ⊗[R] Z))) :
    assocEquiv Q A (tens Q B K) L (regroup₁ R V W U Z x) =
      regroup₂ R V W U Z
        ((A.tensor (B.tensor (K.tensor L))).act (pull (face₂ Q.mul) Q.φ.1) x) := by
  have e : (tmap (CoalgHom.id R H) (tmap Q.mul (CoalgHom.id R H))).comp
      (tmap (CoalgHom.id R H) (assocInv R H H H)) = face₂ Q.mul := hom_ext₄ fun _ _ _ _ => rfl
  rw [regroup₁, LinearMap.comp_apply, LinearEquiv.coe_coe, assocEquiv_symm_apply, act_tens_mid,
    ← (covariant_regroup₂ A B K L).map_act, ← pull_comp, e]

theorem pentagon₀ (x : V ⊗[R] (W ⊗[R] (U ⊗[R] Z))) :
    TensorProduct.map LinearMap.id (assocEquiv Q B K L).toLinearMap (regroup₂ R V W U Z x) =
      (A.tensor (B.tensor (K.tensor L))).act (pull (face₀ R H) Q.φ.1) x := by
  have e' : (assocEquiv Q B K L).toLinearMap ∘ₗ (TensorProduct.assoc R W U Z).symm.toLinearMap =
      (B.tensor (K.tensor L)).act Q.φ.1 := LinearMap.ext (assocEquiv_symm_apply Q B K L)
  rw [regroup₂, map_map_apply, face₀, Coaction.act_dropL, e', LinearMap.id_comp]

theorem pentagon₁ (x : V ⊗[R] (W ⊗[R] (U ⊗[R] Z))) :
    assocEquiv Q (tens Q A B) K L ((TensorProduct.assoc R (V ⊗[R] W) U Z).symm
      ((TensorProduct.assoc R V W (U ⊗[R] Z)).symm x)) =
      (TensorProduct.assoc R V W (U ⊗[R] Z)).symm
        ((A.tensor (B.tensor (K.tensor L))).act (pull (face₁ Q.mul) Q.φ.1) x) := by
  rw [assocEquiv_symm_apply, act_tens_left]
  exact ((covariant_assoc A B (K.tensor L)).map_act _ x).symm

theorem pentagon_left (x : V ⊗[R] (W ⊗[R] (U ⊗[R] Z))) :
    TensorProduct.map LinearMap.id (assocEquiv Q B K L).toLinearMap
      (assocEquiv Q A (tens Q B K) L
        (TensorProduct.map (assocEquiv Q A B K).toLinearMap LinearMap.id
          ((TensorProduct.assoc R (V ⊗[R] W) U Z).symm
            ((TensorProduct.assoc R V W (U ⊗[R] Z)).symm x)))) =
      (A.tensor (B.tensor (K.tensor L))).act (pullUnits (face₀ R H) Q.φ *
        pullUnits (face₂ Q.mul) Q.φ * pullUnits (face₄ R H) Q.φ).1 x := by
  rw [pentagon₄, pentagon₂, pentagon₀, ← act_act₃]
  rfl

theorem pentagon_right (x : V ⊗[R] (W ⊗[R] (U ⊗[R] Z))) :
    assocEquiv Q A B (tens Q K L) (assocEquiv Q (tens Q A B) K L
      ((TensorProduct.assoc R (V ⊗[R] W) U Z).symm
        ((TensorProduct.assoc R V W (U ⊗[R] Z)).symm x))) =
      (A.tensor (B.tensor (K.tensor L))).act (pullUnits (face₃ Q.mul) Q.φ *
        pullUnits (face₁ Q.mul) Q.φ).1 x := by
  rw [pentagon₁, assocEquiv_symm_apply, act_tens_right, Units.val_mul, Coaction.act_mul]
  rfl

/-- The pentagon identity. -/
theorem pentagon (t : ((V ⊗[R] W) ⊗[R] U) ⊗[R] Z) :
    TensorProduct.map LinearMap.id (assocEquiv Q B K L).toLinearMap
      (assocEquiv Q A (tens Q B K) L
        (TensorProduct.map (assocEquiv Q A B K).toLinearMap LinearMap.id t)) =
      assocEquiv Q A B (tens Q K L) (assocEquiv Q (tens Q A B) K L t) := by
  obtain ⟨t, rfl⟩ := (TensorProduct.assoc R (V ⊗[R] W) U Z).symm.surjective t
  obtain ⟨x, rfl⟩ := (TensorProduct.assoc R V W (U ⊗[R] Z)).symm.surjective t
  rw [pentagon_left, pentagon_right, Q.cocycle]

end Pentagon

/-! ### The unit -/

/-- The trivial comodule. -/
noncomputable def unitCoaction : Coaction R H R where
  ρ := (TensorProduct.mk R R H).flip Q.one
  coassoc r := by
    change r ⊗ₜ[R] (Q.one ⊗ₜ[R] Q.one) = r ⊗ₜ[R] comul (R := R) Q.one
    rw [Q.comul_one]
  rid_counit r := by
    change counit (R := R) Q.one • r = r
    rw [Q.counit_one, one_smul]

theorem covariant_lid : (tens Q (unitCoaction Q) A).Covariant A (TensorProduct.lid R V).toLinearMap
    (CoalgHom.id R H) := by
  intro t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul r v =>
    change A.ρ (r • v) = TensorProduct.map _ _ (TensorProduct.map LinearMap.id Q.mul.toLinearMap
      (TensorProduct.tensorTensorTensorComm R R H V H ((r ⊗ₜ Q.one) ⊗ₜ A.ρ v)))
    rw [map_smul]
    generalize A.ρ v = t
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, smul_add, ha, hb]
    | tmul a h =>
      change r • (a ⊗ₜ[R] h) = (r • a) ⊗ₜ[R] Q.mul (Q.one ⊗ₜ h)
      rw [Q.one_mul, TensorProduct.smul_tmul']

theorem covariant_rid : (tens Q A (unitCoaction Q)).Covariant A (TensorProduct.rid R V).toLinearMap
    (CoalgHom.id R H) := by
  intro t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul v r =>
    change A.ρ (r • v) = TensorProduct.map _ _ (TensorProduct.map LinearMap.id Q.mul.toLinearMap
      (TensorProduct.tensorTensorTensorComm R V H R H (A.ρ v ⊗ₜ (r ⊗ₜ Q.one))))
    rw [map_smul]
    generalize A.ρ v = t
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, smul_add, ha, hb]
    | tmul a h =>
      change r • (a ⊗ₜ[R] h) = (r • a) ⊗ₜ[R] Q.mul (h ⊗ₜ Q.one)
      rw [Q.mul_one, TensorProduct.smul_tmul']

/-- The triangle identity. -/
theorem triangle (t : (V ⊗[R] R) ⊗[R] W) :
    TensorProduct.map LinearMap.id (TensorProduct.lid R W).toLinearMap
      (assocEquiv Q A (unitCoaction Q) B t) =
      TensorProduct.map (TensorProduct.rid R V).toLinearMap LinearMap.id t := by
  refine LinearMap.congr_fun (f := TensorProduct.map LinearMap.id
      (TensorProduct.lid R W).toLinearMap ∘ₗ (assocEquiv Q A (unitCoaction Q) B).toLinearMap)
    (g := TensorProduct.map (TensorProduct.rid R V).toLinearMap LinearMap.id)
    (TensorProduct.ext_threefold fun v r w => ?_) t
  change TensorProduct.map LinearMap.id (TensorProduct.lid R W).toLinearMap
    ((A.tensor ((unitCoaction Q).tensor B)).act Q.φ.1 (v ⊗ₜ (r ⊗ₜ w))) = (r • v) ⊗ₜ w
  have h1 := A.rid_counit v
  have h2 := B.rid_counit w
  conv_rhs => rw [← h1, ← h2]
  rw [Coaction.act_apply]
  change TensorProduct.map LinearMap.id (TensorProduct.lid R W).toLinearMap
    (TensorProduct.rid R _ (TensorProduct.map LinearMap.id Q.φ.1.lin
      (TensorProduct.tensorTensorTensorComm R V H (R ⊗[R] W) (H ⊗[R] H) (A.ρ v ⊗ₜ
        (TensorProduct.tensorTensorTensorComm R R H W H ((r ⊗ₜ Q.one) ⊗ₜ B.ρ w)))))) = _
  generalize A.ρ v = s
  generalize B.ρ w = t
  induction s with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, smul_add, ha, hb]
  | tmul a h =>
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
    | tmul b k =>
      change TensorProduct.map LinearMap.id (TensorProduct.lid R W).toLinearMap
        (Q.φ.1 (h ⊗ₜ (Q.one ⊗ₜ k)) • (a ⊗ₜ[R] (r ⊗ₜ[R] b))) =
          (r • counit (R := R) h • a) ⊗ₜ[R] (counit (R := R) k • b)
      rw [Q.φ_one, map_smul]
      change _ • (a ⊗ₜ[R] (r • b)) = _
      rw [← TensorProduct.smul_tmul, ← TensorProduct.smul_tmul', ← TensorProduct.smul_tmul',
        ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, smul_smul, smul_smul, smul_smul]
      congr 1
      ring

/-! ### The braiding -/

section Braiding

variable {Q} (T : Quasitriangular Q)

/-- The braiding `v ⊗ w ↦ w₀ ⊗ v₀ 𝓡(v₁, w₁)`. -/
noncomputable def braidEquiv : V ⊗[R] W ≃ₗ[R] W ⊗[R] V :=
  ((A.tensor B).actEquiv T.r).trans (TensorProduct.comm R V W)

theorem braidEquiv_apply (t : V ⊗[R] W) :
    braidEquiv A B T t = TensorProduct.comm R V W ((A.tensor B).act T.r.1 t) := rfl

theorem covariant_comm : (A.tensor B).Covariant (B.tensor A) (TensorProduct.comm R V W).toLinearMap
    (swap R H H) := by
  intro t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul v w =>
    change TensorProduct.tensorTensorTensorComm R W H V H (B.ρ w ⊗ₜ A.ρ v) =
      TensorProduct.map _ _ (TensorProduct.tensorTensorTensorComm R V H W H (A.ρ v ⊗ₜ B.ρ w))
    generalize A.ρ v = s
    generalize B.ρ w = t
    induction s with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, ha, hb]
    | tmul a h =>
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, ha, hb]
      | tmul b k => rfl

theorem swap_comp_coinner : (Q.mul.comp (swap R H H)).comp (coinner T.r) = Q.mul := by
  ext t
  have h := T.quasi_comm (actL (T.r⁻¹).1 t)
  rw [← actL_mul, Units.inv_mul, actL_one, ← actL_actR] at h
  exact h

/-- The braiding is a map of comodules. -/
theorem covariant_braidEquiv : (tens Q A B).Covariant (tens Q B A)
    (braidEquiv A B T).toLinearMap (CoalgHom.id R H) :=
  ((covariant_comm A B).comp ((A.tensor B).covariant_act T.r)).push (swap_comp_coinner T).symm

theorem braidEquiv_braidEquiv (hT : pullUnits (swap R H H) T.r * T.r = 1) (t : V ⊗[R] W) :
    braidEquiv B A T (braidEquiv A B T t) = t := by
  rw [braidEquiv_apply, braidEquiv_apply]
  have h := (covariant_comm A B).map_act T.r.1 ((A.tensor B).act T.r.1 t)
  rw [LinearEquiv.coe_coe] at h
  rw [← h, ← Coaction.act_mul]
  have h' : pull (swap R H H) T.r.1 * T.r.1 = 1 := congrArg Units.val hT
  rw [h', Coaction.act_one]
  exact (TensorProduct.comm R V W).symm_apply_apply t

/-! The permutations of three factors. -/

/-- `v ⊗ (w ⊗ u) ↦ w ⊗ (u ⊗ v)`. -/
noncomputable def rotL (R V W U : Type*) [CommRing R] [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U] :
    V ⊗[R] (W ⊗[R] U) →ₗ[R] W ⊗[R] (U ⊗[R] V) :=
  (TensorProduct.assoc R W U V).toLinearMap ∘ₗ (TensorProduct.comm R V (W ⊗[R] U)).toLinearMap

/-- `v ⊗ (w ⊗ u) ↦ v ⊗ (u ⊗ w)`. -/
noncomputable def flipR (R V W U : Type*) [CommRing R] [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U] :
    V ⊗[R] (W ⊗[R] U) →ₗ[R] V ⊗[R] (U ⊗[R] W) :=
  TensorProduct.map LinearMap.id (TensorProduct.comm R W U).toLinearMap

/-- `v ⊗ (w ⊗ u) ↦ w ⊗ (v ⊗ u)`. -/
noncomputable def flipL (R V W U : Type*) [CommRing R] [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U] :
    V ⊗[R] (W ⊗[R] U) →ₗ[R] W ⊗[R] (V ⊗[R] U) := flipR R W U V ∘ₗ rotL R V W U

/-- `v ⊗ (w ⊗ u) ↦ u ⊗ (v ⊗ w)`. -/
noncomputable def rotR (R V W U : Type*) [CommRing R] [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W] [AddCommGroup U] [Module R U] :
    V ⊗[R] (W ⊗[R] U) →ₗ[R] U ⊗[R] (V ⊗[R] W) := rotL R W U V ∘ₗ rotL R V W U

theorem covariant_rotL : (A.tensor (B.tensor K)).Covariant (B.tensor (K.tensor A)) (rotL R V W U)
    (permBCA R H) := by
  have key : ∀ (s : V ⊗[R] H) (t : W ⊗[R] H) (r : U ⊗[R] H),
      TensorProduct.tensorTensorTensorComm R W H (U ⊗[R] V) (H ⊗[R] H)
          (t ⊗ₜ TensorProduct.tensorTensorTensorComm R U H V H (r ⊗ₜ s)) =
        TensorProduct.map (rotL R V W U) (permBCA R H).toLinearMap
          (TensorProduct.tensorTensorTensorComm R V H (W ⊗[R] U) (H ⊗[R] H)
            (s ⊗ₜ TensorProduct.tensorTensorTensorComm R W H U H (t ⊗ₜ r))) := by
    intro s t r
    induction s with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, ha, hb]
    | tmul a h =>
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, ha, hb]
      | tmul b k =>
        induction r with
        | zero => simp
        | add a b ha hb =>
          simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, ha, hb]
        | tmul c l => rfl
  refine LinearMap.congr_fun (f := (B.tensor (K.tensor A)).ρ ∘ₗ rotL R V W U)
    (g := TensorProduct.map (rotL R V W U) (permBCA R H).toLinearMap ∘ₗ (A.tensor (B.tensor K)).ρ)
    (TensorProduct.ext_threefold' fun v w u => ?_)
  exact key (A.ρ v) (B.ρ w) (K.ρ u)

theorem covariant_flipR : (A.tensor (B.tensor K)).Covariant (A.tensor (K.tensor B)) (flipR R V W U)
    (permACB R H) := A.covariant_id.tensor (covariant_comm B K)

theorem covariant_flipL : (A.tensor (B.tensor K)).Covariant (B.tensor (A.tensor K)) (flipL R V W U)
    (permBAC R H) := (covariant_flipR B K A).comp (covariant_rotL A B K)

theorem covariant_rotR : (A.tensor (B.tensor K)).Covariant (K.tensor (A.tensor B)) (rotR R V W U)
    (permCAB R H) := by
  have e : (permBCA R H).comp (permBCA R H) = permCAB R H := hom_ext₃ fun _ _ _ => rfl
  have h := (covariant_rotL B K A).comp (covariant_rotL A B K)
  rw [e] at h
  exact h

theorem assocEquiv_symm (t : V ⊗[R] (W ⊗[R] U)) : (assocEquiv Q A B K).symm t =
    (TensorProduct.assoc R V W U).symm ((A.tensor (B.tensor K)).act (Q.φ⁻¹).1 t) := rfl

theorem braid_right (x : V ⊗[R] (W ⊗[R] U)) : braidEquiv A (tens Q B K) T x =
    TensorProduct.comm R V (W ⊗[R] U)
      ((A.tensor (B.tensor K)).act (pull (right₃ Q.mul) T.r.1) x) := by
  have h := A.covariant_id.tensor ((B.tensor K).covariant_push Q.mul)
  rw [TensorProduct.map_id] at h
  exact congrArg (TensorProduct.comm R V (W ⊗[R] U)) (h.map_act T.r.1 x).symm

theorem braid_left (x : V ⊗[R] (W ⊗[R] U)) :
    braidEquiv (tens Q A B) K T ((TensorProduct.assoc R V W U).symm x) =
      (TensorProduct.comm R (V ⊗[R] W) U) ((TensorProduct.assoc R V W U).symm
        ((A.tensor (B.tensor K)).act (pull (left₃ Q.mul) T.r.1) x)) := by
  have h := (((A.tensor B).covariant_push Q.mul).tensor K.covariant_id).comp (covariant_assoc A B K)
  rw [TensorProduct.map_id, LinearMap.id_comp] at h
  exact congrArg (TensorProduct.comm R (V ⊗[R] W) U) (h.map_act T.r.1 x).symm

theorem lTensor_braid (x : V ⊗[R] (W ⊗[R] U)) :
    TensorProduct.map LinearMap.id (braidEquiv B K T).toLinearMap x =
      flipR R V W U ((A.tensor (B.tensor K)).act (pull (dropL R H (H ⊗[R] H)) T.r.1) x) := by
  rw [Coaction.act_dropL, flipR, map_map_apply]
  rfl

theorem rTensor_braid (x : V ⊗[R] (W ⊗[R] U)) :
    TensorProduct.map (braidEquiv A B T).toLinearMap LinearMap.id
        ((TensorProduct.assoc R V W U).symm x) =
      (TensorProduct.assoc R W V U).symm (flipL R V W U
        ((A.tensor (B.tensor K)).act (pull (init₃ R H H) T.r.1) x)) := by
  have e : ∀ y, (TensorProduct.assoc R W V U).symm (flipL R V W U y) =
      TensorProduct.map (TensorProduct.comm R V W).toLinearMap LinearMap.id
        ((TensorProduct.assoc R V W U).symm y) := LinearMap.congr_fun
    (f := (TensorProduct.assoc R W V U).symm.toLinearMap ∘ₗ flipL R V W U)
    (g := TensorProduct.map (TensorProduct.comm R V W).toLinearMap LinearMap.id ∘ₗ
      (TensorProduct.assoc R V W U).symm.toLinearMap)
    (TensorProduct.ext_threefold' fun _ _ _ => rfl)
  have h := (covariant_assoc A B K).map_act (pull (dropR R (H ⊗[R] H) H) T.r.1) x
  rw [← pull_comp, dropR_assocInv, Coaction.act_dropR, LinearEquiv.coe_coe] at h
  rw [e, h, map_map_apply]
  rfl

theorem hexagon_forward_left (x : V ⊗[R] (W ⊗[R] U)) :
    assocEquiv Q B K A (braidEquiv A (tens Q B K) T (assocEquiv Q A B K
      ((TensorProduct.assoc R V W U).symm x))) =
        rotL R V W U ((A.tensor (B.tensor K)).act (pullUnits (permBCA R H) Q.φ *
          pullUnits (right₃ Q.mul) T.r * Q.φ).1 x) := by
  have e : ∀ y, TensorProduct.comm R V (W ⊗[R] U) y =
      (TensorProduct.assoc R W U V).symm (rotL R V W U y) := fun y =>
    ((TensorProduct.assoc R W U V).symm_apply_apply _).symm
  rw [assocEquiv_symm_apply, braid_right, e, assocEquiv_symm_apply, ← act_act₃,
    ← (covariant_rotL A B K).map_act]
  rfl

theorem hexagon_forward_right (x : V ⊗[R] (W ⊗[R] U)) :
    TensorProduct.map LinearMap.id (braidEquiv A K T).toLinearMap (assocEquiv Q B A K
      (TensorProduct.map (braidEquiv A B T).toLinearMap LinearMap.id
        ((TensorProduct.assoc R V W U).symm x))) =
        rotL R V W U ((A.tensor (B.tensor K)).act (pullUnits (pairAC R H) T.r *
          pullUnits (permBAC R H) Q.φ * pullUnits (init₃ R H H) T.r).1 x) := by
  have e : (dropL R H (H ⊗[R] H)).comp (permBAC R H) = pairAC R H := hom_ext₃ fun a b c => by
    rw [pairAC_tmul]; rfl
  have e' : ∀ y, flipR R W V U (flipL R V W U y) = rotL R V W U y := LinearMap.congr_fun
    (f := flipR R W V U ∘ₗ flipL R V W U) (g := rotL R V W U)
    (TensorProduct.ext_threefold' fun _ _ _ => rfl)
  rw [rTensor_braid A B K, assocEquiv_symm_apply, lTensor_braid B A K,
    ← (covariant_flipL A B K).map_act, ← (covariant_flipL A B K).map_act, ← pull_comp, e, e',
    ← act_act₃]
  rfl

/-- The first hexagon identity, from equation (6). -/
theorem hexagon_forward (t : (V ⊗[R] W) ⊗[R] U) :
    assocEquiv Q B K A (braidEquiv A (tens Q B K) T (assocEquiv Q A B K t)) =
      TensorProduct.map LinearMap.id (braidEquiv A K T).toLinearMap
        (assocEquiv Q B A K (TensorProduct.map (braidEquiv A B T).toLinearMap LinearMap.id t)) := by
  obtain ⟨x, rfl⟩ := (TensorProduct.assoc R V W U).symm.surjective t
  have h : pullUnits (permBCA R H) Q.φ * pullUnits (right₃ Q.mul) T.r * Q.φ =
      pullUnits (pairAC R H) T.r * pullUnits (permBAC R H) Q.φ * pullUnits (init₃ R H H) T.r := by
    rw [T.hexagon_right]
    group
  rw [hexagon_forward_left, hexagon_forward_right, h]

theorem hexagon_reverse_left (x : V ⊗[R] (W ⊗[R] U)) :
    (assocEquiv Q K A B).symm (braidEquiv (tens Q A B) K T ((assocEquiv Q A B K).symm x)) =
      (TensorProduct.assoc R U V W).symm (rotR R V W U ((A.tensor (B.tensor K)).act
        (pullUnits (permCAB R H) Q.φ⁻¹ * pullUnits (left₃ Q.mul) T.r * Q.φ⁻¹).1 x)) := by
  have e : ∀ y, TensorProduct.comm R (V ⊗[R] W) U ((TensorProduct.assoc R V W U).symm y) =
      rotR R V W U y := LinearMap.congr_fun
    (f := (TensorProduct.comm R (V ⊗[R] W) U).toLinearMap ∘ₗ
      (TensorProduct.assoc R V W U).symm.toLinearMap) (g := rotR R V W U)
    (TensorProduct.ext_threefold' fun _ _ _ => rfl)
  rw [assocEquiv_symm A B K, braid_left, assocEquiv_symm, e, ← (covariant_rotR A B K).map_act,
    ← act_act₃]
  rfl

theorem hexagon_reverse_right (x : V ⊗[R] (W ⊗[R] U)) :
    TensorProduct.map (braidEquiv A K T).toLinearMap LinearMap.id ((assocEquiv Q A K B).symm
      (TensorProduct.map LinearMap.id (braidEquiv B K T).toLinearMap x)) =
      (TensorProduct.assoc R U V W).symm (rotR R V W U ((A.tensor (B.tensor K)).act
        (pullUnits (pairAC R H) T.r * pullUnits (permACB R H) Q.φ⁻¹ *
          pullUnits (dropL R H (H ⊗[R] H)) T.r).1 x)) := by
  have e : (init₃ R H H).comp (permACB R H) = pairAC R H := hom_ext₃ fun a b c => by
    rw [pairAC_tmul]; exact init₃_tmul a c b
  have e' : ∀ y, flipL R V U W (flipR R V W U y) = rotR R V W U y := LinearMap.congr_fun
    (f := flipL R V U W ∘ₗ flipR R V W U) (g := rotR R V W U)
    (TensorProduct.ext_threefold' fun _ _ _ => rfl)
  rw [lTensor_braid A B K, assocEquiv_symm, rTensor_braid A K B,
    ← (covariant_flipR A B K).map_act, ← (covariant_flipR A B K).map_act, ← pull_comp, e, e',
    ← act_act₃]
  rfl

/-- The second hexagon identity, from equation (5). -/
theorem hexagon_reverse (x : V ⊗[R] (W ⊗[R] U)) :
    (assocEquiv Q K A B).symm (braidEquiv (tens Q A B) K T ((assocEquiv Q A B K).symm x)) =
      TensorProduct.map (braidEquiv A K T).toLinearMap LinearMap.id
        ((assocEquiv Q A K B).symm
          (TensorProduct.map LinearMap.id (braidEquiv B K T).toLinearMap x)) := by
  have h : pullUnits (permCAB R H) Q.φ⁻¹ * pullUnits (left₃ Q.mul) T.r * Q.φ⁻¹ =
      pullUnits (pairAC R H) T.r * pullUnits (permACB R H) Q.φ⁻¹ *
        pullUnits (dropL R H (H ⊗[R] H)) T.r := by
    rw [T.hexagon_left, map_inv, map_inv]
    group
  rw [hexagon_reverse_left, hexagon_reverse_right, h]

end Braiding

end DualQuasiBialgebra
