import QOU.BraidsAndKnots.HAdicDrinfeld.QuasiBialgebra
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleCategory
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.LinearAlgebra.Contraction

/-!
# The Casimir data of a Lie algebra with an invariant symmetric tensor

Bean `qou-kzjb`. Let `L` be a Lie algebra over a commutative ring `k` and `t ∈ L ⊗ L` a symmetric
tensor with `[x, t] = 0` for every `x ∈ L`. The universal enveloping algebra `U(L)`, with
`Δ(x) = x ⊗ 1 + 1 ⊗ x`, and the image of `t` are the data `(Δ, t)` from which the h-adic Drinfeld
category is built.

* `ofLie`, `ofLieCounit`: the `CasimirData` and its `CounitData`, for every such `(L, t)`.
* `glTensor`: for a finitely generated free module `V`, the element of `End V ⊗ End V` which acts
  on `V ⊗ V` by the flip. It is symmetric and invariant. In a basis it is `Σ E_ij ⊗ E_ji`; no basis
  is used.
* `vectorRep`, `vectorRep_flip`: the vector representation of `gl(V)`, on which the invariant tensor
  acts by the flip.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [kassel1995] Quantum Groups, Ch. V, Ch. XX
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon

section Lie

variable (k L : Type*) [CommRing k] [LieRing L] [LieAlgebra k L]

local notation "U" => UniversalEnvelopingAlgebra k L

/-- `x ↦ x ⊗ 1 + 1 ⊗ x`. -/
def primitive : L →ₗ⁅k⁆ U ⊗[k] U where
  toLinearMap := (TensorProduct.mk k U U).flip 1 ∘ₗ ((UniversalEnvelopingAlgebra.ι k : L →ₗ⁅k⁆ U) : L →ₗ[k] U) +
    TensorProduct.mk k U U 1 ∘ₗ ((UniversalEnvelopingAlgebra.ι k : L →ₗ⁅k⁆ U) : L →ₗ[k] U)
  map_lie' {x y} := by
    change UniversalEnvelopingAlgebra.ι k ⁅x, y⁆ ⊗ₜ[k] 1 + 1 ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k ⁅x, y⁆
      = ⁅UniversalEnvelopingAlgebra.ι k x ⊗ₜ[k] (1 : U) + 1 ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k x,
        UniversalEnvelopingAlgebra.ι k y ⊗ₜ[k] (1 : U) + 1 ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k y⁆
    rw [LieHom.map_lie, LieRing.of_associative_ring_bracket, LieRing.of_associative_ring_bracket]
    simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
      TensorProduct.sub_tmul, TensorProduct.tmul_sub]
    abel

/-- The coproduct of `U(L)`. -/
def comul : U →ₐ[k] U ⊗[k] U := UniversalEnvelopingAlgebra.lift k (primitive k L)

/-- The counit of `U(L)`. -/
def counit : U →ₐ[k] k := UniversalEnvelopingAlgebra.lift k 0

variable {k L}

@[simp] theorem comul_ι (x : L) : comul k L (UniversalEnvelopingAlgebra.ι k x) =
    UniversalEnvelopingAlgebra.ι k x ⊗ₜ[k] 1 + 1 ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k x :=
  UniversalEnvelopingAlgebra.lift_ι_apply k _ x

@[simp] theorem counit_ι (x : L) : counit k L (UniversalEnvelopingAlgebra.ι k x) = 0 :=
  UniversalEnvelopingAlgebra.lift_ι_apply k _ x

