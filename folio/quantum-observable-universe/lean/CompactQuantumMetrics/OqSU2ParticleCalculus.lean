/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.FluidDynamics.q_ns_spin_chain
import QOU.Core.QKostantSquare
import CompactQuantumMetrics.OqSU2Hopf
import MathlibExt.DualQuasiBialgebra.ComoduleAlgebra

/-!
# Every comodule of `O_q(SU(2))` carries the calculus and the third relation

`V` is a right comodule of `O_q(SU(2))`. A functional `φ` acts on it by `v ↦ v₀ φ(v₁)`.
`k` is the action of the character `(q⁻¹, 0, 0, q)`, `e` and `f` are twice the actions of the
functionals dual to `β` and `γ`, and `d` satisfies `(q - q⁻¹) d = 1 - k`.

* `act_mul`: the composite of two actions is the action of the product of the functionals.
* `act_eq_of_field`: an identity of left-invariant fields is an identity on every comodule.
* `isCoaction_of`: the comodules of the paper's category are of this kind.
* `comodule_calculus`: `d, e, f` obey both laws of the calculus and the third relation.
* `oq_su2_particle_calculus`: the statement of the paper.

LaTeX label: `prop:oq-su2-particle-calculus`.
-/

set_option autoImplicit false

open TensorProduct QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.SpinChain QOU.Core.QKostantSquare

namespace QOU.QuantumGroup.OqSU2ParticleCalculus

section Defs
variable {R : Type*} [CommRing R] (q : Rˣ) {V : Type*} [AddCommGroup V] [Module R V]

local notation "A" => OqSU2 R q
local notation "p" => (((q⁻¹ : Rˣ) : R))

/-- `v ↦ v₀ φ(v₁)`. -/
noncomputable def act (ρ : V →ₗ[R] V ⊗[R] A) (φ : A →ₗ[R] R) : Module.End R V :=
  (TensorProduct.rid R V).toLinearMap ∘ₗ LinearMap.lTensor V φ ∘ₗ ρ

/-- The coaction axioms of a right comodule. -/
structure IsCoaction (ρ : V →ₗ[R] V ⊗[R] A) : Prop where
  coassoc : ∀ v, TensorProduct.assoc R V A A (TensorProduct.map ρ LinearMap.id (ρ v)) =
    TensorProduct.map LinearMap.id (coprod q).toLinearMap (ρ v)
  counit : ∀ v, TensorProduct.rid R V (TensorProduct.map LinearMap.id (counit q).toLinearMap (ρ v)) = v

/-- The functionals of `k`, `X₊` and `X₋`. -/
noncomputable abbrev kF : A →ₗ[R] R := (diagCharAlgHom q q⁻¹).toLinearMap

/-- The weight operator of the particle. -/
noncomputable def k (ρ : V →ₗ[R] V ⊗[R] A) : Module.End R V := act q ρ (kF q)
/-- Raising. -/
noncomputable def xp (ρ : V →ₗ[R] V ⊗[R] A) : Module.End R V := act q ρ (triFun q 0 1 0)
/-- Lowering. -/
noncomputable def xm (ρ : V →ₗ[R] V ⊗[R] A) : Module.End R V := act q ρ (triFun q 0 0 1)

end Defs

variable {R : Type*} [CommRing R] {q : Rˣ} {V : Type*} [AddCommGroup V] [Module R V]

local notation "A" => OqSU2 R q
local notation "p" => (((q⁻¹ : Rˣ) : R))

theorem act_counit {ρ : V →ₗ[R] V ⊗[R] A} (h : IsCoaction q ρ) : act q ρ (counit q).toLinearMap = 1 :=
  LinearMap.ext h.counit

/-- Composites of actions come from the left-invariant fields. -/
theorem act_mul {ρ : V →ₗ[R] V ⊗[R] A} (h : IsCoaction q ρ) (φ ψ : A →ₗ[R] R) :
    act q ρ φ * act q ρ ψ = act q ρ (φ ∘ₗ leftInvOp q ψ) := by
  have h1 : ∀ t : V ⊗[R] A, act q ρ φ (TensorProduct.rid R V (LinearMap.lTensor V ψ t)) =
      TensorProduct.rid R V (LinearMap.lTensor V (φ ∘ₗ conv q ψ)
        (TensorProduct.assoc R V A A (TensorProduct.map ρ LinearMap.id t))) := by
    intro t
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul v a =>
      simp only [LinearMap.lTensor_tmul, TensorProduct.rid_tmul, map_smul, act,
        LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.map_tmul, LinearMap.id_apply]
      induction ρ v with
      | zero => simp
      | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, smul_add, hx, hy]
      | tmul w b => simp [smul_smul]
  refine LinearMap.ext fun v => ?_
  refine (h1 (ρ v)).trans ?_
  rw [h.coassoc]
  change _ = TensorProduct.rid R V (LinearMap.lTensor V (φ ∘ₗ leftInvOp q ψ) (ρ v))
  congr 1
  induction ρ v with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul w b => simp [leftInvOp]

