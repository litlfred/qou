import BraidKnotOctonion.BMWChevalley
import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.LinearAlgebra.Basis.Submodule

/-!
# The Casimir of the Lie algebra of a form, from any basis

Let `d_i = ±1` with `d_i d_{i'} = η` for all `i`. `formLie d` is the Lie algebra of the operators
`X` on `K^N` with `β(X u, v) + β(u, X v) = 0`, where `β = capT d` is the form `e_a ⊗ e_{a'} ↦
d_a⁻¹`. It is `so(N)` for `η = 1` and `sp(N)` for `η = -1`.

* `casimir_eq`: if the `X_a` span `formLie d`, the `Y_a` lie in it and `tr(X_a Y_b) = δ_ab`, then
  `Σ_a X_a ⊗ Y_a = ½ (P - η K)`, with `P` the flip and `K = capCup (cupT d) (capT d)`.
* `exists_traceDual`: every finite basis of `formLie d` has such a trace-dual family.

## Proof

`Z† e_k = Σ_l d_l d_k⁻¹ (Z e_{l'})_{k'} e_l` is the adjoint of `Z` for `β`. Then `Z ↦ ½(Z - Z†)`
maps onto `formLie d` and preserves the traces `tr(Y Z)`, `Y ∈ formLie d`. So
`Σ_a tr(Y_a Z) X_a = ½ (Z - Z†)`, and `Z = E_yx` gives the coefficients of the Casimir.

## Base ring (§7c)

Any commutative ring in which `2` is invertible (`i2` is its inverse).
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

-- Lean v4.35 port: the commutator Lie structure is no longer a global instance.
attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open TensorProduct PairExtension RMatrixBraid Equiv

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

/-- The Lie algebra of the form `β`: `β(X u, v) + β(u, X v) = 0`. -/
def lieOfForm {V : Type*} [AddCommGroup V] [Module K V] (β : V ⊗[K] V →ₗ[K] K) :
    LieSubalgebra K (Module.End K V) where
  carrier := {X | ∀ u v, β (X u ⊗ₜ v) + β (u ⊗ₜ X v) = 0}
  add_mem' {X Y} hX hY u v := by
    rw [LinearMap.add_apply, LinearMap.add_apply, add_tmul, tmul_add, map_add, map_add]
    linear_combination hX u v + hY u v
  zero_mem' u v := by
    rw [LinearMap.zero_apply, LinearMap.zero_apply, zero_tmul, tmul_zero, map_zero, add_zero]
  smul_mem' c X hX u v := by
    rw [LinearMap.smul_apply, LinearMap.smul_apply, ← smul_tmul', tmul_smul, map_smul, map_smul,
      ← smul_add, hX, smul_zero]
  lie_mem' {X Y} hX hY u v := by
    rw [Ring.lie_def, LinearMap.sub_apply, LinearMap.sub_apply, sub_tmul, tmul_sub, map_sub,
      map_sub]
    simp only [Module.End.mul_apply]
    linear_combination hX (Y u) v - hY (X u) v + hX u (Y v) - hY u (X v)

/-- `so(N)` or `sp(N)`: the Lie algebra of the form `capT d`. -/
noncomputable abbrev formLie (d : Fin N → Kˣ) : LieSubalgebra K (Module.End K (Fin N → K)) :=
  lieOfForm (capT d)

lemma capT_e_right (d : Fin N → Kˣ) (v : Fin N → K) (b : Fin N) :
    capT d (v ⊗ₜ e b) = ((d b.rev)⁻¹ : Kˣ) * v b.rev := by
  have h : capT d ∘ₗ (TensorProduct.mk K (Fin N → K) (Fin N → K)).flip (e b) =
      (((d b.rev)⁻¹ : Kˣ) : K) • LinearMap.proj b.rev :=
    (Pi.basisFun K (Fin N)).ext fun k => by
      change capT d (e k ⊗ₜ e b) = (((d b.rev)⁻¹ : Kˣ) : K) * (e k : Fin N → K) b.rev
      rw [capT_apply, e_apply]
      by_cases hk : b = k.rev
      · rw [if_pos hk, if_pos (by rw [hk, Fin.rev_rev]), mul_one, hk, Fin.rev_rev]
      · rw [if_neg hk, if_neg fun h => hk (by rw [← h, Fin.rev_rev]), mul_zero]
  exact LinearMap.congr_fun h v