/-- A subalgebra of `U(L)` that contains `L` is everything. -/
theorem mem_of_ι (S : Subalgebra k U) (h : ∀ x : L, UniversalEnvelopingAlgebra.ι k x ∈ S) (a : U) :
    a ∈ S := by
  let f : L →ₗ⁅k⁆ S :=
    { toFun := fun x => ⟨UniversalEnvelopingAlgebra.ι k x, h x⟩
      map_add' := fun x y => Subtype.ext (LieHom.map_add (UniversalEnvelopingAlgebra.ι k) x y)
      map_smul' := fun r x => Subtype.ext (LieHom.map_smul (UniversalEnvelopingAlgebra.ι k) r x)
      map_lie' := fun {x y} => Subtype.ext (LieHom.map_lie (UniversalEnvelopingAlgebra.ι k) x y) }
  have e : S.val.comp (UniversalEnvelopingAlgebra.lift k f) = AlgHom.id k U :=
    UniversalEnvelopingAlgebra.hom_ext k (LieHom.ext fun x =>
      congrArg Subtype.val (UniversalEnvelopingAlgebra.lift_ι_apply k f x))
  have := (UniversalEnvelopingAlgebra.lift k f a).2
  rwa [show ((UniversalEnvelopingAlgebra.lift k f a : S) : U) = a from DFunLike.congr_fun e a]
    at this

/-- Two algebra maps out of `U(L)` that agree on `L` are equal. -/
theorem envelope_ext {B : Type*} [Semiring B] [Algebra k B] {f g : U →ₐ[k] B}
    (h : ∀ x : L, f (UniversalEnvelopingAlgebra.ι k x) = g (UniversalEnvelopingAlgebra.ι k x))
    (a : U) : f a = g a :=
  mem_of_ι (AlgHom.equalizer f g) h a

/-- An element that commutes with the image of `L` commutes with the image of `U(L)`. -/
theorem commute_of_ι {B : Type*} [Ring B] [Algebra k B] (f : U →ₐ[k] B) {t : B}
    (h : ∀ x : L, Commute t (f (UniversalEnvelopingAlgebra.ι k x))) (a : U) : Commute t (f a) := by
  have := mem_of_ι ((Subalgebra.centralizer k ({t} : Set B)).comap f) (fun x => by
    simpa [-UniversalEnvelopingAlgebra.ι_apply, Subalgebra.mem_centralizer_iff] using (h x).eq) a
  simpa [Subalgebra.mem_centralizer_iff] using this

/-- `L ⊗ L → U(L) ⊗ U(L)`. -/
def envelopeTensor : L ⊗[k] L →ₗ[k] U ⊗[k] U :=
  TensorProduct.map ((UniversalEnvelopingAlgebra.ι k : L →ₗ⁅k⁆ U) : L →ₗ[k] U)
    ((UniversalEnvelopingAlgebra.ι k : L →ₗ⁅k⁆ U) : L →ₗ[k] U)

@[simp] theorem envelopeTensor_tmul (x y : L) : envelopeTensor (x ⊗ₜ[k] y) =
    UniversalEnvelopingAlgebra.ι k x ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k y := rfl

/-- The image of `[x, s]` is the commutator of `Δ x` with the image of `s`. -/
theorem envelopeTensor_lie (x : L) (s : L ⊗[k] L) : envelopeTensor ⁅x, s⁆ =
    comul k L (UniversalEnvelopingAlgebra.ι k x) * envelopeTensor s -
      envelopeTensor s * comul k L (UniversalEnvelopingAlgebra.ι k x) := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    rw [TensorProduct.LieModule.lie_tmul_right, map_add, envelopeTensor_tmul, envelopeTensor_tmul,
      envelopeTensor_tmul, LieHom.map_lie, LieHom.map_lie, LieRing.of_associative_ring_bracket,
      LieRing.of_associative_ring_bracket, comul_ι]
    simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
      TensorProduct.sub_tmul, TensorProduct.tmul_sub]
    abel
  | add a b ha hb => rw [lie_add, map_add, map_add, ha, hb, mul_add, add_mul]; abel

