import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalWeyl
import BraidKnotOctonion.GlWeights
import MathlibExt.FormalExtension
import MathlibExt.IdempotentRank

/-!
# The quantum Weyl group action is the formal monodromy of the Casimir connection of `𝔰𝔩_{m+1}`

Let `𝔤𝔩_{m+1}` act on a finite-dimensional complex vector space `V`, by operators `x_{ab}`. The formal monodromy of the Casimir connection

  `d − h Σ_{a ≠ b} (x_{ab} x_{ba} + x_{ba} x_{ab}) d(z_a − z_b) / (z_a − z_b)`

is a representation of the braid group `B_{m+1}` on `V⟦h⟧ = ℂ⟦h⟧ ⊗ V`. Let `W` be a module of `U_q(𝔰𝔩_{m+1})`, `q = e^{4πih}`, free of finite rank over `ℂ⟦h⟧`, with the same weight
multiplicities as `V`.

**`casimir_quantumWeyl`**: one isomorphism `V⟦h⟧ ≅ W` of `ℂ⟦h⟧`-modules carries the monodromy of `σ_j` to Lusztig's operator `T_j`, for all `j`.

**`casimir_quantumWeyl_braid`**: so the operators `T_j` give a representation of `B_{m+1}` on `W`, the quantum Weyl group action, and it is isomorphic to the formal monodromy.

*Proof.* `V` is a weight module (`exists_qwt`), so `V` and `W` have the same rank. In coordinates this is `formal_weyl`. ∎

The sum in the connection runs over ordered pairs, so `h` is half of the variable for which the sum runs over positive roots, and `q = e^{2πi(2h)}`.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `casimir_quantumWeyl`
-/

set_option autoImplicit false

open scoped TensorProduct

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open GenericSolution PowerSeries

variable {m : ℕ}

section Rep

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

