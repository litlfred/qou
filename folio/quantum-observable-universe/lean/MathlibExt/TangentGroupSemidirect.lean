/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.DualNumber
import Mathlib.GroupTheory.GroupExtension.Basic
import Mathlib.LinearAlgebra.Contraction
import Mathlib.RingTheory.Smooth.Kaehler
import MathlibExt.HopfPointDerivation
import MathlibExt.TangentHopfAlgebra
import Mathlib.RingTheory.Smooth.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The tangent group is the semidirect product of the group and its Lie algebra

Let `A = 𝒪(G)` be a commutative Hopf algebra over a commutative ring `R`, `T(A) = Sym_A(Ω[A⁄R])`
its tangent algebra, and `B` a commutative `R`-algebra.

* `TangentGroup.pointsEquiv`: `T(A)` represents the tangent group: its `B`-points are the points
  of `G` with values in the dual numbers `B[ε]`, as groups. The inclusion `ℓ : A → T(A)` is the
  pull-back along `TG → G`, and `r : T(A) → A` the pull-back along the zero section.
* `TangentGroup.extension`: `1 → Lie(G)(B) → G(B[ε]) → G(B) → 1` is exact and split by the zero
  section, where `Lie(G)(B)` is the additive group of point derivations `A → B`.
* `TangentGroup.semidirectEquiv`: `Lie(G)(B) ⋊ G(B) ≃ TG(B)`, `(v, g) ↦ (1 + ε v) · g`, for every
  commutative Hopf algebra, without smoothness; every map in it is natural in `B`.
* `TangentGroup.conjAct_apply`: the action is the adjoint action, `a ↦ Σ g(a₁) v(a₂) g(S a₃)`.
* `TangentGroup.lieBaseChange`: if `𝔪/𝔪²` is a finite projective `R`-module then
  `Lie(G)(B) = Lie(G) ⊗ B`, so `Lie(G)(-)` is the vector group of the `R`-module `Lie(G)`.
  For `G` smooth over `R` this hypothesis holds (`projective_cotangent`, `finite_cotangent`).
-/

open TensorProduct Coalgebra Algebra.TensorProduct

namespace TangentGroup

open MathlibExt.AffineGroupPoints HopfPoint TangentAlgebra

universe u v w

variable {R : Type u} {A : Type v} {B : Type w} [CommRing R] [CommRing A] [CommRing B]
  [HopfAlgebra R A] [Algebra R B]

/-! ### Points over the dual numbers -/