/-- **The Casimir data of a Lie algebra** with an invariant symmetric tensor. -/
def ofLie (t : L ⊗[k] L) (hs : TensorProduct.comm k L L t = t) (ht : ∀ x : L, ⁅x, t⁆ = 0) :
    CasimirData k U where
  Δ := comul k L
  t := envelopeTensor t
  cocomm a := envelope_ext (f := (Algebra.TensorProduct.comm k U U).toAlgHom.comp (comul k L))
    (g := comul k L) (fun x => by simp [-UniversalEnvelopingAlgebra.ι_apply, add_comm]) a
  invariant := commute_of_ι (comul k L) fun x => by
    have := envelopeTensor_lie x t
    rw [ht, map_zero] at this
    exact (sub_eq_zero.1 this.symm).symm
  symm := by
    have e : ∀ s : L ⊗[k] L, Algebra.TensorProduct.comm k U U (envelopeTensor s) =
        envelopeTensor (TensorProduct.comm k L L s) := fun s => by
      induction s using TensorProduct.induction_on with
      | zero => simp [-UniversalEnvelopingAlgebra.ι_apply]
      | tmul a b => simp [-UniversalEnvelopingAlgebra.ι_apply]
      | add a b ha hb => simp only [map_add, ha, hb]
    rw [e, hs]
  split_left := by
    generalize t = s
    induction s using TensorProduct.induction_on with
    | zero => simp [-UniversalEnvelopingAlgebra.ι_apply, leg23]
    | tmul a b => simp [-UniversalEnvelopingAlgebra.ι_apply, leg13, leg23, TensorProduct.add_tmul]
    | add a b ha hb => simp only [map_add, ha, hb]; abel
  split_right := by
    generalize t = s
    induction s using TensorProduct.induction_on with
    | zero => simp [-UniversalEnvelopingAlgebra.ι_apply, leg12]
    | tmul a b => simp [-UniversalEnvelopingAlgebra.ι_apply, leg12, leg13, TensorProduct.tmul_add]
    | add a b ha hb =>
      have e : leg12 (envelopeTensor (a + b)) = leg12 (envelopeTensor a) +
          leg12 (k := k) (envelopeTensor b) := by
        simp only [leg12, map_add, TensorProduct.add_tmul]
      rw [e]
      simp only [map_add, ha, hb]; abel

/-- `(id ⊗ Δ) Δ x`, re-associated, on `L`. -/
theorem comul_right_ι (x : L) : (Algebra.TensorProduct.assoc k k U U U).symm
    (Algebra.TensorProduct.map (AlgHom.id k U) (comul k L)
      (comul k L (UniversalEnvelopingAlgebra.ι k x))) =
    (UniversalEnvelopingAlgebra.ι k x ⊗ₜ[k] 1) ⊗ₜ[k] 1 +
      ((1 ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k x) ⊗ₜ[k] 1 +
        (1 ⊗ₜ[k] 1) ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k x) := by
  rw [comul_ι, map_add, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul,
    comul_ι, map_one, Algebra.TensorProduct.one_def, TensorProduct.tmul_add, map_add, AlgHom.id_apply,
    AlgHom.id_apply, Algebra.TensorProduct.assoc_symm_tmul, Algebra.TensorProduct.assoc_symm_tmul,
    Algebra.TensorProduct.assoc_symm_tmul]

/-- `(Δ ⊗ id) Δ x` on `L`. -/
theorem comul_left_ι (x : L) : Algebra.TensorProduct.map (comul k L) (AlgHom.id k U)
      (comul k L (UniversalEnvelopingAlgebra.ι k x)) =
    (UniversalEnvelopingAlgebra.ι k x ⊗ₜ[k] 1) ⊗ₜ[k] 1 +
      ((1 ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k x) ⊗ₜ[k] 1 +
        (1 ⊗ₜ[k] 1) ⊗ₜ[k] UniversalEnvelopingAlgebra.ι k x) := by
  rw [comul_ι, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul,
    comul_ι, map_one (comul k L), map_one (AlgHom.id k U), Algebra.TensorProduct.one_def,
    TensorProduct.add_tmul, AlgHom.id_apply, add_assoc]