lemma capT_e_left (d : Fin N → Kˣ) (v : Fin N → K) (a : Fin N) :
    capT d (e a ⊗ₜ v) = ((d a)⁻¹ : Kˣ) * v a.rev := by
  have h : capT d ∘ₗ TensorProduct.mk K (Fin N → K) (Fin N → K) (e a) =
      (((d a)⁻¹ : Kˣ) : K) • LinearMap.proj a.rev :=
    (Pi.basisFun K (Fin N)).ext fun k => by
      change capT d (e a ⊗ₜ e k) = (((d a)⁻¹ : Kˣ) : K) * (e k : Fin N → K) a.rev
      rw [capT_apply, e_apply]
      by_cases hk : k = a.rev
      · rw [if_pos hk, if_pos hk.symm, mul_one]
      · rw [if_neg hk, if_neg (Ne.symm hk), mul_zero]
  exact LinearMap.congr_fun h v

/-- Membership on basis vectors. -/
lemma mem_formLie {d : Fin N → Kˣ} {X : Module.End K (Fin N → K)} : X ∈ formLie d ↔
    ∀ a b, (((d b.rev)⁻¹ : Kˣ) : K) * X (e a) b.rev + ((d a)⁻¹ : Kˣ) * X (e b) a.rev = 0 := by
  refine ⟨fun h a b => ?_, fun h u v => ?_⟩
  · have := h (e a) (e b)
    rwa [capT_e_right, capT_e_left] at this
  · let f := capT d ∘ₗ TensorProduct.map X LinearMap.id + capT d ∘ₗ TensorProduct.map LinearMap.id X
    have hf : f = 0 := tensor_ext fun a b => by
      change capT d (X (e a) ⊗ₜ e b) + capT d (e a ⊗ₜ X (e b)) = 0
      rw [capT_e_right, capT_e_left, h]
    exact LinearMap.congr_fun hf (u ⊗ₜ v)

/-- The adjoint for the form `capT d`. -/
noncomputable def formAdj (d : Fin N → Kˣ) :
    Module.End K (Fin N → K) →ₗ[K] Module.End K (Fin N → K) where
  toFun Z := (Pi.basisFun K (Fin N)).constr K fun k =>
    fun l => ((d l * (d k)⁻¹ : Kˣ) : K) * Z (e l.rev) k.rev
  map_add' Y Z := end_ext fun k => by
    rw [LinearMap.add_apply, Module.Basis.constr_basis, Module.Basis.constr_basis,
      Module.Basis.constr_basis]
    exact funext fun l => mul_add _ _ _
  map_smul' c Z := end_ext fun k => by
    rw [LinearMap.smul_apply, Module.Basis.constr_basis, Module.Basis.constr_basis]
    exact funext fun l => mul_left_comm (_ : K) c (Z (e l.rev) k.rev)

lemma formAdj_apply (d : Fin N → Kˣ) (Z : Module.End K (Fin N → K)) (k l : Fin N) :
    formAdj d Z (e k) l = ((d l * (d k)⁻¹ : Kˣ) : K) * Z (e l.rev) k.rev :=
  congrFun (Module.Basis.constr_basis (Pi.basisFun K (Fin N)) K _ k) l

lemma formAdj_unitOp (d : Fin N → Kˣ) (y x : Fin N) : formAdj d (unitOp y x) =
    ((d x.rev * (d y.rev)⁻¹ : Kˣ) : K) • unitOp x.rev y.rev :=
  end_ext fun k => funext fun l => by
    rw [formAdj_apply, LinearMap.smul_apply, unitOp_e, unitOp_e, Pi.smul_apply, smul_eq_mul]
    by_cases h1 : l = x.rev <;> by_cases h2 : k = y.rev
    · rw [if_pos (by rw [h1, Fin.rev_rev]), if_pos h2, e_apply, e_apply, if_pos h1,
        if_pos (by rw [h2, Fin.rev_rev]), h1, h2]
    · rw [if_pos (by rw [h1, Fin.rev_rev]), if_neg h2, e_apply,
        if_neg fun h => h2 (by rw [← h, Fin.rev_rev]), Pi.zero_apply, mul_zero, mul_zero]
    · rw [if_neg fun h => h1 (by rw [← h, Fin.rev_rev]), if_pos h2, e_apply, if_neg h1,
        Pi.zero_apply, mul_zero, mul_zero]
    · rw [if_neg fun h => h1 (by rw [← h, Fin.rev_rev]), if_neg h2, Pi.zero_apply, Pi.zero_apply,
        mul_zero, mul_zero]

