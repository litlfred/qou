import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirQuantumWeyl
import BraidKnotOctonion.SlModule
import MathlibExt.QuantumCasimir.Deformation

/-!
# Toledano Laredo's theorem on the monodromy of the Casimir connection of `𝔰𝔩_{m+1}`

**`toledano_laredo`**: let `φ` be a representation of the Lie algebra `𝔰𝔩_{m+1}` on a finite-dimensional complex vector space `V`. There is a module `W` of
`U_q(𝔰𝔩_{m+1})`, `q = e^{4πih}`, free of finite rank over `ℂ⟦h⟧`, with the weight multiplicities of `V`. For every such `W` the quantum Weyl group action of the braid
group `B_{m+1}` on `W` is isomorphic to the formal monodromy on `V⟦h⟧` of the Casimir connection

  `d − h Σ_{a ≠ b} (x_{ab} x_{ba} + x_{ba} x_{ab}) d(z_a − z_b) / (z_a − z_b)`, `x_{ab} = φ(E_{ab} − δ_{ab}/(m+1))`.

*Proof.* The operators `x_{ab}` satisfy the relations of `𝔤𝔩_{m+1}` (`glRelations_of_rep`). The module `W` exists by `exists_deformation`. The isomorphism is
`casimir_quantumWeyl_braid`. ∎

The sum in the connection runs over ordered pairs, so `h` is half of the variable for which the sum runs over positive roots, and `q = e^{2πi(2h)}`.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `toledano_laredo`
-/

set_option autoImplicit false

open scoped TensorProduct

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open GenericSolution PowerSeries

variable {m : ℕ} {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

/-- **For every finite-dimensional module `V` there is a module `W` of the quantum group with this property.** -/
theorem exists_quantumWeyl (hx : GLRelations x) :
    ∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ⟦X⟧ W) (_ : Module.Free ℂ⟦X⟧ W) (_ : Module.Finite ℂ⟦X⟧ W)
      (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) (N : ℕ) (τ : BraidGroup m →* (Module.End ℂ⟦X⟧ W)ˣ),
      (∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) ∧ (∀ j, σ'.E j ^ N = 0) ∧
      (∀ j, (τ (σ j) : Module.End ℂ⟦X⟧ W) = σ'.lusztigT N j) ∧
      ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, ∀ (g : BraidGroup m) z, U (formalAct (casimirFormal hx g : (Module.End ℂ V)⟦X⟧) z) = (τ g : Module.End ℂ⟦X⟧ W) (U z) := by
  obtain ⟨ρ, -, -, hP⟩ := exists_qwt hx
  have hT := finType_cartanA m
  obtain ⟨W, i1, i2, i3, i4, σ', h⟩ := exists_deformation hT (fun i j h => by rcases cartanA_off i j h with h | h <;> rw [h]; decide) qO (Or.inl rfl) ρ
  obtain ⟨ht, hht⟩ := hT.exists_ht
  obtain ⟨N, hN⟩ := exists_pow_E_weights hht σ'.S
  have hwt : ∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ)) := fun μ => by rw [h, hP]
  obtain ⟨τ, h1, h2⟩ := casimir_quantumWeyl_braid hx σ' hwt (hN σ' rfl)
  exact ⟨W, i1, i2, i3, i4, σ', N, τ, hwt, hN σ' rfl, h1, h2⟩

noncomputable instance : Invertible (Fintype.card (Fin (m + 1)) : ℂ) := invertibleOfNonzero (by rw [Fintype.card_fin]; exact Nat.cast_ne_zero.2 m.succ_ne_zero)

/-- **Toledano Laredo's theorem.** Let `φ` be a finite-dimensional representation of `𝔰𝔩_{m+1}` on `V`. There is a module `W` of `U_q(𝔰𝔩_{m+1})`, `q = e^{4πih}`,
free of finite rank over `ℂ⟦h⟧`, with the weight multiplicities of `V`. For every such `W` the quantum Weyl group action of the braid group on `W` is
isomorphic to the monodromy of the Casimir connection on `V⟦h⟧`. -/
theorem toledano_laredo (φ : slEnd ℂ (Fin (m + 1)) →ₗ⁅ℂ⁆ Module.End ℂ V) :
    let hx := glRelations_of_rep φ
    (∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ⟦X⟧ W) (_ : Module.Free ℂ⟦X⟧ W) (_ : Module.Finite ℂ⟦X⟧ W)
      (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) (N : ℕ),
      (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) ∧ ∀ j, σ'.E j ^ N = 0) ∧
    ∀ (W : Type) [AddCommGroup W] [Module ℂ⟦X⟧ W] [Module.Free ℂ⟦X⟧ W] [Module.Finite ℂ⟦X⟧ W]
      (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) (N : ℕ),
      (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) → (∀ j, σ'.E j ^ N = 0) →
      ∃ τ : BraidGroup m →* (Module.End ℂ⟦X⟧ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ⟦X⟧ W) = σ'.lusztigT N j) ∧
        ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, ∀ (g : BraidGroup m) z,
          U (formalAct (casimirFormal hx g : (Module.End ℂ V)⟦X⟧) z) = (τ g : Module.End ℂ⟦X⟧ W) (U z) := by
  intro hx
  refine ⟨?_, fun W _ _ _ _ σ' N hwt hN => casimir_quantumWeyl_braid hx σ' hwt hN⟩
  obtain ⟨W, i1, i2, i3, i4, σ', N, -, hwt, hN, -⟩ := exists_quantumWeyl hx
  exact ⟨W, i1, i2, i3, i4, σ', N, hwt, hN⟩

end KZHolonomy