/-- The coproduct of `U(L)` is coassociative. -/
theorem comul_coassoc (a : U) : (Algebra.TensorProduct.assoc k k U U U).symm
    (Algebra.TensorProduct.map (AlgHom.id k U) (comul k L) (comul k L a)) =
    Algebra.TensorProduct.map (comul k L) (AlgHom.id k U) (comul k L a) := by
  let f : U →ₐ[k] (U ⊗[k] U) ⊗[k] U :=
    (Algebra.TensorProduct.assoc k k U U U).symm.toAlgHom.comp
      ((Algebra.TensorProduct.map (AlgHom.id k U) (comul k L)).comp (comul k L))
  let g : U →ₐ[k] (U ⊗[k] U) ⊗[k] U :=
    (Algebra.TensorProduct.map (comul k L) (AlgHom.id k U)).comp (comul k L)
  have h : ∀ x : L, f (UniversalEnvelopingAlgebra.ι k x) = g (UniversalEnvelopingAlgebra.ι k x) :=
    fun x => by
      simp only [f, g, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
      rw [comul_right_ι, comul_left_ι]
  have e : f a = g a := envelope_ext h a
  simpa only [f, g, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe] using e

/-- The counit data of a Lie algebra with an invariant symmetric tensor. -/
def ofLieCounit (t : L ⊗[k] L) (hs : TensorProduct.comm k L L t = t) (ht : ∀ x : L, ⁅x, t⁆ = 0) :
    CounitData (ofLie t hs ht) where
  ε := counit k L
  coassoc := comul_coassoc
  counit_left a := envelope_ext
    (f := (Algebra.TensorProduct.lid k U).toAlgHom.comp
      ((Algebra.TensorProduct.map (counit k L) (AlgHom.id k U)).comp (comul k L)))
    (g := AlgHom.id k U) (fun x => by simp [-UniversalEnvelopingAlgebra.ι_apply]) a
  counit_right a := envelope_ext
    (f := (Algebra.TensorProduct.rid k k U).toAlgHom.comp
      ((Algebra.TensorProduct.map (AlgHom.id k U) (counit k L)).comp (comul k L)))
    (g := AlgHom.id k U) (fun x => by simp [-UniversalEnvelopingAlgebra.ι_apply]) a
  ε_t_left := by
    change Algebra.TensorProduct.lid k U (Algebra.TensorProduct.map (counit k L) (AlgHom.id k U)
      (envelopeTensor t)) = 0
    generalize t = s
    induction s using TensorProduct.induction_on with
    | zero => simp [-UniversalEnvelopingAlgebra.ι_apply]
    | tmul a b => simp [-UniversalEnvelopingAlgebra.ι_apply]
    | add a b ha hb => rw [map_add, map_add, map_add, ha, hb, add_zero]
  ε_t_right := by
    change Algebra.TensorProduct.rid k k U (Algebra.TensorProduct.map (AlgHom.id k U) (counit k L)
      (envelopeTensor t)) = 0
    generalize t = s
    induction s using TensorProduct.induction_on with
    | zero => simp [-UniversalEnvelopingAlgebra.ι_apply]
    | tmul a b => simp [-UniversalEnvelopingAlgebra.ι_apply]
    | add a b ha hb => rw [map_add, map_add, map_add, ha, hb, add_zero]

end Lie

/-! ## The general linear Lie algebra -/

section GL

universe u

variable (k V : Type u) [CommRing k] [AddCommGroup V] [Module k V] [Module.Free k V]
  [Module.Finite k V]

/-- `End V ⊗ End V ≃ End (V ⊗ V)`. -/
noncomputable def endPair : Module.End k V ⊗[k] Module.End k V ≃ₗ[k] Module.End k (V ⊗[k] V) :=
  homTensorHomEquiv k V V V V

/-- **The invariant tensor of `gl(V)`**: the element that acts on `V ⊗ V` by the flip. -/
noncomputable def glTensor : Module.End k V ⊗[k] Module.End k V :=
  (endPair k V).symm (TensorProduct.comm k V V).toLinearMap

variable {k V}

theorem endPair_tmul (f g : Module.End k V) : endPair k V (f ⊗ₜ[k] g) = TensorProduct.map f g := by
  simp [endPair, homTensorHomEquiv_apply]

theorem endPair_glTensor :
    endPair k V (glTensor k V) = (TensorProduct.comm k V V).toLinearMap :=
  (endPair k V).apply_symm_apply _

theorem glTensor_symm :
    TensorProduct.comm k (Module.End k V) (Module.End k V) (glTensor k V) = glTensor k V := by
  set P : Module.End k (V ⊗[k] V) := (TensorProduct.comm k V V).toLinearMap
  have hP : P * P = 1 := LinearMap.ext fun x => (TensorProduct.comm k V V).symm_apply_apply x
  have e : ∀ s, endPair k V (TensorProduct.comm k (Module.End k V) (Module.End k V) s) =
      P * endPair k V s * P := fun s => by
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul f g =>
      rw [TensorProduct.comm_tmul, endPair_tmul, endPair_tmul]
      exact TensorProduct.ext' fun x y => by simp [P]
    | add a b ha hb => rw [map_add, map_add, map_add, ha, hb, mul_add, add_mul]
  refine (endPair k V).injective ?_
  rw [e, endPair_glTensor, hP, one_mul]

theorem glTensor_invariant (x : Module.End k V) : ⁅x, glTensor k V⁆ = 0 := by
  set P : Module.End k (V ⊗[k] V) := (TensorProduct.comm k V V).toLinearMap
  set T : Module.End k (V ⊗[k] V) := TensorProduct.map x 1 + TensorProduct.map 1 x
  have e : ∀ s : Module.End k V ⊗[k] Module.End k V,
      endPair k V ⁅x, s⁆ = T * endPair k V s - endPair k V s * T := fun s => by
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul f g =>
      rw [TensorProduct.LieModule.lie_tmul_right, map_add, endPair_tmul, endPair_tmul, endPair_tmul]
      refine TensorProduct.ext' fun v w => ?_
      simp only [T, LieRing.of_associative_ring_bracket, LinearMap.add_apply, LinearMap.sub_apply,
        Module.End.mul_apply, TensorProduct.map_tmul, Module.End.one_apply, map_add,
        TensorProduct.sub_tmul, TensorProduct.tmul_sub]
      abel
    | add a b ha hb => rw [lie_add, map_add, map_add, ha, hb, mul_add T, add_mul _ _ T]; abel
  refine (endPair k V).injective ?_
  rw [e, endPair_glTensor, map_zero, sub_eq_zero]
  exact TensorProduct.ext' fun v w => by simp [T, add_comm]

variable (k V)

/-- The Casimir data of `gl(V)`. -/
noncomputable def glData : CasimirData k (UniversalEnvelopingAlgebra k (Module.End k V)) :=
  ofLie (glTensor k V) glTensor_symm glTensor_invariant

/-- The counit data of `gl(V)`. -/
noncomputable def glCounit : CounitData (glData k V) :=
  ofLieCounit (glTensor k V) glTensor_symm glTensor_invariant

/-- The vector representation of `gl(V)`. -/
noncomputable def vectorRep : Rep.{u, u, u} (glData k V) where
  V := V
  ρ := UniversalEnvelopingAlgebra.lift k (LieHom.id : Module.End k V →ₗ⁅k⁆ Module.End k V)

/-- **On the vector representation the invariant tensor acts by the flip.** -/
theorem vectorRep_flip : Rep.pairAction (vectorRep k V) (vectorRep k V) (glData k V).t =
    (TensorProduct.comm k V V).toLinearMap := by
  rw [← endPair_glTensor]
  change Rep.pairAction _ _ (envelopeTensor (glTensor k V)) = _
  generalize glTensor k V = s
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul f g =>
    rw [envelopeTensor_tmul, Rep.pairAction_tmul, endPair_tmul]
    change TensorProduct.map (UniversalEnvelopingAlgebra.lift k _ _)
      (UniversalEnvelopingAlgebra.lift k _ _) = _
    rw [UniversalEnvelopingAlgebra.lift_ι_apply, UniversalEnvelopingAlgebra.lift_ι_apply]
    rfl
  | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]

end GL

end QOU.BraidsAndKnots.HAdicDrinfeld