/-- The counit of a left-invariant field is its functional. -/
theorem counit_field (φ : A →ₗ[R] R) : (counit q).toLinearMap ∘ₗ leftInvOp q φ = φ := by
  have h1 : ∀ t : A ⊗[R] A, counit q (conv q φ t) =
      φ (TensorProduct.lid R A (TensorProduct.map (counit q).toLinearMap LinearMap.id t)) := by
    intro t
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => simp [mul_comm]
  refine LinearMap.ext fun x => (h1 (coprod q x)).trans ?_
  have h2 : leftTrans q (counit q) = AlgHom.id R A := by
    rw [leftTrans_diagChar]; apply algHom_ext <;> simp [torusScaleAlgHom]
  exact congrArg φ (AlgHom.congr_fun h2 x)


theorem field_k (x : A) : leftInvOp q (kF q) x = torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ x := by
  rw [← rightTrans_diagChar, rightTrans_apply]; rfl

theorem act_two {ρ : V →ₗ[R] V ⊗[R] A} (h : IsCoaction q ρ) (φ ψ : A →ₗ[R] R) : act q ρ φ * act q ρ ψ =
    act q ρ ((counit q).toLinearMap ∘ₗ leftInvOp q φ ∘ₗ leftInvOp q ψ) := by
  rw [act_mul h, ← LinearMap.comp_assoc, counit_field]

theorem act_add {ρ : V →ₗ[R] V ⊗[R] A} (φ ψ : A →ₗ[R] R) : act q ρ (φ + ψ) = act q ρ φ + act q ρ ψ := by
  ext v; simp [act, LinearMap.lTensor_add]
theorem act_smul {ρ : V →ₗ[R] V ⊗[R] A} (c : R) (φ : A →ₗ[R] R) : act q ρ (c • φ) = c • act q ρ φ := by
  ext v; simp [act, LinearMap.lTensor_smul]
theorem act_sub {ρ : V →ₗ[R] V ⊗[R] A} (φ ψ : A →ₗ[R] R) : act q ρ (φ - ψ) = act q ρ φ - act q ρ ψ := by
  ext v; simp [act, LinearMap.lTensor_sub]


theorem k_xp {ρ : V →ₗ[R] V ⊗[R] A} (h : IsCoaction q ρ) : k q ρ * xp q ρ = (p ^ 2) • (xp q ρ * k q ρ) := by
  rw [k, xp, act_two h, act_two h, ← act_smul]
  congr 1; ext x
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, field_k]
  exact (congrArg (counit q) (tw_fieldPlus q x)).trans (by rw [map_smul, pow_two]; rfl)

theorem k_xm {ρ : V →ₗ[R] V ⊗[R] A} (h : IsCoaction q ρ) : k q ρ * xm q ρ = ((q : R) ^ 2) • (xm q ρ * k q ρ) := by
  rw [k, xm, act_two h, act_two h, ← act_smul]
  congr 1; ext x
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, field_k]
  exact (congrArg (counit q) (tw_fieldMinus q x)).trans (by rw [map_smul, pow_two]; rfl)

/-- The commutation relation of the fields, on every comodule. -/
theorem comm {ρ : V →ₗ[R] V ⊗[R] A} (h : IsCoaction q ρ) :
    (1 - p * p) • (xp q ρ * xm q ρ - ((q : R) * q) • (xm q ρ * xp q ρ)) = 1 - k q ρ * k q ρ := by
  rw [k, xp, xm, act_two h, act_two h, act_two h, ← act_counit h, ← act_smul, ← act_sub,
    ← act_smul, ← act_sub]
  congr 1; ext x
  have := congrArg (counit q) (comm_rel q x)
  rw [commD_apply, map_smul, map_sub, map_sub, map_smul] at this
  simpa only [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.sub_apply, field_k] using this

