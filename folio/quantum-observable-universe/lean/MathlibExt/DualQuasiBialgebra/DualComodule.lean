import MathlibExt.DualQuasiBialgebra.OfBialgebra
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import Mathlib.RingTheory.Finiteness.Projective

/-!
# The dual of a finitely generated projective comodule

Let `H` be a bialgebra with an antipode `S` that reverses the coproduct. A right comodule `V` whose module is
finitely generated and projective has the dual `V* = Hom(V, R)` with coaction `f₀(v) f₁ = f(v₀) S(v₁)`, and the
evaluation and coevaluation are maps of comodules (`Comod.exactPairing`).

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995 [majid1995].
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra.DualComodule

universe u w

/-- An antipode that reverses the coproduct. -/
structure IsAntipode (R : Type*) {H : Type*} [CommRing R] [Ring H] [Bialgebra R H] (S : H →ₗ[R] H) : Prop where
  comul_S : ∀ a, comul (R := R) (S a) = TensorProduct.comm R H H (TensorProduct.map S S (comul a))
  counit_S : ∀ a, counit (R := R) (S a) = counit (R := R) a
  left : ∀ a, LinearMap.mul' R H (TensorProduct.map S .id (comul a)) = algebraMap R H (counit a)
  right : ∀ a, LinearMap.mul' R H (TensorProduct.map .id S (comul a)) = algebraMap R H (counit a)

variable {R : Type*} {H : Type*} [CommRing R] [Ring H] [Bialgebra R H] {S : H →ₗ[R] H}
  {V : Type*} [AddCommGroup V] [Module R V]

/-- `g ⊗ m ↦ g(v) m`. -/
noncomputable def evM (M : Type*) [AddCommGroup M] [Module R M] (v : V) : (V →ₗ[R] R) ⊗[R] M →ₗ[R] M :=
  (TensorProduct.lid R M).toLinearMap ∘ₗ TensorProduct.map (LinearMap.applyₗ v) .id

@[simp] theorem evM_tmul {M : Type*} [AddCommGroup M] [Module R M] (v : V) (g : V →ₗ[R] R) (m : M) :
    evM M v (g ⊗ₜ m) = g v • m := rfl

/-- `u ↦ (v ↦ u(v))`, for `u ∈ V* ⊗ H`. -/
noncomputable def evL : (V →ₗ[R] R) ⊗[R] H →ₗ[R] V →ₗ[R] H :=
  LinearMap.flip (LinearMap.mk₂ R (fun (w : V) (u : (V →ₗ[R] R) ⊗[R] H) => evM H w u)
    (fun w w' u => by
      induction u with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb]; abel
      | tmul g a => simp [add_smul])
    (fun c w u => by
      induction u with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb, smul_add]
      | tmul g a => simp [mul_smul])
    (fun _ _ _ => map_add _ _ _) (fun _ _ _ => map_smul _ _ _))

theorem evL_apply (u : (V →ₗ[R] R) ⊗[R] H) (v : V) : evL u v = evM H v u := rfl

/-- `v ⊗ a ↦ f(v) S(a)`. -/
noncomputable def pairS (S : H →ₗ[R] H) : (V →ₗ[R] R) →ₗ[R] V ⊗[R] H →ₗ[R] H where
  toFun f := (TensorProduct.lid R H).toLinearMap ∘ₗ TensorProduct.map f S
  map_add' f g := TensorProduct.ext' fun v a => add_smul (f v) (g v) (S a)
  map_smul' c f := TensorProduct.ext' fun v a => mul_smul c (f v) (S a)

@[simp] theorem pairS_tmul (f : V →ₗ[R] R) (v : V) (a : H) : pairS S f (v ⊗ₜ a) = f v • S a := rfl