lemma trace_unitOp (Y : Module.End K (Fin N → K)) (y x : Fin N) :
    LinearMap.trace K _ (Y * unitOp y x) = Y (e y) x := by
  have h : Y * unitOp y x = (LinearMap.proj x).smulRight (Y (e y)) :=
    LinearMap.ext fun v => map_smul Y (v x) (e y)
  rw [h, LinearMap.trace_smulRight]; rfl

lemma eq_sum_unitOp (Z : Module.End K (Fin N → K)) : Z = ∑ x, ∑ y, Z (e x) y • unitOp y x := by
  refine end_ext fun k => ?_
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, unitOp_e]
  rw [Finset.sum_eq_single k]
  · simp only [if_true]
    exact ((Pi.basisFun K (Fin N)).sum_repr (Z (e k))).symm
  · intro x _ hx
    simp only [if_neg hx.symm, smul_zero, Finset.sum_const_zero]
  · exact fun h => absurd (Finset.mem_univ _) h

section Signs

variable {d : Fin N → Kˣ} {η : Kˣ} (h1 : ∀ i, d i * d i = 1) (hη : ∀ i, d i * d i.rev = η)
include h1

lemma formAdj_of_mem {X : Module.End K (Fin N → K)} (hX : X ∈ formLie d) : formAdj d X = -X :=
  end_ext fun k => funext fun l => by
    have h := mem_formLie.1 hX k l.rev
    have i (i : Fin N) : (d i)⁻¹ = d i := inv_eq_of_mul_eq_one_left (h1 i)
    rw [Fin.rev_rev, i, i] at h
    have hl : (d l : K) * d l = 1 := by rw [← Units.val_mul, h1, Units.val_one]
    rw [formAdj_apply, LinearMap.neg_apply, Pi.neg_apply, i, Units.val_mul]
    linear_combination (d l : K) * h - X (e k) l * hl

include hη

lemma ratio_rev (x y : Fin N) : d x.rev * (d y.rev)⁻¹ = d x * (d y)⁻¹ := by
  have h (i) : d i.rev = η * d i := by rw [← hη i, mul_right_comm, h1, one_mul]
  rw [h, h, mul_inv, mul_mul_mul_comm, mul_inv_cancel, one_mul]

/-- Elements of `formLie d` are trace-orthogonal to `Z + Z†`. -/
lemma trace_mul_formAdj {Y : Module.End K (Fin N → K)} (hY : Y ∈ formLie d)
    (Z : Module.End K (Fin N → K)) :
    LinearMap.trace K _ (Y * formAdj d Z) = -LinearMap.trace K _ (Y * Z) := by
  let f := LinearMap.trace K _ ∘ₗ LinearMap.mulLeft K Y ∘ₗ formAdj d
  let g := -(LinearMap.trace K _ ∘ₗ LinearMap.mulLeft K Y)
  suffices h : ∀ y x, f (unitOp y x) = g (unitOp y x) by
    change f Z = g Z
    rw [eq_sum_unitOp Z]
    simp only [map_sum, map_smul, h]
  intro y x
  change LinearMap.trace K _ (Y * formAdj d (unitOp y x)) =
    -LinearMap.trace K _ (Y * unitOp y x)
  have h := congrFun (LinearMap.congr_fun (formAdj_of_mem h1 hY) (e y)) x
  rw [formAdj_apply, LinearMap.neg_apply, Pi.neg_apply] at h
  rw [formAdj_unitOp, mul_smul_comm, map_smul, trace_unitOp, trace_unitOp, ← h, smul_eq_mul,
    ratio_rev h1 hη]