/-- **Every comodule carries the calculus and the third relation.** -/
theorem comodule_calculus
    {ρ : V →ₗ[R] V ⊗[R] A} (h : IsCoaction q ρ)
    (cancel : ∀ x : Module.End R V, ((q : R) - p) • x = 0 → x = 0)
    {d : Module.End R V} (hd : ((q : R) - p) • d = 1 - k q ρ) :
    weight (q : R) p d = k q ρ ∧
    d * ((2 : R) • xp q ρ) = p • ((2 : R) • xp q ρ) + (p ^ 2) • (((2 : R) • xp q ρ) * d) ∧
    ((2 : R) • xm q ρ) * d = p • ((2 : R) • xm q ρ) + (p ^ 2) • (d * ((2 : R) • xm q ρ)) ∧
    ThirdLaw (q : R) p d ((2 : R) • xp q ρ) ((2 : R) • xm q ρ) := by
  have hqq : (q : R) * p = 1 := by simp
  have hw : weight (q : R) p d = k q ρ := by rw [weight, hd]; abel
  have h1 := k_xp h
  have h2 : xm q ρ * k q ρ = (p ^ 2) • (k q ρ * xm q ρ) := by
    rw [k_xm h, smul_smul, ← mul_pow, mul_comm, hqq, one_pow, one_smul]
  have c := comm h
  refine ⟨hw, ?_, ?_, ?_⟩
  · refine sub_eq_zero.1 (cancel _ ?_)
    rw [smul_sub, smul_add, ← smul_mul_assoc, hd, smul_comm _ (p ^ 2), ← mul_smul_comm, hd]
    simp only [sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, h1]
    match_scalars
    · linear_combination (-2 : R) * hqq
    · ring
  · refine sub_eq_zero.1 (cancel _ ?_)
    rw [smul_sub, smul_add, ← mul_smul_comm, hd, smul_comm _ (p ^ 2), ← smul_mul_assoc, hd]
    simp only [sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, h2]
    match_scalars
    · linear_combination (-2 : R) * hqq
    · ring
  · rw [ThirdLaw, hw]
    refine sub_eq_zero.1 (cancel _ ?_)
    have h4 : ((q : R) - p) • (4 : R) • (d * (1 + k q ρ)) = (4 : R) • (1 - k q ρ * k q ρ) := by
      rw [smul_comm, ← smul_mul_assoc, hd]; congr 1; noncomm_ring
    rw [smul_sub, h4, ← c]
    simp only [smul_mul_assoc, mul_smul_comm]
    match_scalars
    · linear_combination (4 : R) * hqq
    · linear_combination (-4 * ((q : R) * p)) * hqq

/-- A comodule in the sense of the paper's category of comodules satisfies the axioms above. -/
theorem isCoaction_of (X : DualQuasiBialgebra.Coaction R (OqSU2 R q) V) : IsCoaction q X.ρ :=
  ⟨X.coassoc, X.rid_counit⟩

/-- **The calculus on every comodule.** `φp`, `φm` are the functionals with the values
`(0, 1, 0, 0)` and `(0, 0, 1, 0)` on the generators and the product rule twisted by the
character `(q⁻¹, 0, 0, q)`. -/
theorem oq_su2_particle_calculus (X : DualQuasiBialgebra.Coaction R (OqSU2 R q) V)
    (cancel : ∀ x : Module.End R V, ((q : R) - p) • x = 0 → x = 0)
    {φp φm : A →ₗ[R] R}
    (hp : ∀ x y, φp (x * y) = φp x * diagCharAlgHom q q⁻¹ y + counit q x * φp y)
    (hm : ∀ x y, φm (x * y) = φm x * diagCharAlgHom q q⁻¹ y + counit q x * φm y)
    (vp : φp (α q) = 0 ∧ φp (β q) = 1 ∧ φp (γ q) = 0)
    (vm : φm (α q) = 0 ∧ φm (β q) = 0 ∧ φm (γ q) = 1)
    {d : Module.End R V} (hd : ((q : R) - p) • d = 1 - k q X.ρ) :
    weight (q : R) p d = k q X.ρ ∧
    d * ((2 : R) • act q X.ρ φp) =
      p • ((2 : R) • act q X.ρ φp) + (p ^ 2) • (((2 : R) • act q X.ρ φp) * d) ∧
    ((2 : R) • act q X.ρ φm) * d =
      p • ((2 : R) • act q X.ρ φm) + (p ^ 2) • (d * ((2 : R) • act q X.ρ φm)) ∧
    ThirdLaw (q : R) p d ((2 : R) • act q X.ρ φp) ((2 : R) • act q X.ρ φm) := by
  rw [twistedDeriv_eq_triFun q φp hp, twistedDeriv_eq_triFun q φm hm, vp.1, vp.2.1, vp.2.2,
    vm.1, vm.2.1, vm.2.2]
  exact comodule_calculus (isCoaction_of X) cancel hd

end QOU.QuantumGroup.OqSU2ParticleCalculus