variable {n : ℕ} (e : Fin n → V) (e' : Fin n → V →ₗ[R] R)

theorem eq_sum_evM {M : Type*} [AddCommGroup M] [Module R M] (he : ∀ v, ∑ k, e' k v • e k = v)
    (t : (V →ₗ[R] R) ⊗[R] M) : t = ∑ k, e' k ⊗ₜ evM M (e k) t := by
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib, ← ha, ← hb]
  | tmul g m =>
    simp only [evM_tmul, ← TensorProduct.smul_tmul, ← TensorProduct.sum_tmul]
    congr 1
    refine LinearMap.ext fun v => ?_
    conv_lhs => rw [← he v]
    simp [mul_comm]

theorem ext_evM {M : Type*} [AddCommGroup M] [Module R M] (he : ∀ v, ∑ k, e' k v • e k = v)
    {t t' : (V →ₗ[R] R) ⊗[R] M} (h : ∀ v, evM M v t = evM M v t') : t = t' := by
  rw [eq_sum_evM e e' he t, eq_sum_evM e e' he t']; simp only [h]

variable (S) in
/-- The dual coaction. -/
noncomputable def dualρ (X : Coaction R H V) : (V →ₗ[R] R) →ₗ[R] (V →ₗ[R] R) ⊗[R] H :=
  ∑ k, TensorProduct.mk R (V →ₗ[R] R) H (e' k) ∘ₗ (pairS S).flip (X.ρ (e k))

/-- `f₀(v) f₁ = f(v₀) S(v₁)`. -/
theorem evM_dualρ (he : ∀ v, ∑ k, e' k v • e k = v) (X : Coaction R H V) (v : V) (f : V →ₗ[R] R) :
    evM H v (dualρ S e e' X f) = pairS S f (X.ρ v) := by
  rw [dualρ, LinearMap.sum_apply, map_sum]
  change ∑ k, e' k v • pairS S f (X.ρ (e k)) = _
  conv_rhs => rw [← he v]
  simp only [map_sum, map_smul]

theorem evM_map {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] (g : M →ₗ[R] N) (v : V)
    (t : (V →ₗ[R] R) ⊗[R] M) : evM N v (TensorProduct.map .id g t) = g (evM M v t) :=
  LinearMap.congr_fun (f := evM N v ∘ₗ TensorProduct.map .id g) (g := g ∘ₗ evM M v)
    (TensorProduct.ext' fun f m => (map_smul g (f v) m).symm) t

/-- `V*` as a comodule. -/
noncomputable def dualCoaction (hS : IsAntipode R S) (he : ∀ v, ∑ k, e' k v • e k = v) (X : Coaction R H V) :
    Coaction R H (V →ₗ[R] R) where
  ρ := dualρ S e e' X
  coassoc f := ext_evM e e' he fun v => by
    have h1 : ∀ u : (V →ₗ[R] R) ⊗[R] H, evM (H ⊗[R] H) v (TensorProduct.assoc R _ H H
        (TensorProduct.map (dualρ S e e' X) .id u)) = TensorProduct.comm R H H
          (TensorProduct.map (evL u) S (X.ρ v)) := fun u => by
      induction u with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb, map_add evL, TensorProduct.map_add_left, LinearMap.add_apply]
      | tmul g a =>
        have h2 : ∀ x : (V →ₗ[R] R) ⊗[R] H, evM (H ⊗[R] H) v (TensorProduct.assoc R _ H H (x ⊗ₜ a)) = evM H v x ⊗ₜ a :=
          fun x => by
            induction x with
            | zero => simp
            | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
            | tmul f b => rfl
        rw [TensorProduct.map_tmul, LinearMap.id_apply, h2, evM_dualρ e e' he]
        generalize X.ρ v = z
        induction z with
        | zero => simp
        | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
        | tmul w b =>
          change (g w • S b) ⊗ₜ[R] a = S b ⊗ₜ[R] (g w • a)
          rw [TensorProduct.smul_tmul]
    rw [h1, evM_map, evM_dualρ e e' he]
    have h3 : evL (dualρ S e e' X f) = pairS S f ∘ₗ X.ρ := LinearMap.ext fun w => evM_dualρ e e' he X w f
    rw [h3]
    have h4 : ∀ z : V ⊗[R] H, TensorProduct.map (pairS S f ∘ₗ X.ρ) S z = TensorProduct.map (pairS S f) S
        ((TensorProduct.assoc R V H H).symm (TensorProduct.assoc R V H H (TensorProduct.map X.ρ .id z))) := fun z => by
      rw [LinearEquiv.symm_apply_apply, map_map_apply, LinearMap.comp_id]
    rw [h4, X.coassoc]
    generalize X.ρ v = z
    induction z with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul w a =>
      rw [pairS_tmul, map_smul, hS.comul_S, TensorProduct.map_tmul]
      generalize comul (R := R) a = y
      induction y with
      | zero => simp
      | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, smul_add, hx, hy]
      | tmul b c =>
        change S c ⊗ₜ[R] (f w • S b) = f w • (S c ⊗ₜ[R] S b)
        rw [TensorProduct.tmul_smul]
  rid_counit f := LinearMap.ext fun v => by
    have h1 : ∀ u : (V →ₗ[R] R) ⊗[R] H, (TensorProduct.rid R _ (TensorProduct.map .id counit u) : V →ₗ[R] R) v =
        counit (R := R) (evM H v u) := fun u => by
      induction u with
      | zero => simp
      | add a b ha hb => simp only [map_add, LinearMap.add_apply, ha, hb]
      | tmul g a => simp [mul_comm]
    rw [h1, evM_dualρ e e' he]
    have h2 : ∀ z : V ⊗[R] H, counit (R := R) (pairS S f z) = f (TensorProduct.rid R V (TensorProduct.map .id counit z)) :=
      fun z => by
        induction z with
        | zero => simp
        | add a b ha hb => simp only [map_add, ha, hb]
        | tmul w a => simp [hS.counit_S, mul_comm]
    rw [h2, X.rid_counit]

theorem ev_aux (u : (V →ₗ[R] R) ⊗[R] H) (x : V ⊗[R] H) :
    TensorProduct.map (TensorProduct.lift LinearMap.id) .id (TensorProduct.map .id (LinearMap.mul' R H)
      (TensorProduct.tensorTensorTensorComm R (V →ₗ[R] R) H V H (u ⊗ₜ x))) =
        (1 : R) ⊗ₜ[R] LinearMap.mul' R H (TensorProduct.map (evL u) .id x) := by
  induction u with
  | zero => simp
  | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb, TensorProduct.map_add_left,
      LinearMap.add_apply, TensorProduct.tmul_add]
  | tmul g a =>
    induction x with
    | zero => simp
    | add a b ha hb => simp only [TensorProduct.tmul_add, map_add, ha, hb]
    | tmul v b =>
      change g v ⊗ₜ[R] (a * b) = (1 : R) ⊗ₜ[R] ((g v • a) * b)
      rw [smul_mul_assoc, TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one]

/-- The evaluation `f ⊗ v ↦ f(v)` is a map of comodules. -/
theorem ev_colinear (hS : IsAntipode R S) (he : ∀ v, ∑ k, e' k v • e k = v) (X : Coaction R H V) (f : V →ₗ[R] R)
    (v : V) : TensorProduct.map (TensorProduct.lift LinearMap.id) .id (TensorProduct.map .id (LinearMap.mul' R H)
      (TensorProduct.tensorTensorTensorComm R (V →ₗ[R] R) H V H (dualρ S e e' X f ⊗ₜ X.ρ v))) =
        f v ⊗ₜ[R] (1 : H) := by
  have h3 : evL (dualρ S e e' X f) = pairS S f ∘ₗ X.ρ := LinearMap.ext fun w => evM_dualρ e e' he X w f
  have h4 : TensorProduct.map (pairS S f ∘ₗ X.ρ) .id (X.ρ v) = TensorProduct.map (pairS S f) .id
      ((TensorProduct.assoc R V H H).symm (TensorProduct.assoc R V H H (TensorProduct.map X.ρ .id (X.ρ v)))) := by
    rw [LinearEquiv.symm_apply_apply, map_map_apply, LinearMap.comp_id]
  have h5 : ∀ z : V ⊗[R] H, LinearMap.mul' R H (TensorProduct.map (pairS S f) .id
      ((TensorProduct.assoc R V H H).symm (TensorProduct.map .id comul z))) =
        f (TensorProduct.rid R V (TensorProduct.map .id counit z)) • (1 : H) := fun z => by
    induction z with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy, add_smul]
    | tmul w a =>
      have h6 : ∀ y : H ⊗[R] H, LinearMap.mul' R H (TensorProduct.map (pairS S f) .id
          ((TensorProduct.assoc R V H H).symm (w ⊗ₜ y))) = f w • LinearMap.mul' R H (TensorProduct.map S .id y) :=
        fun y => by
          induction y with
          | zero => simp
          | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, smul_add, hx, hy]
          | tmul b c => exact smul_mul_assoc _ _ _
      rw [TensorProduct.map_tmul, LinearMap.id_apply, h6, hS.left, TensorProduct.map_tmul, TensorProduct.rid_tmul, map_smul,
        Algebra.algebraMap_eq_smul_one, smul_smul, smul_eq_mul, mul_comm]; rfl
  rw [ev_aux, h3, h4, X.coassoc, h5, X.rid_counit, TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul,
    _root_.mul_one]

/-- `(w ⊗ g) ⊗ a ↦ g(v) w ⊗ a`. -/
noncomputable def evR (v : V) : (V ⊗[R] (V →ₗ[R] R)) ⊗[R] H →ₗ[R] V ⊗[R] H :=
  TensorProduct.map ((TensorProduct.rid R V).toLinearMap ∘ₗ TensorProduct.map .id (LinearMap.applyₗ v)) .id

theorem ext_evR (he : ∀ v, ∑ k, e' k v • e k = v) {t t' : (V ⊗[R] (V →ₗ[R] R)) ⊗[R] H}
    (h : ∀ v, evR v t = evR v t') : t = t' := by
  have h1 : ∀ t : (V ⊗[R] (V →ₗ[R] R)) ⊗[R] H,
      t = ∑ k, TensorProduct.map ((TensorProduct.mk R V (V →ₗ[R] R)).flip (e' k)) .id (evR (e k) t) := fun t => by
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, Finset.sum_add_distrib, ← ha, ← hb]
    | tmul x a =>
      induction x with
      | zero => simp
      | add x y hx hy => simp only [TensorProduct.add_tmul, map_add, Finset.sum_add_distrib, ← hx, ← hy]
      | tmul w g =>
        change (w ⊗ₜ[R] g) ⊗ₜ[R] a = ∑ k, ((g (e k) • w) ⊗ₜ[R] e' k) ⊗ₜ[R] a
        simp only [TensorProduct.smul_tmul, ← TensorProduct.sum_tmul, ← TensorProduct.tmul_sum]
        congr 2
        refine LinearMap.ext fun v => ?_
        conv_lhs => rw [← he v]
        simp [mul_comm]
  rw [h1 t, h1 t']; simp only [h]

theorem mulRight_add' (a b : H) : LinearMap.mulRight R (a + b) = LinearMap.mulRight R a + LinearMap.mulRight R b :=
  LinearMap.ext fun x => mul_add x a b
theorem mulRight_smul' (c : R) (a : H) : LinearMap.mulRight R (c • a) = c • LinearMap.mulRight R a :=
  LinearMap.ext fun x => mul_smul_comm c x a

theorem coev_aux (x : V ⊗[R] H) (u : (V →ₗ[R] R) ⊗[R] H) (v : V) :
    evR v (TensorProduct.map .id (LinearMap.mul' R H) (TensorProduct.tensorTensorTensorComm R V H (V →ₗ[R] R) H
      (x ⊗ₜ u))) = TensorProduct.map .id (LinearMap.mulRight R (evM H v u)) x := by
  induction u with
  | zero => simp
  | add a b ha hb => simp only [TensorProduct.tmul_add, map_add, ha, hb, mulRight_add',
      TensorProduct.map_add_right, LinearMap.add_apply]
  | tmul g a =>
    induction x with
    | zero => simp
    | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb]
    | tmul w b =>
      change (g v • w) ⊗ₜ[R] (b * a) = w ⊗ₜ[R] (b * (g v • a))
      rw [mul_smul_comm, TensorProduct.smul_tmul]

theorem coev_aux₂ (he : ∀ v, ∑ k, e' k v • e k = v) (X : Coaction R H V) (z : V ⊗[R] H) :
    ∑ k, TensorProduct.map .id (LinearMap.mulRight R (pairS S (e' k) z)) (X.ρ (e k)) =
      TensorProduct.map .id (LinearMap.mul' R H ∘ₗ TensorProduct.map .id S)
        (TensorProduct.assoc R V H H (TensorProduct.map X.ρ .id z)) := by
  induction z with
  | zero => simp
  | add a b ha hb => simp only [map_add, mulRight_add', TensorProduct.map_add_right, LinearMap.add_apply,
      Finset.sum_add_distrib, ha, hb]
  | tmul w a =>
    have h1 : ∀ k, TensorProduct.map .id (LinearMap.mulRight R (pairS S (e' k) (w ⊗ₜ a))) (X.ρ (e k)) =
        TensorProduct.map .id (LinearMap.mulRight R (S a)) (X.ρ (e' k w • e k)) := fun k => by
      rw [pairS_tmul, mulRight_smul', TensorProduct.map_smul_right, LinearMap.smul_apply, map_smul, map_smul]
    simp only [h1, ← map_sum, he]
    rw [TensorProduct.map_tmul]
    generalize X.ρ w = y
    induction y with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul x b => rfl

/-- The coevaluation `1 ↦ ∑ e_k ⊗ e'_k` is a map of comodules. -/
theorem coev_colinear (hS : IsAntipode R S) (he : ∀ v, ∑ k, e' k v • e k = v) (X : Coaction R H V) :
    ∑ k, TensorProduct.map .id (LinearMap.mul' R H) (TensorProduct.tensorTensorTensorComm R V H (V →ₗ[R] R) H
      (X.ρ (e k) ⊗ₜ dualρ S e e' X (e' k))) = (∑ k, e k ⊗ₜ[R] e' k) ⊗ₜ[R] (1 : H) := ext_evR e e' he fun v => by
  simp only [map_sum, coev_aux, evM_dualρ e e' he, TensorProduct.sum_tmul]
  rw [coev_aux₂ e e' he, X.coassoc]
  have h1 : ∑ k, evR v ((e k ⊗ₜ[R] e' k) ⊗ₜ[R] (1 : H)) = v ⊗ₜ[R] (1 : H) := by
    change ∑ k, (e' k v • e k) ⊗ₜ[R] (1 : H) = _
    rw [← TensorProduct.sum_tmul, he]
  rw [h1]
  have h2 : ∀ z : V ⊗[R] H, TensorProduct.map .id (LinearMap.mul' R H ∘ₗ TensorProduct.map .id S)
      (TensorProduct.map .id comul z) = TensorProduct.rid R V (TensorProduct.map .id counit z) ⊗ₜ[R] (1 : H) :=
    fun z => by
      induction z with
      | zero => simp
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
      | tmul w a =>
        change w ⊗ₜ[R] LinearMap.mul' R H (TensorProduct.map .id S (comul a)) = (counit (R := R) a • w) ⊗ₜ[R] (1 : H)
        rw [hS.right, Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
  rw [h2, X.rid_counit]

end DualQuasiBialgebra.DualComodule

namespace DualQuasiBialgebra.Comod

universe u w
variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H] {S : H →ₗ[R] H}

open DualComodule

theorem assoc_inv_ofBialgebra (X Y Z : Comod (ofBialgebra R H)) (t : X.carrier ⊗[R] (Y.carrier ⊗[R] Z.carrier)) :
    (α_ X Y Z).inv.lin t = (TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t := by
  have h := congrArg (fun f => Hom.lin f ((TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t))
    (α_ X Y Z).hom_inv_id
  change (α_ X Y Z).inv.lin ((α_ X Y Z).hom.lin _) = _ at h
  rw [show (α_ X Y Z).hom.lin ((TensorProduct.assoc R X.carrier Y.carrier Z.carrier).symm t) = t from
    (assocEquiv_ofBialgebra X.coaction Y.coaction Z.coaction _).trans (LinearEquiv.apply_symm_apply _ t)] at h
  exact h

/-- The dual comodule. -/
noncomputable def dual (hS : IsAntipode R S) (X : Comod (ofBialgebra R H)) {n : ℕ} (e : Fin n → X.carrier)
    (e' : Fin n → X.carrier →ₗ[R] R) (he : ∀ v, ∑ k, e' k v • e k = v) : Comod (ofBialgebra R H) :=
  ⟨X.carrier →ₗ[R] R, dualCoaction e e' hS he X.coaction⟩

/-- **A finitely generated projective comodule and its dual form an exact pairing.** -/
@[reducible] noncomputable def exactPairing (hS : IsAntipode R S) (X : Comod (ofBialgebra R H)) {n : ℕ} (e : Fin n → X.carrier)
    (e' : Fin n → X.carrier →ₗ[R] R) (he : ∀ v, ∑ k, e' k v • e k = v) : ExactPairing X (dual hS X e e' he) where
  coevaluation' := homMk (LinearMap.toSpanSingleton R _ (∑ k, e k ⊗ₜ[R] e' k)) (LinearMap.ext_ring (by
    refine Eq.trans ?_ ((coev_colinear e e' hS he X.coaction).trans ?_)
    · change TensorProduct.map .id (LinearMap.mul' R H) (TensorProduct.tensorTensorTensorComm R _ _ _ _
        (TensorProduct.map X.coaction.ρ (dualρ S e e' X.coaction) ((1 : R) • ∑ k, e k ⊗ₜ[R] e' k))) = _
      simp only [one_smul, map_sum, TensorProduct.map_tmul]
    · change _ = ((1 : R) • ∑ k, e k ⊗ₜ[R] e' k) ⊗ₜ[R] (1 : H)
      rw [one_smul]))
  evaluation' := homMk (TensorProduct.lift LinearMap.id) (TensorProduct.ext' fun f v =>
    (ev_colinear e e' hS he X.coaction f v).symm)
  coevaluation_evaluation' := Hom.ext (TensorProduct.ext' fun (f : X.carrier →ₗ[R] R) (r : R) => by
    change TensorProduct.map (TensorProduct.lift LinearMap.id) .id ((α_ (dual hS X e e' he) X (dual hS X e e' he)).inv.lin
      (f ⊗ₜ[R] (r • ∑ k, e k ⊗ₜ[R] e' k))) = (1 : R) ⊗ₜ[R] (r • f)
    rw [assoc_inv_ofBialgebra, TensorProduct.tmul_smul, TensorProduct.tmul_sum, map_smul, map_smul, map_sum, map_sum]
    change r • ∑ k, f (e k) ⊗ₜ[R] e' k = _
    have h1 : ∀ k, f (e k) ⊗ₜ[R] e' k = (1 : R) ⊗ₜ[R] (f (e k) • e' k) := fun k => by
      rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one]
    simp only [h1, ← TensorProduct.tmul_sum]
    rw [TensorProduct.tmul_smul]
    congr 2
    refine LinearMap.ext fun v => ?_
    conv_rhs => rw [← he v]
    simp [mul_comm])
  evaluation_coevaluation' := Hom.ext (TensorProduct.ext' fun r v => by
    change TensorProduct.map .id (TensorProduct.lift LinearMap.id) ((α_ X (dual hS X e e' he) X).hom.lin
      ((r • ∑ k, e k ⊗ₜ[R] e' k) ⊗ₜ[R] v)) = (r • v) ⊗ₜ[R] (1 : R)
    rw [show ∀ t, (α_ X (dual hS X e e' he) X).hom.lin t = TensorProduct.assoc R _ _ _ t from
      assocEquiv_ofBialgebra _ _ _, ← TensorProduct.smul_tmul', TensorProduct.sum_tmul, map_smul, map_smul, map_sum, map_sum]
    change r • ∑ k, e k ⊗ₜ[R] e' k v = _
    have h1 : ∀ k, e k ⊗ₜ[R] e' k v = (e' k v • e k) ⊗ₜ[R] (1 : R) := fun k => by
      rw [TensorProduct.smul_tmul, smul_eq_mul, _root_.mul_one]
    simp only [h1, ← TensorProduct.sum_tmul, he]
    rw [TensorProduct.smul_tmul'])

/-- **Rigidity.** Every comodule with finitely generated projective module has a right dual. -/
theorem nonempty_hasRightDual (hS : IsAntipode R S) (X : Comod (ofBialgebra R H)) [Module.Finite R X.carrier]
    [Module.Projective R X.carrier] : Nonempty (HasRightDual X) := by
  obtain ⟨n, f, g, _, _, hfg⟩ := Module.Finite.exists_comp_eq_id_of_projective R X.carrier
  have he : ∀ v, ∑ k, (LinearMap.proj k ∘ₗ g : X.carrier →ₗ[R] R) v • f (Pi.single k 1) = v := fun v => by
    have h := LinearMap.congr_fun hfg v
    conv_rhs => rw [← show f (g v) = v from h, ← Finset.univ_sum_single (g v), map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← map_smul, ← Pi.single_smul, smul_eq_mul, _root_.mul_one]; rfl
  exact ⟨@HasRightDual.mk _ _ _ _ _ (exactPairing hS X _ _ he)⟩

end DualQuasiBialgebra.Comod
