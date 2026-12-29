import QOU.BraidsAndKnots.HAdicDrinfeld.LieCasimir
import Mathlib.Algebra.Lie.SkewAdjoint
import Mathlib.Tactic.LinearCombination

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# The invariant tensor of the Lie algebra of a symmetric or alternating form

Bean `qou-kzjb`. Let `B` be a bilinear form on a `k`-module `V` with `B(x, y) = s B(y, x)`, `s² = 1`,
and let `e_i`, `f_i` be finitely many vectors with `x = ∑ B(f_i, x) e_i` for all `x`. (They exist when
`V` is free of finite rank and `B` identifies `V` with its dual, `exists_dual`.) Let `so(B)` be the
Lie algebra of the endomorphisms that are skew for `B`: the orthogonal Lie algebra for `s = 1`, the
symplectic one for `s = −1`.

* `wedge`: `a ∧ b = B(b, ·) a − s B(a, ·) b`, an element of `so(B)`.
* `formTensor`: the element `∑ (e_i ∧ e_j) ⊗ (f_i ∧ f_j)` of `so(B) ⊗ so(B)`. It is symmetric
  (`formTensor_symm`) and invariant (`formTensor_invariant`).
* `formData`, `formCounit`: the resulting Casimir data on the universal enveloping algebra, for any
  multiple `c` of this tensor.
* `formRep_t`: **on `V ⊗ V` the invariant tensor acts by `−2c (P − s Q)`**, where `P` is the flip and
  `Q(x ⊗ y) = B(x, y) ∑ e_i ⊗ f_i`.

Both cases are treated at once and no basis of the Lie algebra is chosen. The symmetry and the
invariance hold in `so(B) ⊗ so(B)` itself; they are not deduced from the action on `V ⊗ V`.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §3
-- Ref: [kohno1987] Ann. Inst. Fourier 37 (1987) 139–160
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open scoped TensorProduct

universe u

variable {k V ι : Type*} [CommRing k] [AddCommGroup V] [Module k V] [Fintype ι]

/-- A symmetric (`s = 1`) or alternating (`s = −1`) form `B` with dual families `e`, `f`. -/
structure FormDual (B : LinearMap.BilinForm k V) (s : k) (e f : ι → V) : Prop where
  sq : s * s = 1
  symm : ∀ x y, B x y = s * B y x
  dual : ∀ x, ∑ i, B (f i) x • e i = x

namespace FormDual

variable {B : LinearMap.BilinForm k V} {s : k} {e f : ι → V} (H : FormDual B s e f)
include H

