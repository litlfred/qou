import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.NumericMonodromy
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ToledanoLaredo

/-!
# The monodromy of the Casimir connection is the quantum Weyl group action, for formal and for numerical `h`

Let `φ` be a representation of `𝔰𝔩_{m+1}` on a finite-dimensional complex vector space `V`, `x_{ab} = φ(E_{ab} − δ_{ab}/(m+1))`, and

  `∇ = d − h Σ_{a < b} (x_{ab} x_{ba} + x_{ba} x_{ab}) d(z_a − z_b) / (z_a − z_b)`.

**`casimir_monodromy`**, for numerical `h` with `q = e^{2πih}` not a root of unity: the module `W` of `U_q(𝔰𝔩_{m+1})` with the weight multiplicities of `V` exists, and
for each such `W` the quantum Weyl group action of the braid group `B_{m+1}` on `W` is isomorphic to the monodromy of `∇` on `V`.

**`quantumWeyl_monodromy`**: this statement together with the one for formal `h` (`toledano_laredo`).

The sums in `casimirRep` and `casimirFormal` run over ordered pairs. So the coupling `h` is `casimirRep (h/2)`, and the formal variable of `casimirFormal` is `h/2`, with
`q = e^{4πi(h/2)}`.

*Proof.* `V` is a weight module (`exists_qwt`), `W` exists by `exists_deformation` over the field `ℂ`, and the isomorphism is `casimir_weyl`. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `quantumWeyl_monodromy`
-/

set_option autoImplicit false

open scoped TensorProduct

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open GenericSolution PowerSeries

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {m : ℕ} {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]

/-- **The monodromy of the Casimir connection of `𝔰𝔩_{m+1}` is the quantum Weyl group action**, over `ℂ⟦h⟧` and for every number `h` such that `e^{2πih}` is not a
root of unity. The isomorphisms preserve weights. -/
theorem quantumWeyl_monodromy (φ : slEnd ℂ (Fin (m + 1)) →ₗ⁅ℂ⁆ Module.End ℂ V) :
    let hx := glRelations_of_rep φ
    ((∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ⟦X⟧ W) (_ : Module.Free ℂ⟦X⟧ W) (_ : Module.Finite ℂ⟦X⟧ W)
        (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) ∧ ∀ j, σ'.E j ^ N = 0) ∧
      ∀ (W : Type) [AddCommGroup W] [Module ℂ⟦X⟧ W] [Module.Free ℂ⟦X⟧ W] [Module.Finite ℂ⟦X⟧ W]
        (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) → (∀ j, σ'.E j ^ N = 0) →
        ∃ τ : BraidGroup m →* (Module.End ℂ⟦X⟧ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ⟦X⟧ W) = σ'.lusztigT N j) ∧
          ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, (∀ μ, ∀ v ∈ weightSpace (fun a b => φ (slE a b)) μ, σ'.P μ (U (1 ⊗ₜ[ℂ] v)) = U (1 ⊗ₜ[ℂ] v)) ∧
            ∀ (g : BraidGroup m) z,
            U (formalAct (casimirFormal hx g : (Module.End ℂ V)⟦X⟧) z) = (τ g : Module.End ℂ⟦X⟧ W) (U z)) ∧
    ∀ h : ℂ, (∀ n : ℕ, 0 < n → Complex.exp (2 * Real.pi * Complex.I * h) ^ n ≠ 1) →
      (∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ W) (_ : FiniteDimensional ℂ W) (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) ∧ ∀ j, σ'.E j ^ N = 0) ∧
      ∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) → (∀ j, σ'.E j ^ N = 0) →
        ∃ τ : BraidGroup m →* (Module.End ℂ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ W) = σ'.lusztigT N j) ∧
          ∃ U : V ≃ₗ[ℂ] W, (∀ μ, ∀ v ∈ weightSpace (fun a b => φ (slE a b)) μ, σ'.P μ (U v) = U v) ∧ ∀ (g : BraidGroup m) v, U ((casimirRep hx (h / 2) g : Module.End ℂ V) v) = (τ g : Module.End ℂ W) (U v) :=
  ⟨toledano_laredo φ, fun _ hh => casimir_monodromy (glRelations_of_rep φ) hh⟩

end KZHolonomy