/-- **The formal monodromy representation of the Casimir connection** of a finite-dimensional module. -/
noncomputable def casimirFormal {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
    (hx : GLRelations x) : BraidGroup m →* ((Module.End ℂ V)⟦X⟧)ˣ := casimirFormalRep hx

theorem coeff_casimirFormal {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
    (hx : GLRelations x) (j : Fin m) (n : ℕ) : coeff n (casimirFormal hx (σ j) : (Module.End ℂ V)⟦X⟧) = casimirCoeff hx j n := rfl

end Rep

theorem casimirCoeff_coord {V ι : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [Fintype ι] [DecidableEq ι] (b : Module.Basis ι ℂ V)
    {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} (hx : GLRelations x) (hx' : GLRelations fun a c => coordV b (x a c)) (j : Fin m) (n : ℕ) :
    casimirCoeff hx' j n = coordV b (casimirCoeff hx j n) := by
  have hb : ∀ (T : Module.End ℂ V) v, coordV b T (b.equivFun v) = b.equivFun (T v) := fun T v => by
    change b.equivFun (T (b.equivFun.symm (b.equivFun v))) = _
    rw [LinearEquiv.symm_apply_apply]
  have h1 := casimirCoeff_natural hx hx' (L := b.equivFun.toLinearMap) (fun a c _ => LinearMap.ext fun v => (hb _ v).symm) j n
  refine LinearMap.ext fun w => ?_
  have h2 := LinearMap.congr_fun h1 (b.equivFun.symm w)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at h2
  exact h2.symm

variable {V W : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ⟦X⟧ W] [Module.Free ℂ⟦X⟧ W] [Module.Finite ℂ⟦X⟧ W]
  {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem finrank_eq_of_weights (hx : GLRelations x) (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W))
    (hwt : ∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) : Module.finrank ℂ⟦X⟧ W = Module.finrank ℂ V := by
  haveI : CharZero ℂ⟦X⟧ := charZero_of_injective_algebraMap (algebraMap ℂ ℂ⟦X⟧).injective
  obtain ⟨ρ, -, -, hP⟩ := exists_qwt hx
  have h1 : ∑ μ ∈ ρ.S ∪ σ'.S, ρ.P μ = 1 := by
    rw [← ρ.P_sum]; exact (Finset.sum_subset Finset.subset_union_left fun μ _ h => ρ.P_eq_zero h).symm
  have h2 : ∑ μ ∈ ρ.S ∪ σ'.S, σ'.P μ = 1 := by
    rw [← σ'.P_sum]; exact (Finset.sum_subset Finset.subset_union_right fun μ _ h => σ'.P_eq_zero h).symm
  rw [finrank_eq_sum _ _ (fun μ => by rw [σ'.P_mul, if_pos rfl]) h2, finrank_eq_sum _ _ (fun μ => by rw [ρ.P_mul, if_pos rfl]) h1]
  exact Finset.sum_congr rfl fun μ _ => by rw [hP, hwt]

theorem casimir_quantumWeyl (hx : GLRelations x) (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W))
    (hwt : ∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, ∀ (j : Fin m) z, U (formalAct (casimirFormal hx (σ j) : (Module.End ℂ V)⟦X⟧) z) = σ'.lusztigT N j (U z) := by
  let b := Module.finBasis ℂ V
  let c : Module.Basis (Fin (Module.finrank ℂ V)) ℂ⟦X⟧ W := Module.finBasisOfFinrankEq ℂ⟦X⟧ W (finrank_eq_of_weights hx σ' hwt)
  let e : Module.End ℂ⟦X⟧ W ≃ₐ[ℂ⟦X⟧] Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧) := c.equivFun.algConj ℂ⟦X⟧
  have hx' := relations_map (coordV b : Module.End ℂ V →+* Module.End ℂ (Fin (Module.finrank ℂ V) → ℂ)) hx
  obtain ⟨ρ, hE, hF, hP⟩ := exists_qwt hx'
  let τ : QWt _ (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧)) := σ'.map (RingHom.id ℂ⟦X⟧) (e : Module.End ℂ⟦X⟧ W →+* Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧)) (fun a T => map_smul e a T)
  have hq : Units.map (RingHom.id ℂ⟦X⟧).toMonoidHom qO = qO := Units.ext rfl
  obtain ⟨e1, -, e3⟩ := cast_fields hq τ
  have hws : ∀ μ, weightSpace (fun a c => coordV b (x a c)) μ = (weightSpace x μ).map b.equivFun.toLinearMap := fun μ => by
    refine Submodule.ext fun v => ?_
    rw [Submodule.mem_map_equiv, mem_weightSpace, mem_weightSpace]
    refine forall_congr' fun i => ?_
    rw [← b.equivFun.injective.eq_iff, map_smul, LinearEquiv.apply_symm_apply,
      show cartanH (fun a c => coordV b (x a c)) i = coordV b (cartanH x i) from (map_sub (coordV b) _ _).symm]
    rfl
  obtain ⟨U, hU⟩ := formal_weyl (N := N) hx' ρ hE hF (hq ▸ τ) (fun μ => by
    rw [hP, e3]
    refine (congrArg (fun S : Submodule ℂ (Fin (Module.finrank ℂ V) → ℂ) => Module.finrank ℂ S) (hws μ)).trans ?_
    rw [LinearEquiv.finrank_map_eq, hwt]
    exact (finrank_reduction c constantCoeff (by rw [σ'.P_mul, if_pos rfl])).symm) (fun j => by
      rw [e1]
      change e (σ'.E j) ^ N = 0
      rw [← map_pow, hN, map_zero])
  have hT : ∀ j, (hq ▸ τ : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧))).lusztigT N j = e (σ'.lusztigT N j) := fun j => by
    exact (cast_lusztigT hq τ N j).trans (map_lusztigT (RingHom.id ℂ⟦X⟧) (e : Module.End ℂ⟦X⟧ W →+* Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧)) _ σ' N j qO_fact).symm
  let u : (Fin (Module.finrank ℂ V) → ℂ⟦X⟧) ≃ₗ[ℂ⟦X⟧] (Fin (Module.finrank ℂ V) → ℂ⟦X⟧) := LinearEquiv.ofBijective U.1 ((Module.End.isUnit_iff _).1 U.isUnit)
  let U' : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W := ((coordT b).trans u).trans c.equivFun.symm
  have a1 : ∀ z, c.equivFun (U' z) = U.1 (coordT b z) := fun z => c.equivFun.apply_symm_apply _
  have a2 : ∀ (T : Module.End ℂ⟦X⟧ W) w, c.equivFun (T w) = e T (c.equivFun w) := fun T w =>
    congrArg (fun w => c.equivFun (T w)) (c.equivFun.symm_apply_apply w).symm
  refine ⟨U', fun j z => c.equivFun.injective ?_⟩
  rw [a1, a2, a1, ← hT, formalAct, coordT_actB]
  refine Eq.trans ?_ (LinearMap.congr_fun (hU j) (coordT b z))
  refine congrArg (fun f => U.1 (expand f (coordT b z))) (funext fun n => ?_)
  rw [coeff_casimirFormal]; exact (casimirCoeff_coord b hx hx' j n).symm

/-- **The quantum Weyl group action is the formal monodromy of the Casimir connection.** -/
theorem casimir_quantumWeyl_braid (hx : GLRelations x) (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W))
    (hwt : ∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ τ : BraidGroup m →* (Module.End ℂ⟦X⟧ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ⟦X⟧ W) = σ'.lusztigT N j) ∧
      ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, ∀ (g : BraidGroup m) z, U (formalAct (casimirFormal hx g : (Module.End ℂ V)⟦X⟧) z) = (τ g : Module.End ℂ⟦X⟧ W) (U z) := by
  obtain ⟨U, hU⟩ := casimir_quantumWeyl hx σ' hwt hN
  let f : (Module.End ℂ V)⟦X⟧ →+* Module.End ℂ⟦X⟧ W := (U.algConj ℂ⟦X⟧ : Module.End ℂ⟦X⟧ (ℂ⟦X⟧ ⊗[ℂ] V) →+* Module.End ℂ⟦X⟧ W).comp formalAct
  have hf : ∀ p z, f p (U z) = U (formalAct p z) := fun p z => by
    change U (formalAct p (U.symm (U z))) = _
    rw [LinearEquiv.symm_apply_apply]
  refine ⟨(Units.map f.toMonoidHom).comp (casimirFormal hx), fun j => LinearMap.ext fun w => ?_, U, fun g z => (hf _ z).symm⟩
  obtain ⟨z, rfl⟩ := U.surjective w
  exact (hf _ z).trans (hU j z)

end KZHolonomy