theorem dual' (x : V) : ∑ i, B x (f i) • e i = s • x := by
  conv_rhs => rw [← H.dual x, Finset.smul_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [H.symm x, mul_smul]

/-- The form is separating. -/
theorem sep {x y : V} (h : ∀ z, B x z = B y z) : x = y := by
  rw [← H.dual x, ← H.dual y]
  exact Finset.sum_congr rfl fun i _ => by rw [H.symm _ x, H.symm _ y, h]

theorem dual_right (x : V) : ∑ i, B x (e i) • f i = x := by
  refine H.sep fun z => ?_
  conv_rhs => rw [← H.dual z]
  simp [mul_comm]

theorem dual_right' (x : V) : ∑ i, B (e i) x • f i = s • x := by
  conv_rhs => rw [← H.dual_right x, Finset.smul_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [H.symm _ x, mul_smul]

variable {M : Type*} [AddCommGroup M] [Module k M]

/-- `∑ f_i ⊗ e_i = s ∑ e_i ⊗ f_i`. -/
theorem sum_flip (β : V →ₗ[k] V →ₗ[k] M) : ∑ i, β (f i) (e i) = s • ∑ i, β (e i) (f i) := by
  have h1 : ∑ i, β (f i) (e i) = ∑ i, ∑ j, B (f j) (f i) • β (e j) (e i) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_lhs => rw [← H.dual (f i)]
    simp
  have h2 : ∑ i, β (e i) (f i) = ∑ i, ∑ j, B (f j) (f i) • β (e i) (e j) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_lhs => rw [← H.dual (f i)]
    simp
  rw [h1, h2, Finset.sum_comm, Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.smul_sum]
  exact Finset.sum_congr rfl fun j _ => by rw [H.symm (f i), mul_smul]

/-- `∑ e_i ⊗ f_i` is invariant under the skew endomorphisms. -/
theorem sum_skew (β : V →ₗ[k] V →ₗ[k] M) {x : Module.End k V} (hx : ∀ v w, B (x v) w = -B v (x w)) :
    ∑ i, β (x (e i)) (f i) + ∑ i, β (e i) (x (f i)) = 0 := by
  have h1 : ∑ i, β (x (e i)) (f i) = ∑ i, ∑ j, B (f j) (x (e i)) • β (e j) (f i) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_lhs => rw [← H.dual (x (e i))]
    simp
  have h2 : ∑ i, β (e i) (x (f i)) = ∑ i, ∑ j, B (x (f i)) (e j) • β (e i) (f j) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    conv_lhs => rw [← H.dual_right (x (f i))]
    simp
  rw [h1, h2, Finset.sum_comm, ← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_eq_zero fun j _ => by rw [hx, neg_smul, add_neg_cancel]

end FormDual

/-- **Dual families exist** for a form on a free module of finite rank that represents every
functional. The loop value `∑ B(e_i, f_i)` is `s` times the rank. -/
theorem exists_dual {B : LinearMap.BilinForm k V} {s : k} (hs : s * s = 1)
    (hB : ∀ x y, B x y = s * B y x) (b : Module.Basis ι k V) (h : Function.Surjective B) :
    ∃ f : ι → V, FormDual B s b f ∧ ∑ i, B (b i) (f i) = s * Fintype.card ι := by
  choose f hf using fun i => h (b.coord i)
  refine ⟨f, ⟨hs, hB, fun x => ?_⟩, ?_⟩
  · simp only [hf]; exact b.sum_repr x
  · have : ∀ i, B (b i) (f i) = s := fun i => by rw [hB, hf]; simp
    simp [this, mul_comm]

/-! ## 1. The invariant tensor -/

section Tensor

variable {B : LinearMap.BilinForm k V} {s : k} {e f : ι → V} (H : FormDual B s e f)

theorem skew_iff (x : Module.End k V) :
    x ∈ skewAdjointLieSubalgebra B ↔ ∀ v w, B (x v) w = -B v (x w) := by
  change x ∈ B.skewAdjointSubmodule ↔ _
  rw [LinearMap.mem_skewAdjointSubmodule]
  refine forall_congr' fun v => forall_congr' fun w => ?_
  simp

/-- `a ∧ b = B(b, ·) a − s B(a, ·) b`. -/
def wedge : V →ₗ[k] V →ₗ[k] skewAdjointLieSubalgebra B :=
  LinearMap.mk₂ k (fun a b => ⟨(B b).smulRight a - s • (B a).smulRight b, (skew_iff _).2 fun v w => by
      simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, map_sub,
        map_smul, smul_eq_mul]
      rw [H.symm v a, H.symm v b]
      linear_combination -(B b v * B a w) * H.sq⟩)
    (fun a a' b => Subtype.ext (LinearMap.ext fun v => by simp; module))
    (fun r a b => Subtype.ext (LinearMap.ext fun v => by simp; module))
    (fun a b b' => Subtype.ext (LinearMap.ext fun v => by simp; module))
    (fun r a b => Subtype.ext (LinearMap.ext fun v => by simp; module))

theorem wedge_apply (a b v : V) : (wedge H a b : Module.End k V) v = B b v • a - s • B a v • b := rfl

theorem wedge_lie (x : skewAdjointLieSubalgebra B) (a b : V) :
    ⁅x, wedge H a b⁆ = wedge H ((x : Module.End k V) a) b + wedge H a ((x : Module.End k V) b) := by
  have hx := (skew_iff _).1 x.2
  refine Subtype.ext (LinearMap.ext fun v => ?_)
  change (x : Module.End k V) ((wedge H a b : Module.End k V) v) -
    (wedge H a b : Module.End k V) ((x : Module.End k V) v) =
      (wedge H _ b : Module.End k V) v + (wedge H a _ : Module.End k V) v
  simp only [wedge_apply, map_sub, map_smul, hx]
  module

/-- **The invariant tensor** `∑ (e_i ∧ e_j) ⊗ (f_i ∧ f_j)`. -/
noncomputable def formTensor : skewAdjointLieSubalgebra B ⊗[k] skewAdjointLieSubalgebra B :=
  ∑ i, ∑ j, wedge H (e i) (e j) ⊗ₜ[k] wedge H (f i) (f j)

/-- `(a, b) ↦ (a ∧ c) ⊗ (b ∧ d)`. -/
noncomputable def wedgeLeft (c d : V) : V →ₗ[k] V →ₗ[k]
    skewAdjointLieSubalgebra B ⊗[k] skewAdjointLieSubalgebra B :=
  (TensorProduct.mk k _ _).compl₁₂ ((wedge H).flip c) ((wedge H).flip d)

/-- `(a, b) ↦ (c ∧ a) ⊗ (d ∧ b)`. -/
noncomputable def wedgeRight (c d : V) : V →ₗ[k] V →ₗ[k]
    skewAdjointLieSubalgebra B ⊗[k] skewAdjointLieSubalgebra B :=
  (TensorProduct.mk k _ _).compl₁₂ (wedge H c) (wedge H d)

theorem formTensor_symm : TensorProduct.comm k _ _ (formTensor H) = formTensor H := by
  have h1 : TensorProduct.comm k _ _ (formTensor H) =
      ∑ j, ∑ i, wedgeLeft H (f j) (e j) (f i) (e i) := by
    simp only [formTensor, map_sum, TensorProduct.comm_tmul]
    exact Finset.sum_comm
  have h2 : ∀ j, ∑ i, wedgeLeft H (f j) (e j) (f i) (e i) =
      s • ∑ i, wedgeLeft H (f j) (e j) (e i) (f i) := fun j => H.sum_flip _
  have h3 : ∀ i, ∑ j, wedgeRight H (e i) (f i) (f j) (e j) =
      s • ∑ j, wedgeRight H (e i) (f i) (e j) (f j) := fun i => H.sum_flip _
  rw [h1, Finset.sum_congr rfl fun j _ => h2 j, ← Finset.smul_sum, Finset.sum_comm]
  change s • ∑ i, ∑ j, wedgeRight H (e i) (f i) (f j) (e j) = _
  rw [Finset.sum_congr rfl fun i _ => h3 i, ← Finset.smul_sum, smul_smul, H.sq, one_smul]
  rfl

theorem formTensor_invariant (x : skewAdjointLieSubalgebra B) : ⁅x, formTensor H⁆ = 0 := by
  have hx := (skew_iff _).1 x.2
  have h1 : ⁅x, formTensor H⁆ =
      ∑ j, (∑ i, wedgeLeft H (e j) (f j) ((x : Module.End k V) (e i)) (f i) +
        ∑ i, wedgeLeft H (e j) (f j) (e i) ((x : Module.End k V) (f i))) +
      ∑ i, (∑ j, wedgeRight H (e i) (f i) ((x : Module.End k V) (e j)) (f j) +
        ∑ j, wedgeRight H (e i) (f i) (e j) ((x : Module.End k V) (f j))) := by
    have h2 : ∀ F G : ι → ι → skewAdjointLieSubalgebra B ⊗[k] skewAdjointLieSubalgebra B,
        ∑ j, ∑ i, F j i + ∑ i, ∑ j, G i j = ∑ i, ∑ j, (F j i + G i j) := fun F G => by
      rw [Finset.sum_comm]; simp only [Finset.sum_add_distrib]
    simp only [← Finset.sum_add_distrib (s := Finset.univ) (f := fun i => wedgeLeft H _ _ _ _),
      ← Finset.sum_add_distrib (s := Finset.univ) (f := fun i => wedgeRight H _ _ _ _)]
    rw [h2]
    simp only [formTensor, lie_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [TensorProduct.LieModule.lie_tmul_right, wedge_lie, wedge_lie, TensorProduct.add_tmul,
      TensorProduct.tmul_add]
    have e1 : ∀ a b c d : V, wedgeLeft H c d a b = wedge H a c ⊗ₜ[k] wedge H b d :=
      fun _ _ _ _ => rfl
    have e2 : ∀ a b c d : V, wedgeRight H c d a b = wedge H c a ⊗ₜ[k] wedge H d b :=
      fun _ _ _ _ => rfl
    rw [e1, e1, e2, e2]
    abel
  rw [h1, Finset.sum_eq_zero fun j _ => H.sum_skew _ hx, Finset.sum_eq_zero fun i _ => H.sum_skew _ hx,
    add_zero]

/-! ## 2. The Casimir data and the vector representation -/

/-- The Casimir data of `so(B)`, with the invariant tensor multiplied by `c`. -/
noncomputable def formData (c : k) :
    CasimirData k (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B)) :=
  ofLie (c • formTensor H) (by rw [map_smul, formTensor_symm])
    fun x => by rw [lie_smul, formTensor_invariant, smul_zero]

/-- The counit data of `so(B)`. -/
noncomputable def formCounit (c : k) : CounitData (formData H c) :=
  ofLieCounit (c • formTensor H) (by rw [map_smul, formTensor_symm])
    fun x => by rw [lie_smul, formTensor_invariant, smul_zero]

/-- A linear map that commutes with a Lie algebra commutes with its enveloping algebra. -/
theorem intertwine_of_ι {L W W' : Type*} [LieRing L] [LieAlgebra k L] [AddCommGroup W] [Module k W]
    [AddCommGroup W'] [Module k W'] (ρ : UniversalEnvelopingAlgebra k L →ₐ[k] Module.End k W)
    (ρ' : UniversalEnvelopingAlgebra k L →ₐ[k] Module.End k W') (g : W →ₗ[k] W')
    (h : ∀ x : L, g ∘ₗ ρ (UniversalEnvelopingAlgebra.ι k x) =
      ρ' (UniversalEnvelopingAlgebra.ι k x) ∘ₗ g) (a : UniversalEnvelopingAlgebra k L) :
    g ∘ₗ ρ a = ρ' a ∘ₗ g :=
  mem_of_ι
    { carrier := {a | g ∘ₗ ρ a = ρ' a ∘ₗ g}
      mul_mem' := fun {a b} (ha : _ = _) (hb : _ = _) => by
        change g ∘ₗ ρ (a * b) = ρ' (a * b) ∘ₗ g
        rw [map_mul, map_mul, Module.End.mul_eq_comp, Module.End.mul_eq_comp, ← LinearMap.comp_assoc,
          ha, LinearMap.comp_assoc, hb, LinearMap.comp_assoc]
      add_mem' := fun {a b} (ha : _ = _) (hb : _ = _) => by
        change g ∘ₗ ρ (a + b) = ρ' (a + b) ∘ₗ g
        rw [map_add, map_add, LinearMap.comp_add, LinearMap.add_comp, ha, hb]
      algebraMap_mem' := fun r => by
        change g ∘ₗ ρ (algebraMap k _ r) = ρ' (algebraMap k _ r) ∘ₗ g
        rw [AlgHom.commutes, AlgHom.commutes]
        exact LinearMap.ext fun v => by simp } h a

end Tensor

section Rep

variable {k V : Type u} {ι : Type*} [CommRing k] [AddCommGroup V] [Module k V] [Fintype ι]
  {B : LinearMap.BilinForm k V} {s : k} {e f : ι → V} (H : FormDual B s e f) (c : k)

/-- The vector representation of `so(B)`. -/
noncomputable def formRep : Rep.{u, u, u} (formData H c) where
  V := V
  ρ := UniversalEnvelopingAlgebra.lift k (skewAdjointLieSubalgebra B).incl

theorem formRep_ι (x : skewAdjointLieSubalgebra B) :
    (formRep H c).ρ (UniversalEnvelopingAlgebra.ι k x) = (x : Module.End k V) :=
  UniversalEnvelopingAlgebra.lift_ι_apply k _ x

/-- `∑ e_i ⊗ f_i`. -/
def cupVector (e f : ι → V) : V ⊗[k] V := ∑ i, e i ⊗ₜ[k] f i

/-- **On `V ⊗ V` the invariant tensor acts by `−2c (P − s Q)`.** -/
theorem formRep_t : Rep.pairAction (formRep H c) (formRep H c) (formData H c).t =
    (-(2 * c)) • ((TensorProduct.comm k V V).toLinearMap -
      s • (TensorProduct.lift B).smulRight (cupVector (k := k) e f)) := by
  have h1 : ∀ a b a' b' : V, Rep.pairAction (formRep H c) (formRep H c)
      (envelopeTensor (wedge H a b ⊗ₜ[k] wedge H a' b')) =
        TensorProduct.map (wedge H a b : Module.End k V) (wedge H a' b' : Module.End k V) :=
    fun a b a' b' => by
      rw [envelopeTensor_tmul, Rep.pairAction_tmul, formRep_ι, formRep_ι]
  refine TensorProduct.ext' fun (x y : V) => ?_
  change Rep.pairAction (formRep H c) (formRep H c) (envelopeTensor (c • formTensor H)) (x ⊗ₜ[k] y) = _
  -- the four terms of a product of two wedges
  let T₁ : ι → ι → V ⊗[k] V := fun i j => (B (e j) x * B (f j) y) • (e i ⊗ₜ[k] f i)
  let T₂ : ι → ι → V ⊗[k] V := fun i j => (B (e j) x * B (f i) y) • (e i ⊗ₜ[k] f j)
  have h2 : ∀ i j, TensorProduct.map (wedge H (e i) (e j) : Module.End k V)
      (wedge H (f i) (f j) : Module.End k V) (x ⊗ₜ[k] y) =
        T₁ i j - s • T₂ i j - s • T₂ j i + T₁ j i := fun i j => by
    rw [TensorProduct.map_tmul, wedge_apply, wedge_apply]
    simp only [T₁, T₂, TensorProduct.sub_tmul, TensorProduct.tmul_sub, ← TensorProduct.smul_tmul',
      TensorProduct.tmul_smul, smul_smul]
    have h : (B (e i) x * B (f i) y) • (e j ⊗ₜ[k] f j) =
        (s * s * (B (e i) x * B (f i) y)) • (e j ⊗ₜ[k] f j) := by rw [H.sq, one_mul]
    rw [h]
    module
  have hT₁ : ∑ i, ∑ j, T₁ i j = (s * B x y) • cupVector e f := by
    have : ∑ j, B (e j) x * B (f j) y = s * B x y := by
      have := congrArg (fun z => B z y) (H.dual_right' x)
      simpa using this
    simp only [T₁, ← Finset.sum_smul, this, cupVector, Finset.smul_sum]
  have hT₂ : ∑ i, ∑ j, T₂ i j = s • (y ⊗ₜ[k] x) := by
    have : y ⊗ₜ[k] (s • x) = (∑ i, B (f i) y • e i) ⊗ₜ[k] (∑ j, B (e j) x • f j) := by
      rw [H.dual, H.dual_right']
    rw [← TensorProduct.tmul_smul, this, TensorProduct.sum_tmul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [TensorProduct.tmul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [TensorProduct.smul_tmul_smul, mul_comm]
  have h3 : Rep.pairAction (formRep H c) (formRep H c) (envelopeTensor (formTensor H)) (x ⊗ₜ[k] y) =
      ∑ i, ∑ j, (T₁ i j - s • T₂ i j - s • T₂ j i + T₁ j i) := by
    simp only [formTensor, map_sum, LinearMap.sum_apply, h1]
    refine Finset.sum_congr rfl fun i _ => ?_
    exact (LinearMap.sum_apply (M := V ⊗[k] V) (M₂ := V ⊗[k] V) _ _ _).trans
      (Finset.sum_congr rfl fun j _ => h2 i j)
  rw [map_smul, map_smul, LinearMap.smul_apply, h3]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.smul_sum]
  rw [Finset.sum_comm (f := fun i j => T₂ j i), Finset.sum_comm (f := fun i j => T₁ j i), hT₁, hT₂,
    smul_smul s s, H.sq]
  change _ = (-(2 * c)) • ((y ⊗ₜ[k] x : V ⊗[k] V) - s • (B x y • cupVector (k := k) e f))
  module

end Rep

end QOU.BraidsAndKnots.HAdicDrinfeld
