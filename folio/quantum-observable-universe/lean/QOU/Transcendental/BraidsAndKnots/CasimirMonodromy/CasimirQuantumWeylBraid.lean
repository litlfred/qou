import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirQuantumWeyl

/-!
# The quantum Weyl group action of the braid group is the formal monodromy

`casimir_quantumWeyl_braid`: in the setting of `casimir_quantumWeyl`, Lusztig's operators `T_j` give a representation of the braid group `B_{m+1}` on `W`, the quantum Weyl group
action, and it is isomorphic to the formal monodromy of the Casimir connection on `V⟦h⟧`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `casimir_quantumWeyl_braid`
-/

set_option autoImplicit false

open scoped TensorProduct

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open GenericSolution PowerSeries

variable {m : ℕ} {V W : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ⟦X⟧ W] [Module.Free ℂ⟦X⟧ W] [Module.Finite ℂ⟦X⟧ W]
  {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

/-- **The quantum Weyl group action is the formal monodromy of the Casimir connection.** -/
theorem casimir_quantumWeyl_braid (hx : GLRelations x) (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W))
    (hwt : ∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ τ : BraidGroup m →* (Module.End ℂ⟦X⟧ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ⟦X⟧ W) = σ'.lusztigT N j) ∧
      ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, (∀ μ, ∀ v ∈ weightSpace x μ, σ'.P μ (U (1 ⊗ₜ[ℂ] v)) = U (1 ⊗ₜ[ℂ] v)) ∧
        ∀ (g : BraidGroup m) z, U (formalAct (casimirFormal hx g : (Module.End ℂ V)⟦X⟧) z) = (τ g : Module.End ℂ⟦X⟧ W) (U z) := by
  obtain ⟨U, hUP, hU⟩ := casimir_quantumWeyl hx σ' hwt hN
  let f : (Module.End ℂ V)⟦X⟧ →+* Module.End ℂ⟦X⟧ W := (U.conjAlgEquiv ℂ⟦X⟧ : Module.End ℂ⟦X⟧ (ℂ⟦X⟧ ⊗[ℂ] V) →+* Module.End ℂ⟦X⟧ W).comp formalAct
  have hf : ∀ p z, f p (U z) = U (formalAct p z) := fun p z => by
    change U (formalAct p (U.symm (U z))) = _
    rw [LinearEquiv.symm_apply_apply]
  refine ⟨(Units.map f.toMonoidHom).comp (casimirFormal hx), fun j => LinearMap.ext fun w => ?_, U, hUP, fun g z => (hf _ z).symm⟩
  obtain ⟨z, rfl⟩ := U.surjective w
  exact (hf _ z).trans (hU j z)

end KZHolonomy
