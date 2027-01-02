import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ToledanoLaredo
import BraidKnotOctonion.WeylOrbitSpaces

/-!
# Toledano Laredo's theorem on the weight spaces over one orbit of the Weyl group

Let `V` be a finite-dimensional module of `𝔰𝔩_{m+1}`, `μ` a weight, and `V^μ = ⊕_{ν ∈ W μ} V[ν]` the sum of the weight spaces over the Weyl group orbit of `μ`. Let
`W^μ` be the same sum in a module `W` of `U_q(𝔰𝔩_{m+1})`, `q = e^{4πih}`, free over `ℂ⟦h⟧`, with the weight multiplicities of `V`; such `W` exist (`toledano_laredo`).

**`toledano_laredo_orbit`**: the monodromy of the Casimir connection

  `d − h Σ_{a ≠ b} (x_{ab} x_{ba} + x_{ba} x_{ab}) d(z_a − z_b) / (z_a − z_b)`

leaves `V^μ⟦h⟧` stable, the quantum Weyl group leaves `W^μ` stable, and an isomorphism `V⟦h⟧ ≅ W` that commutes with the two actions of the braid group `B_{m+1}`
carries `V^μ⟦h⟧` onto `W^μ`, for every `μ`.

*Proof.* The isomorphism of `toledano_laredo` preserves weights, so it carries `V^μ⟦h⟧` onto `W^μ` (`map_orbit`). Lusztig's operator `T_i` carries the weight `ν` to
`s_i ν`, so `W^μ` is stable (`map_orbitSpace`), and then so is `V^μ⟦h⟧`. ∎

The sum in the connection runs over ordered pairs, so `h` is half of the variable for which the sum runs over positive roots, and `q = e^{2πi(2h)}`.

-- Ref: [toledano-laredo2000] Toledano Laredo, A Kohno–Drinfeld theorem for quantum Weyl groups, arXiv math/0009181, Theorem 7.1.

Archimedean step: T3 `toledano_laredo_orbit`
-/

set_option autoImplicit false

open scoped TensorProduct

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open GenericSolution PowerSeries

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {m : ℕ} {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]

noncomputable instance : Invertible (Fintype.card (Fin (m + 1)) : ℂ) := invertibleOfNonzero (by rw [Fintype.card_fin]; exact Nat.cast_ne_zero.2 m.succ_ne_zero)

/-- **Toledano Laredo's theorem.** On the sum `V^μ⟦h⟧` of the weight spaces over a Weyl group orbit, the monodromy of the Casimir connection is equivalent to the
quantum Weyl group action.

Cited result: arxiv-math-0009181v3#theorem:7.1 -/
theorem toledano_laredo_orbit (φ : slEnd ℂ (Fin (m + 1)) →ₗ⁅ℂ⁆ Module.End ℂ V) {W : Type} [AddCommGroup W] [Module ℂ⟦X⟧ W] [Module.Free ℂ⟦X⟧ W]
    [Module.Finite ℂ⟦X⟧ W] (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) {N : ℕ}
    (hwt : ∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) (hN : ∀ j, σ'.E j ^ N = 0) :
    let Vμ : (Fin m → ℤ) → Submodule ℂ⟦X⟧ (ℂ⟦X⟧ ⊗[ℂ] V) := fun μ =>
      ⨆ ν ∈ weylOrbit (cartanA m) μ, (weightSpace (fun a b => φ (slE a b)) ν).baseChange ℂ⟦X⟧
    let π : BraidGroup m → Module.End ℂ⟦X⟧ (ℂ⟦X⟧ ⊗[ℂ] V) := fun g => formalAct (casimirFormal (glRelations_of_rep φ) g : (Module.End ℂ V)⟦X⟧)
    ∃ τ : BraidGroup m →* (Module.End ℂ⟦X⟧ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ⟦X⟧ W) = σ'.lusztigT N j) ∧
      (∀ μ g, (Vμ μ).map (π g) = Vμ μ) ∧ (∀ μ g, (σ'.orbitSpace μ).map (τ g : Module.End ℂ⟦X⟧ W) = σ'.orbitSpace μ) ∧
        ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, (∀ μ, (Vμ μ).map (U : (ℂ⟦X⟧ ⊗[ℂ] V) →ₗ[ℂ⟦X⟧] W) = σ'.orbitSpace μ) ∧ ∀ g z, U (π g z) = (τ g : Module.End ℂ⟦X⟧ W) (U z) := by
  intro Vμ π
  obtain ⟨τ, hτ, U, hUP, hU⟩ := (toledano_laredo φ).2 W σ' N hwt hN
  have hL : ∀ ν, ∀ z ∈ (weightSpace (fun a b => φ (slE a b)) ν).baseChange ℂ⟦X⟧, σ'.P ν (U z) = U z := fun ν z hz => by
    rw [Submodule.baseChange_eq_span] at hz
    induction hz using Submodule.span_induction with
    | mem z hz => obtain ⟨v, hv, rfl⟩ := hz; exact hUP ν v hv
    | zero => rw [map_zero, map_zero]
    | add y z _ _ hy hz => rw [map_add, map_add, hy, hz]
    | smul c z _ hz => rw [map_smul, map_smul, hz]
  have hV : ∀ μ, (Vμ μ).map (U : (ℂ⟦X⟧ ⊗[ℂ] V) →ₗ[ℂ⟦X⟧] W) = σ'.orbitSpace μ := σ'.map_orbit U hL (iSup_weightSpace (glRelations_of_rep φ) ℂ⟦X⟧)
  have hW := fun μ g => σ'.map_orbitSpace (finType_cartanA m).diag hτ μ g
  refine ⟨τ, hτ, fun μ g => Submodule.map_injective_of_injective (f := (U : (ℂ⟦X⟧ ⊗[ℂ] V) →ₗ[ℂ⟦X⟧] W)) U.injective ?_, hW, U, hV, hU⟩
  have h : (U : (ℂ⟦X⟧ ⊗[ℂ] V) →ₗ[ℂ⟦X⟧] W) ∘ₗ π g = (τ g : Module.End ℂ⟦X⟧ W) ∘ₗ (U : (ℂ⟦X⟧ ⊗[ℂ] V) →ₗ[ℂ⟦X⟧] W) := LinearMap.ext (hU g)
  rw [hV, ← Submodule.map_comp, h, Submodule.map_comp, hV, hW]

end KZHolonomy