/-- The point `a ↦ f(a) + ε δ(a)` of `G` over the dual numbers. -/
def dualPt (f : A →ₐ[R] B) (δ : A →ₗ[R] B) (hδ : ∀ a b, δ (a * b) = f a * δ b + f b * δ a) :
    A →ₐ[R] DualNumber B :=
  AlgHom.ofLinearMap
    { toFun := fun a => TrivSqZeroExt.inl (f a) + TrivSqZeroExt.inr (δ a)
      map_add' := fun x y => by ext <;> simp
      map_smul' := fun r x => by ext <;> simp }
    (by
      have h1 : δ 1 = 0 := by simpa using hδ 1 1
      ext <;> simp [h1])
    (fun x y => by
      ext
      · simp
      · simp [hδ, mul_comm])

@[simp] lemma fst_dualPt (f : A →ₐ[R] B) (δ : A →ₗ[R] B) (hδ) (a : A) :
    (dualPt f δ hδ a).fst = f a := by simp [dualPt]

@[simp] lemma snd_dualPt (f : A →ₐ[R] B) (δ : A →ₗ[R] B) (hδ) (a : A) :
    (dualPt f δ hδ a).snd = δ a := by simp [dualPt]

variable (R B) in
/-- The part of a dual number along `ε`, as an `R`-linear map. -/
def sndL : DualNumber B →ₗ[R] B := (TrivSqZeroExt.sndHom B B).restrictScalars R

@[simp] lemma sndL_apply (x : DualNumber B) : sndL R B x = x.snd := rfl

/-- The product of two points over the dual numbers, in degree zero. -/
lemma fst_mulHom (F G : A →ₐ[R] DualNumber B) (a : A) : (mulHom F G a).fst =
    mulHom ((TrivSqZeroExt.fstHom R B B).comp F) ((TrivSqZeroExt.fstHom R B B).comp G) a :=
  DFunLike.congr_fun (Pts.map_mulHom (TrivSqZeroExt.fstHom R B B) F G) a

/-- The product of two points over the dual numbers, in degree one: the Leibniz rule. -/
lemma snd_mulHom (F G : A →ₐ[R] DualNumber B) (a : A) : (mulHom F G a).snd =
    convL ((TrivSqZeroExt.fstHom R B B).comp F).toLinearMap (sndL R B ∘ₗ G.toLinearMap) a +
      convL (sndL R B ∘ₗ F.toLinearMap) ((TrivSqZeroExt.fstHom R B B).comp G).toLinearMap a := by
  simp only [mulHom_apply, convL, LinearMap.comp_apply]
  generalize comul (R := R) a = t
  induction t with
  | add x y hx hy => simp only [map_add, TrivSqZeroExt.snd_add, hx, hy]; abel
  | tmul x y => simp [mul_comm]

/-! ### `T(A)` represents the tangent group -/

/-- The point of `G` over `B[ε]` given by a `B`-point of `T(A)`: `a ↦ F(ℓ a) + ε F(d a)`. -/
noncomputable def toDual (F : TangentAlgebra R A →ₐ[R] B) : A →ₐ[R] DualNumber B :=
  dualPt (F.comp (incl R)) (F.toLinearMap ∘ₗ diff R) fun a b => by simp [diff_mul]

lemma fst_toDual (F : TangentAlgebra R A →ₐ[R] B) (a : A) : (toDual F a).fst = F (incl R a) := by
  simp [toDual]

lemma snd_toDual (F : TangentAlgebra R A →ₐ[R] B) (a : A) : (toDual F a).snd = F (diff R a) := by
  simp [toDual]

/-- The point of `T(A)` given by a point of `G` over `B[ε]`. -/
noncomputable def ofDual (F : A →ₐ[R] DualNumber B) : TangentAlgebra R A →ₐ[R] B :=
  lift ((TrivSqZeroExt.fstHom R B B).comp F) (sndL R B ∘ₗ F.toLinearMap) fun a b => by
    simp [mul_comm]

lemma toDual_mul (F G : TangentAlgebra R A →ₐ[R] B) :
    toDual (mulHom F G) = mulHom (toDual F) (toDual G) := by
  have key : ∀ t : A ⊗[R] A, productMap (toDual F) (toDual G) t =
      TrivSqZeroExt.inl (productMap F G (incl₂ R A t)) +
        TrivSqZeroExt.inr (productMap F G (diff₂ R A t)) := fun t => by
    induction t with
    | add x y hx hy =>
      simp only [map_add, hx, hy, TrivSqZeroExt.inl_add, TrivSqZeroExt.inr_add]; abel
    | tmul x y => ext <;> simp [toDual, mul_comm, add_comm]
  ext a
  · rw [mulHom_apply (toDual F), key]
    simp [toDual, mulHom_apply, comul_incl]
  · rw [mulHom_apply (toDual F), key]
    simp [toDual, mulHom_apply, comul_diff]

variable (R A B) in
/-- **`T(𝒪(G)) = 𝒪(TG)`**: the group of `B`-points of `T(A)` is the group of points of `G` over the
dual numbers `B[ε]`. -/
noncomputable def pointsEquiv : Pts R (TangentAlgebra R A) B ≃* Pts R A (DualNumber B) where
  toFun F := toDual F.toAlgHom
  invFun F := ofDual F.toAlgHom
  left_inv F := hom_ext
    (fun a => by
      change ofDual (toDual F.toAlgHom) (incl R a) = F.toAlgHom (incl R a)
      simp [ofDual, fst_toDual])
    (fun a => by
      change ofDual (toDual F.toAlgHom) (diff R a) = F.toAlgHom (diff R a)
      simp [ofDual, snd_toDual])
  right_inv F := AlgHom.ext fun a => by
    change toDual (ofDual F.toAlgHom) a = F.toAlgHom a
    ext
    · simp [ofDual, fst_toDual]
    · simp [ofDual, snd_toDual]
  map_mul' F G := toDual_mul F.toAlgHom G.toAlgHom

/-- The projection `TG → G` is the pull-back along `ℓ`. -/
theorem fst_pointsEquiv (F : Pts R (TangentAlgebra R A) B) :
    Pts.map (TrivSqZeroExt.fstHom R B B) (pointsEquiv R A B F) = F.toAlgHom.comp (incl R) :=
  AlgHom.ext fun a => fst_toDual F.toAlgHom a

/-- The zero section `G → TG` is the pull-back along `r`. -/
theorem pointsEquiv_comp_retr (g : A →ₐ[R] B) :
    pointsEquiv R A B (g.comp (retr R)) = Pts.map (TrivSqZeroExt.inlAlgHom R B B) g :=
  AlgHom.ext fun a => by
    change toDual (g.comp (retr R)) a = TrivSqZeroExt.inl (g a)
    ext <;> simp [toDual]

/-! ### The split extension -/

variable (R A B)

/-- The projection `TG(B) → G(B)`, `ε ↦ 0`. -/
noncomputable def proj : Pts R A (DualNumber B) →* Pts R A B :=
  Pts.map (TrivSqZeroExt.fstHom R B B)

/-- The zero section `G(B) → TG(B)`. -/
noncomputable def zero : Pts R A B →* Pts R A (DualNumber B) :=
  Pts.map (TrivSqZeroExt.inlAlgHom R B B)

variable {R A B}

/-- The point `1 + ε v` attached to a tangent vector `v` at the identity. -/
noncomputable def one_add (v : lie R A B) : A →ₐ[R] DualNumber B :=
  dualPt (oneHom (R := R) (H := A)) v.1 fun a b => by simp [oneHom_apply, lie_mul]

lemma fst_one_add (v : lie R A B) (a : A) :
    (one_add v a).fst = oneHom (R := R) (H := A) a := by simp [one_add]

lemma snd_one_add (v : lie R A B) (a : A) : (one_add v a).snd = v.1 a := by simp [one_add]

lemma fst_comp_one_add (v : lie R A B) :
    (TrivSqZeroExt.fstHom R B B).comp (one_add v) = oneHom (R := R) (H := A) :=
  AlgHom.ext fun a => fst_one_add v a

lemma snd_comp_one_add (v : lie R A B) : sndL R B ∘ₗ (one_add v).toLinearMap = v.1 :=
  LinearMap.ext fun a => snd_one_add v a

variable (R A B) in
/-- `v ↦ 1 + ε v`, from the additive group `Lie(G)(B)`. -/
noncomputable def expo : Multiplicative (lie R A B) →* Pts R A (DualNumber B) where
  toFun v := one_add v.toAdd
  map_one' := AlgHom.ext fun a => by
    change one_add (0 : lie R A B) a = algebraMap R (DualNumber B) (counit a)
    ext
    · simp [one_add, oneHom_apply]; rfl
    · simp [one_add]; rfl
  map_mul' v w := by
    refine AlgHom.ext fun a => ?_
    change one_add (v.toAdd + w.toAdd) a = mulHom (one_add v.toAdd) (one_add w.toAdd) a
    ext
    · rw [fst_mulHom, fst_comp_one_add, fst_comp_one_add, oneHom_mul]
      exact fst_one_add _ a
    · rw [snd_mulHom, fst_comp_one_add, fst_comp_one_add, snd_comp_one_add, snd_comp_one_add,
        toLinearMap_oneHom]
      refine (snd_one_add _ a).trans ?_
      have h1 := LinearMap.congr_fun (convL_unit_left (R := R) (S := B) w.toAdd.1) a
      have h2 := LinearMap.congr_fun (convL_unit_right (R := R) (S := B) v.toAdd.1) a
      exact (add_comm _ _).trans (congrArg₂ (· + ·) h1.symm h2.symm)

lemma expo_injective : Function.Injective (expo R A B) := fun v w h => by
  have h1 : ∀ a, v.toAdd.1 a = w.toAdd.1 a := fun a => by
    have h2 := congrArg TrivSqZeroExt.snd (DFunLike.congr_fun
      (show one_add v.toAdd = one_add w.toAdd from h) a)
    simpa [one_add] using h2
  exact Multiplicative.toAdd.injective (Subtype.ext (LinearMap.ext h1))

lemma proj_zero (g : Pts R A B) : proj R A B (zero R A B g) = g :=
  AlgHom.ext fun a => TrivSqZeroExt.fst_inl B (g.toAlgHom a)

variable (R A B) in
/-- **The split extension `1 → Lie(G)(B) → TG(B) → G(B) → 1`.** -/
noncomputable def extension :
    GroupExtension (Multiplicative (lie R A B)) (Pts R A (DualNumber B)) (Pts R A B) where
  inl := expo R A B
  rightHom := proj R A B
  inl_injective := expo_injective
  range_inl_eq_ker_rightHom := by
    ext F
    constructor
    · rintro ⟨v, rfl⟩
      exact fst_comp_one_add v.toAdd
    · intro hF
      have h0 : ∀ a, (F.toAlgHom a).fst = algebraMap R B (counit a) := fun a =>
        DFunLike.congr_fun (show (TrivSqZeroExt.fstHom R B B).comp F.toAlgHom = oneHom from hF) a
      refine ⟨Multiplicative.ofAdd ⟨sndL R B ∘ₗ F.toAlgHom.toLinearMap, fun a b => ?_⟩, ?_⟩
      · simp [h0, mul_comm]
      · refine AlgHom.ext fun a => ?_
        ext
        · exact (fst_one_add _ a).trans (h0 a).symm
        · exact snd_one_add _ a
  rightHom_surjective g := ⟨zero R A B g, proj_zero g⟩

variable (R A B) in
/-- The zero section splits the extension. -/
noncomputable def splitting : (extension R A B).Splitting where
  toMonoidHom := zero R A B
  rightInverse_rightHom := proj_zero

variable (R A B) in
/-- **`TG = G ⋉ Lie(G)`**: the group of `B`-points of `T(𝒪(G))` is the semidirect product of
`G(B)` with the additive group `Lie(G)(B)`, for every commutative `R`-algebra `B`. -/
noncomputable def semidirectEquiv :
    Multiplicative (lie R A B) ⋊[(splitting R A B).conjAct] Pts R A B ≃*
      Pts R (TangentAlgebra R A) B :=
  (splitting R A B).semidirectProductMulEquiv.trans (pointsEquiv R A B).symm

/-- The isomorphism is `(v, g) ↦ (1 + ε v) · g`. -/
theorem pointsEquiv_semidirectEquiv (x) : pointsEquiv R A B (semidirectEquiv R A B x) =
    expo R A B x.left * zero R A B x.right :=
  (pointsEquiv R A B).apply_symm_apply _

/-- **The action is the adjoint action**: `(g · v)(a) = Σ g(a₁) v(a₂) g(S a₃)`. -/
theorem conjAct_apply (g : Pts R A B) (v : lie R A B) :
    ((splitting R A B).conjAct g (Multiplicative.ofAdd v)).toAdd.1 =
      convL (convL g.toAlgHom.toLinearMap v.1) (g⁻¹).toAlgHom.toLinearMap := by
  have h : expo R A B ((splitting R A B).conjAct g (Multiplicative.ofAdd v)) =
      zero R A B g * expo R A B (Multiplicative.ofAdd v) * zero R A B g⁻¹ := by
    rw [map_inv]
    exact (extension R A B).inl_conjAct_comm
  have hz0 : ∀ k : Pts R A B, sndL R B ∘ₗ (zero R A B k).toAlgHom.toLinearMap = 0 := fun k =>
    LinearMap.ext fun a => TrivSqZeroExt.snd_inl B (k.toAlgHom a)
  have hz1 : ∀ k : Pts R A B,
      (TrivSqZeroExt.fstHom R B B).comp (zero R A B k).toAlgHom = k.toAlgHom := proj_zero
  have hc : ∀ f : A →ₗ[R] B, convL f 0 = 0 := fun f => by simp [convL]
  have hc' : ∀ f : A →ₗ[R] B, convL 0 f = 0 := fun f => by simp [convL]
  have h1 : sndL R B ∘ₗ (mulHom (zero R A B g).toAlgHom (one_add v)).toLinearMap =
      convL g.toAlgHom.toLinearMap v.1 := LinearMap.ext fun a => by
    refine (snd_mulHom _ _ a).trans ?_
    rw [hz0, hz1, snd_comp_one_add, hc', LinearMap.zero_apply, add_zero]
  have h2 : (expo R A B ((splitting R A B).conjAct g (Multiplicative.ofAdd v))).toAlgHom =
      mulHom (mulHom (zero R A B g).toAlgHom (one_add v)) (zero R A B g⁻¹).toAlgHom := h
  rw [← snd_comp_one_add]
  refine LinearMap.ext fun a => ?_
  refine (congrArg TrivSqZeroExt.snd (DFunLike.congr_fun h2 a)).trans ?_
  rw [snd_mulHom, h1, hz0, hz1, hc, LinearMap.zero_apply, zero_add]

/-- The adjoint action is linear over `B`. -/
theorem conjAct_smul (g : Pts R A B) (b : B) (v : lie R A B) :
    ((splitting R A B).conjAct g (Multiplicative.ofAdd (b • v))).toAdd =
      b • ((splitting R A B).conjAct g (Multiplicative.ofAdd v)).toAdd := by
  refine Subtype.ext ?_
  have hl : ∀ f h : A →ₗ[R] B, convL f (b • h) = b • convL f h := fun f h => by
    ext a
    simp only [convL, LinearMap.comp_apply, LinearMap.smul_apply]
    generalize comul (R := R) a = t
    induction t with
    | add x y hx hy => simp only [map_add, hx, hy, smul_add]
    | tmul x y => simp [mul_left_comm]
  have hr : ∀ f h : A →ₗ[R] B, convL (b • f) h = b • convL f h := fun f h => by
    ext a
    simp only [convL, LinearMap.comp_apply, LinearMap.smul_apply]
    generalize comul (R := R) a = t
    induction t with
    | add x y hx hy => simp only [map_add, hx, hy, smul_add]
    | tmul x y => simp [mul_assoc]
  change _ = b • ((splitting R A B).conjAct g (Multiplicative.ofAdd v)).toAdd.1
  rw [conjAct_apply, Submodule.coe_smul, conjAct_apply, hl, hr]

/-! ### Naturality in the coefficients -/

section Natural

variable {B' : Type*} [CommRing B'] [Algebra R B'] (φ : B →ₐ[R] B')

/-- The map of dual numbers induced by `φ`. -/
def dualMap : DualNumber B →ₐ[R] DualNumber B' :=
  AlgHom.ofLinearMap
    { toFun := fun x => TrivSqZeroExt.inl (φ x.fst) + TrivSqZeroExt.inr (φ x.snd)
      map_add' := fun x y => by ext <;> simp
      map_smul' := fun r x => by ext <;> simp }
    (by ext <;> simp) (fun x y => by ext <;> simp [mul_comm])

/-- The map `Lie(G)(B) → Lie(G)(B')` induced by `φ`. -/
def lieMap (v : lie R A B) : lie R A B' :=
  ⟨φ.toLinearMap ∘ₗ v.1, fun a b => by simp [lie_mul]⟩

theorem pointsEquiv_natural (F : Pts R (TangentAlgebra R A) B) :
    pointsEquiv R A B' (Pts.map φ F) = Pts.map (dualMap φ) (pointsEquiv R A B F) :=
  AlgHom.ext fun a => by
    change toDual (φ.comp F.toAlgHom) a = dualMap φ (toDual F.toAlgHom a)
    ext <;> simp [toDual, dualMap]

theorem expo_natural (v : lie R A B) : expo R A B' (Multiplicative.ofAdd (lieMap φ v)) =
    Pts.map (dualMap φ) (expo R A B (Multiplicative.ofAdd v)) :=
  AlgHom.ext fun a => by
    change one_add (lieMap φ v) a = dualMap φ (one_add v a)
    ext <;> simp [one_add, lieMap, dualMap, oneHom_apply]

theorem zero_natural (g : Pts R A B) :
    zero R A B' (Pts.map φ g) = Pts.map (dualMap φ) (zero R A B g) :=
  AlgHom.ext fun a => by
    change TrivSqZeroExt.inl (φ (g.toAlgHom a)) = dualMap φ (TrivSqZeroExt.inl (g.toAlgHom a))
    ext <;> simp [dualMap]

end Natural

/-! ### Smooth groups -/

section Smooth

variable (R A)

/-- `𝔪/𝔪²` is a retract of the pull-back of `Ω[A⁄R]` to the identity. -/
theorem exists_retract_cotangent :
    letI : Algebra A R := (Bialgebra.counitAlgHom R A).toRingHom.toAlgebra
    ∃ (i : (aug R A).Cotangent →ₗ[R] R ⊗[A] Ω[A⁄R]) (p : R ⊗[A] Ω[A⁄R] →ₗ[R] (aug R A).Cotangent),
      p ∘ₗ i = LinearMap.id := by
  letI : Algebra A R := (Bialgebra.counitAlgHom R A).toRingHom.toAlgebra
  have hA : ∀ a : A, algebraMap A R a = counit (R := R) a := fun _ => rfl
  have hsmul : ∀ (a : A) (m : (aug R A).Cotangent), a • m = counit (R := R) a • m := fun a m => by
    have h := Ideal.Cotangent.smul_eq_zero_of_mem (sub_counit_mem_aug R a) m
    rwa [sub_smul, sub_eq_zero, algebraMap_smul] at h
  haveI : IsScalarTower A R (aug R A).Cotangent := ⟨fun a r m => by
    rw [hsmul, Algebra.smul_def, hA, mul_smul]⟩
  let D : Derivation R A (aug R A).Cotangent := Derivation.mk' toCot fun a b => by
    rw [toCot_mul, hsmul, hsmul]
  let p : R ⊗[A] Ω[A⁄R] →ₗ[R] (aug R A).Cotangent :=
    LinearMap.liftBaseChange R D.liftKaehlerDifferential
  let j : A →ₗ[R] R ⊗[A] Ω[A⁄R] :=
    { toFun := fun a => 1 ⊗ₜ KaehlerDifferential.D R A a
      map_add' := fun a b => by rw [map_add, tmul_add]
      map_smul' := fun r a => by
        rw [Derivation.map_smul, ← algebraMap_smul A r, tmul_smul, RingHom.id_apply,
          smul_tmul', smul_tmul', Algebra.smul_def, hA, Bialgebra.counit_algebraMap,
          smul_eq_mul] }
  have hj : LinearMap.ker (toCot (R := R) (A := A)) ≤ LinearMap.ker j := by
    have hsq : ∀ x ∈ aug R A * aug R A, j x = 0 := fun x hx => by
      induction hx using Submodule.mul_induction_on' with
      | mem_mul_mem x hx y hy =>
        change (1 : R) ⊗ₜ[A] KaehlerDifferential.D R A (x * y) = 0
        rw [Derivation.leibniz, tmul_add, tmul_smul, tmul_smul, smul_tmul', smul_tmul',
          Algebra.smul_def, Algebra.smul_def, hA, hA, mem_aug.mp hx, mem_aug.mp hy, zero_mul,
          zero_tmul, zero_tmul, add_zero]
      | add x _ y _ hx hy => rw [map_add, hx, hy, add_zero]
    intro a ha
    rw [LinearMap.mem_ker, toCot_apply, Ideal.toCotangent_eq_zero, pow_two] at ha
    have h1 := hsq _ ha
    have h2 : j (algebraMap R A (counit a)) = 0 := by
      change (1 : R) ⊗ₜ[A] KaehlerDifferential.D R A _ = 0
      rw [Derivation.map_algebraMap, tmul_zero]
    rwa [map_sub, h2, sub_zero] at h1
  obtain ⟨i, hi⟩ := exists_comp_eq_of_ker_le _ j toCot_surjective hj
  refine ⟨i, p, LinearMap.ext fun y => ?_⟩
  obtain ⟨a, rfl⟩ := toCot_surjective y
  have h1 : i (toCot a) = j a := LinearMap.congr_fun hi a
  rw [LinearMap.comp_apply, h1, LinearMap.id_apply]
  change LinearMap.liftBaseChange R D.liftKaehlerDifferential (1 ⊗ₜ KaehlerDifferential.D R A a) = _
  rw [LinearMap.liftBaseChange_tmul, one_smul, Derivation.liftKaehlerDifferential_comp_D]
  rfl

/-- For `G` smooth over `R`, the cotangent space at the identity is projective. -/
theorem projective_cotangent (A : Type u) [CommRing A] [HopfAlgebra R A] [Algebra.FormallySmooth R A] :
    Module.Projective R (aug R A).Cotangent := by
  letI : Algebra A R := (Bialgebra.counitAlgHom R A).toRingHom.toAlgebra
  obtain ⟨i, p, h⟩ := exists_retract_cotangent R A
  exact Module.Projective.of_split i p h

/-- For `G` of finite type over `R`, the cotangent space at the identity is a finite module. -/
theorem finite_cotangent [Algebra.FiniteType R A] : Module.Finite R (aug R A).Cotangent := by
  letI : Algebra A R := (Bialgebra.counitAlgHom R A).toRingHom.toAlgebra
  obtain ⟨i, p, h⟩ := exists_retract_cotangent R A
  exact Module.Finite.of_surjective p fun y => ⟨i y, LinearMap.congr_fun h y⟩

/-- For a finite projective module `M`, `Hom(M, R) ⊗ N = Hom(M, N)`. -/
theorem dualTensorHom_bijective_of_projective (M N : Type*) [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N] [Module.Finite R M] [Module.Projective R M] :
    Function.Bijective (dualTensorHom R M N) := by
  obtain ⟨n, f, g, -, -, hfg⟩ := Module.Finite.exists_comp_eq_id_of_projective R M
  have hsum : ∀ m : M, ∑ i, g m i • f (Pi.single i 1) = m := fun m => by
    refine Eq.trans ?_ (LinearMap.congr_fun hfg m)
    rw [LinearMap.comp_apply, LinearMap.pi_apply_eq_sum_univ f (g m)]
    refine Finset.sum_congr rfl fun i _ => ?_
    congr 2
    funext j
    simp [Pi.single_apply, eq_comm]
  let c : Fin n → Module.Dual R M := fun i => LinearMap.proj i ∘ₗ g
  let S : (M →ₗ[R] N) →ₗ[R] Module.Dual R M ⊗[R] N :=
    { toFun := fun φ => ∑ i, c i ⊗ₜ φ (f (Pi.single i 1))
      map_add' := fun φ ψ => by simp [tmul_add, Finset.sum_add_distrib]
      map_smul' := fun r φ => by simp [Finset.smul_sum] }
  refine ⟨Function.LeftInverse.injective (g := S) fun t => ?_, fun φ => ⟨S φ, ?_⟩⟩
  · induction t with
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | tmul ξ y =>
      change ∑ i, c i ⊗ₜ[R] dualTensorHom R M N (ξ ⊗ₜ y) (f (Pi.single i 1)) = ξ ⊗ₜ y
      simp only [dualTensorHom_apply, ← smul_tmul, ← sum_tmul]
      congr 1
      refine LinearMap.ext fun m => ?_
      conv_rhs => rw [← hsum m, map_sum]
      simp [c, mul_comm]
  · refine LinearMap.ext fun m => ?_
    change dualTensorHom R M N (∑ i, c i ⊗ₜ φ (f (Pi.single i 1))) m = φ m
    conv_rhs => rw [← hsum m, map_sum]
    simp [c, dualTensorHom_apply]

variable (B)

/-- **`Lie(G)(B) = Lie(G) ⊗ B`** when the cotangent space at the identity is finite projective. -/
noncomputable def lieBaseChange [Module.Projective R (aug R A).Cotangent]
    [Module.Finite R (aug R A).Cotangent] : lie R A R ⊗[R] B ≃ₗ[R] lie R A B :=
  (TensorProduct.congr (lieEquiv (R := R) (A := A) (B := R)).symm (.refl R B)).trans
    ((LinearEquiv.ofBijective _ (dualTensorHom_bijective_of_projective R (aug R A).Cotangent B)).trans
      ((lieEquiv (R := R) (A := A) (B := B)).restrictScalars R))

/-- The isomorphism is `v ⊗ b ↦ (a ↦ v(a) b)`. -/
theorem lieBaseChange_tmul [Module.Projective R (aug R A).Cotangent]
    [Module.Finite R (aug R A).Cotangent] (v : lie R A R) (b : B) (a : A) :
    (lieBaseChange R A B (v ⊗ₜ b)).1 a = v.1 a • b := by
  obtain ⟨φ, rfl⟩ := lieEquiv.surjective v
  simp only [lieBaseChange, LinearEquiv.trans_apply, TensorProduct.congr_tmul,
    LinearEquiv.symm_apply_apply]
  rfl

/-- **For `G` smooth over `R`**, `TG` is the semidirect product of `G` with the vector group of
the finite projective `R`-module `Lie(G)`: the kernel of `TG(B) → G(B)` is `Lie(G) ⊗ B`. -/
noncomputable def smoothLieEquiv (A : Type u) [CommRing A] [HopfAlgebra R A] [Algebra.Smooth R A] : lie R A R ⊗[R] B ≃ₗ[R] lie R A B :=
  haveI := Algebra.Smooth.formallySmooth (R := R) (A := A)
  haveI := Algebra.Smooth.finitePresentation (R := R) (A := A)
  haveI := projective_cotangent R A
  haveI := finite_cotangent R A
  lieBaseChange R A B

end Smooth

end TangentGroup