/-- `½ (Z - Z†)` lies in `formLie d`. -/
lemma sub_formAdj_mem (i2 : K) (Z : Module.End K (Fin N → K)) :
    i2 • (Z - formAdj d Z) ∈ formLie d := by
  refine (formLie d).smul_mem i2 (mem_formLie.2 fun a b => ?_)
  have r1 := ratio_rev h1 hη a b.rev
  rw [Fin.rev_rev] at r1
  rw [LinearMap.sub_apply, LinearMap.sub_apply, Pi.sub_apply, Pi.sub_apply, formAdj_apply,
    formAdj_apply, Fin.rev_rev, Fin.rev_rev]
  have e1 : (((d b.rev)⁻¹ : Kˣ) : K) * ((d b.rev * (d a)⁻¹ : Kˣ) : K) = ((d a)⁻¹ : Kˣ) := by
    rw [← Units.val_mul, inv_mul_cancel_left]
  have e2 : (((d a)⁻¹ : Kˣ) : K) * ((d a.rev * (d b)⁻¹ : Kˣ) : K) = ((d b.rev)⁻¹ : Kˣ) := by
    rw [r1, ← Units.val_mul, inv_mul_cancel_left]
  linear_combination -(Z (e b) a.rev) * e1 - (Z (e a) b.rev) * e2

variable {i2 : K} (h2 : 2 * i2 = 1) {ι : Type*} [Fintype ι] [DecidableEq ι]
  {X Y : ι → Module.End K (Fin N → K)} (hY : ∀ a, Y a ∈ formLie d)
  (hspan : (formLie d).toSubmodule ≤ Submodule.span K (Set.range X))
  (hdual : ∀ a b, LinearMap.trace K _ (X a * Y b) = if a = b then 1 else 0)
include h2 hY hspan hdual

