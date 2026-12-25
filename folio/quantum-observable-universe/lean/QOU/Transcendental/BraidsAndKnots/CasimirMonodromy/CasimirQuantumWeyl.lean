import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalWeyl
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffCoord
import QOU.BraidsAndKnots.CasimirRest
import BraidKnotOctonion.GlWeightRanks

/-!
# The quantum Weyl group action is the formal monodromy of the Casimir connection of `𝔰𝔩_{m+1}`

Let `𝔤𝔩_{m+1}` act on a finite-dimensional complex vector space `V`, by operators `x_{ab}`. The formal monodromy of the Casimir connection

  `d − h Σ_{a ≠ b} (x_{ab} x_{ba} + x_{ba} x_{ab}) d(z_a − z_b) / (z_a − z_b)`

is a representation of the braid group `B_{m+1}` on `V⟦h⟧ = ℂ⟦h⟧ ⊗ V`. Let `W` be a module of `U_q(𝔰𝔩_{m+1})`, `q = e^{4πih}`, free of finite rank over `ℂ⟦h⟧`, with the same weight
multiplicities as `V`.

**`casimir_quantumWeyl`**: one isomorphism `V⟦h⟧ ≅ W` of `ℂ⟦h⟧`-modules carries the monodromy of `σ_j` to Lusztig's operator `T_j`, for all `j`.

*Proof.* `V` is a weight module (`exists_qwt`), so `V` and `W` have the same rank. In coordinates this is `formal_weyl`. ∎

The sum in the connection runs over ordered pairs, so `h` is half of the variable for which the sum runs over positive roots, and `q = e^{2πi(2h)}`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `casimir_quantumWeyl`
-/

set_option autoImplicit false

open scoped TensorProduct

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open GenericSolution PowerSeries

variable {m : ℕ} {V W : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ⟦X⟧ W] [Module.Free ℂ⟦X⟧ W] [Module.Finite ℂ⟦X⟧ W]
  {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

section Rep

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

/-- **The formal monodromy representation of the Casimir connection** of a finite-dimensional module. -/
noncomputable def casimirFormal {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
    (hx : GLRelations x) : BraidGroup m →* ((Module.End ℂ V)⟦X⟧)ˣ := casimirFormalRep hx

end Rep

theorem casimir_quantumWeyl (hx : GLRelations x) (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W))
    (hwt : ∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, (∀ μ, ∀ v ∈ weightSpace x μ, σ'.P μ (U (1 ⊗ₜ[ℂ] v)) = U (1 ⊗ₜ[ℂ] v)) ∧
      ∀ (j : Fin m) z, U (formalAct (casimirFormal hx (σ j) : (Module.End ℂ V)⟦X⟧) z) = σ'.lusztigT N j (U z) := by
  let b := Module.finBasis ℂ V
  let c : Module.Basis (Fin (Module.finrank ℂ V)) ℂ⟦X⟧ W := Module.finBasisOfFinrankEq ℂ⟦X⟧ W (finrank_eq_of_weights hx σ' hwt)
  let e : Module.End ℂ⟦X⟧ W ≃ₐ[ℂ⟦X⟧] Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧) := c.equivFun.conjAlgEquiv ℂ⟦X⟧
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
  obtain ⟨U, hUP, hU⟩ := formal_weyl (N := N) hx' ρ hE hF (hq ▸ τ) (fun μ => by
    rw [hP, e3]
    refine (congrArg (fun S : Submodule ℂ (Fin (Module.finrank ℂ V) → ℂ) => Module.finrank ℂ S) (hws μ)).trans ?_
    rw [LinearEquiv.finrank_map_eq, hwt]
    exact (finrank_reduction c constantCoeff (by rw [σ'.P_mul, if_pos rfl])).symm) (fun j => by
      rw [e1]
      change e (σ'.E j) ^ N = 0
      rw [← map_pow, hN, map_zero])
  have hT : ∀ j, (hq ▸ τ : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧))).lusztigT N j = e (σ'.lusztigT N j) := fun j => by
    exact (cast_lusztigT hq τ N j).trans (map_lusztigT (RingHom.id ℂ⟦X⟧) (e : Module.End ℂ⟦X⟧ W →+* Module.End ℂ⟦X⟧ (Fin (Module.finrank ℂ V) → ℂ⟦X⟧)) _ σ' N j (isUnit_qfactOf_series qO_const)).symm
  let u : (Fin (Module.finrank ℂ V) → ℂ⟦X⟧) ≃ₗ[ℂ⟦X⟧] (Fin (Module.finrank ℂ V) → ℂ⟦X⟧) := LinearEquiv.ofBijective U.1 ((Module.End.isUnit_iff _).1 U.isUnit)
  let U' : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W := ((coordT b).trans u).trans c.equivFun.symm
  have a1 : ∀ z, c.equivFun (U' z) = U.1 (coordT b z) := fun z => c.equivFun.apply_symm_apply _
  have a2 : ∀ (T : Module.End ℂ⟦X⟧ W) w, c.equivFun (T w) = e T (c.equivFun w) := fun T w =>
    congrArg (fun w => c.equivFun (T w)) (c.equivFun.symm_apply_apply w).symm
  refine ⟨U', fun μ v hv => c.equivFun.injective ?_, fun j z => c.equivFun.injective ?_⟩
  · have h1 : ρ.P μ (b.equivFun v) = b.equivFun v := ρ.mem_range_P.1 (by rw [hP]; exact (hws μ).ge ⟨v, hv, rfl⟩)
    have h2 : mapEnd (PowerSeries.C (R := ℂ)) (ρ.P μ) (coordT b (1 ⊗ₜ[ℂ] v)) = coordT b (1 ⊗ₜ[ℂ] v) := by
      have h3 : coordT b (1 ⊗ₜ[ℂ] v) = fun i => PowerSeries.C (R := ℂ) (b.equivFun v i) := funext fun i => by
        simp [coordT, Algebra.smul_def]
      rw [h3, mapEnd_apply, h1]
    have h4 := LinearMap.congr_fun (hUP μ) (coordT b (1 ⊗ₜ[ℂ] v))
    rw [e3] at h4
    rw [a2, a1]
    refine Eq.trans h4.symm (congrArg U.1 h2)
  rw [a1, a2, a1, ← hT, formalAct, coordT_actB]
  refine Eq.trans ?_ (LinearMap.congr_fun (hU j) (coordT b z))
  refine congrArg (fun f => U.1 (expand f (coordT b z))) (funext fun n => ?_)
  exact (casimirCoeff_coord b hx hx' j n).symm

end KZHolonomy