/-- **`Σ_a tr(Y_a Z) X_a = ½ (Z - Z†)`.** -/
theorem sum_trace_smul (Z : Module.End K (Fin N → K)) :
    ∑ a, LinearMap.trace K _ (Y a * Z) • X a = i2 • (Z - formAdj d Z) := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).1
    (hspan (sub_formAdj_mem h1 hη i2 Z))
  have h (a : ι) : LinearMap.trace K _ (Y a * Z) = c a := by
    have h3 : LinearMap.trace K _ (Y a * (i2 • (Z - formAdj d Z))) = c a := by
      rw [← hc, Finset.mul_sum, map_sum]
      simp only [mul_smul_comm, map_smul, LinearMap.trace_mul_comm K (Y a), hdual, smul_eq_mul,
        mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [mul_smul_comm, map_smul, mul_sub, map_sub, trace_mul_formAdj h1 hη (hY a), smul_eq_mul]
      at h3
    linear_combination h3 - LinearMap.trace K _ (Y a * Z) * h2
  simp only [h]
  exact hc

/-- **The Casimir of `so(N)` or `sp(N)` on `V ⊗ V`**, from any spanning family and its trace dual:
`Σ_a X_a ⊗ Y_a = ½ (P - η K)`. -/
theorem casimir_eq : ∑ a, TensorProduct.map (X a) (Y a) =
    i2 • ((TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap -
      (η : K) • capCup (cupT d) (capT d)) := by
  refine tensor_ext fun k y => ?_
  have hu (a : ι) : Y a (e y) = ∑ x, LinearMap.trace K _ (Y a * unitOp y x) • e x := by
    simp only [trace_unitOp]
    exact ((Pi.basisFun K (Fin N)).sum_repr (Y a (e y))).symm
  have h3 (x : Fin N) := LinearMap.congr_fun
    (sum_trace_smul h1 hη h2 hY hspan hdual (unitOp y x)) (e k)
  have hcap : (η : K) • capCup (cupT d) (capT d) (e k ⊗ₜ e y) =
      ∑ x, (if k = y.rev then ((d x.rev * (d y.rev)⁻¹ : Kˣ) : K) else 0) • (e x.rev ⊗ₜ[K] e x) := by
    change (η : K) • (capT d (e k ⊗ₜ e y) • cupT d) = _
    rw [capT_apply, cupT, Finset.smul_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun x _ => ?_
    by_cases hk : k = y.rev
    · rw [if_pos hk, if_pos (by rw [hk, Fin.rev_rev]), smul_smul, smul_smul, hk, ← Units.val_mul,
        ← Units.val_mul]
      congr 2
      rw [← hη x, mul_comm (d x) (d x.rev), mul_right_comm (d x.rev * d x), mul_assoc (d x.rev), h1,
        mul_one]
    · rw [if_neg hk, if_neg fun h => hk (by rw [h, Fin.rev_rev]), zero_smul, smul_zero, zero_smul]
  simp only [LinearMap.sum_apply, map_tmul, LinearMap.smul_apply, LinearMap.sub_apply,
    LinearEquiv.coe_coe, comm_tmul, hu, tmul_sum]
  rw [Finset.sum_comm, hcap]
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.sub_apply, formAdj_unitOp,
    unitOp_e] at h3
  have h4 (x : Fin N) : ∑ a, X a (e k) ⊗ₜ[K] (LinearMap.trace K _ (Y a * unitOp y x) • e x) =
      i2 • ((if k = x then (e y ⊗ₜ[K] e x : (Fin N → K) ⊗[K] (Fin N → K)) else 0) -
        (if k = y.rev then ((d x.rev * (d y.rev)⁻¹ : Kˣ) : K) else 0) • (e x.rev ⊗ₜ[K] e x)) := by
    simp only [← smul_tmul]
    rw [← sum_tmul, h3, ← smul_tmul', sub_tmul, ← smul_tmul']
    split_ifs <;> simp only [zero_tmul, smul_zero, zero_smul]
  simp only [h4]
  rw [← Finset.smul_sum, Finset.sum_sub_distrib, Finset.sum_ite_eq, if_pos (Finset.mem_univ _)]

omit hY hspan hdual in
omit [Fintype ι] in
/-- **Trace-dual families exist**, for every finite basis of the Lie algebra. -/
theorem exists_traceDual [Finite ι] (b : Module.Basis ι K (formLie d)) :
    ∃ Y : ι → Module.End K (Fin N → K), (∀ a, Y a ∈ formLie d) ∧
      ∀ a c, LinearMap.trace K _ ((b a : Module.End K (Fin N → K)) * Y c) =
        if a = c then 1 else 0 := by
  let π (Z : Module.End K (Fin N → K)) : formLie d :=
    ⟨i2 • (Z - formAdj d Z), sub_formAdj_mem h1 hη i2 Z⟩
  let πl : Module.End K (Fin N → K) →ₗ[K] formLie d :=
    { toFun := π
      map_add' := fun Y Z => Subtype.ext (by
        change i2 • (Y + Z - formAdj d (Y + Z)) =
          i2 • (Y - formAdj d Y) + i2 • (Z - formAdj d Z)
        rw [map_add]; module)
      map_smul' := fun c Z => Subtype.ext (by
        change i2 • (c • Z - formAdj d (c • Z)) = c • i2 • (Z - formAdj d Z)
        rw [map_smul]; module) }
  let f (c : ι) (Z : Module.End K (Fin N → K)) : K := b.coord c (π Z)
  let W (c : ι) : Module.End K (Fin N → K) := ∑ x, ∑ y, f c (unitOp y x) • unitOp x y
  refine ⟨fun c => i2 • (W c - formAdj d (W c)), fun c => sub_formAdj_mem h1 hη i2 _, fun a c => ?_⟩
  have ha := (b a).2
  have hπ : π (b a) = b a := Subtype.ext (by
    change i2 • ((b a : Module.End K (Fin N → K)) - formAdj d (b a)) = b a
    rw [formAdj_of_mem h1 ha, sub_neg_eq_add, ← two_smul K, smul_smul, mul_comm, h2, one_smul])
  have ht : LinearMap.trace K _ ((b a : Module.End K (Fin N → K)) *
      (i2 • (W c - formAdj d (W c)))) =
      LinearMap.trace K _ ((b a : Module.End K (Fin N → K)) * W c) := by
    rw [mul_smul_comm, map_smul, mul_sub, map_sub, trace_mul_formAdj h1 hη ha, smul_eq_mul]
    linear_combination LinearMap.trace K _ ((b a : Module.End K (Fin N → K)) * W c) * h2
  have hf : f c (b a) =
      LinearMap.trace K _ ((b a : Module.End K (Fin N → K)) * W c) := by
    have e1 : f c (b a) = (b.coord c ∘ₗ πl) (b a : Module.End K (Fin N → K)) := rfl
    have e2 (y x : Fin N) : (b.coord c ∘ₗ πl) (unitOp y x) = f c (unitOp y x) := rfl
    rw [e1]
    conv_lhs => rw [eq_sum_unitOp (b a : Module.End K (Fin N → K))]
    simp only [map_sum, map_smul, e2, W, Finset.mul_sum, mul_smul_comm, trace_unitOp, smul_eq_mul]
    exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => mul_comm _ _
  rw [ht, ← hf]
  change b.coord c (π (b a)) = _
  rw [hπ, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]

end Signs

end QOU.KohnoBCD.BMWTensor
