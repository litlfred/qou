import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ModuleWeyl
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

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `quantumWeyl_monodromy`
-/

set_option autoImplicit false

open scoped TensorProduct

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open GenericSolution PowerSeries

variable {m : ℕ} {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem casimir_monodromy (hx : GLRelations x) {h : ℂ} (hh : ∀ n : ℕ, 0 < n → Complex.exp (2 * Real.pi * Complex.I * h) ^ n ≠ 1) :
    (∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ W) (_ : FiniteDimensional ℂ W) (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
      (∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) ∧ ∀ j, σ'.E j ^ N = 0) ∧
    ∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
      (∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) → (∀ j, σ'.E j ^ N = 0) →
      ∃ τ : BraidGroup m →* (Module.End ℂ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ W) = σ'.lusztigT N j) ∧
        ∃ U : V ≃ₗ[ℂ] W, ∀ (g : BraidGroup m) v, U ((casimirRep hx (h / 2) g : Module.End ℂ V) v) = (τ g : Module.End ℂ W) (U v) := by
  have hT := finType_cartanA m
  obtain ⟨ht, hht⟩ := hT.exists_ht
  obtain ⟨ρ, hE, hF, hP⟩ := exists_qwt hx
  refine ⟨?_, fun W _ _ _ σ' N hwt hN => ?_⟩
  · obtain ⟨W, i1, i2, -, i4, σ', hσ⟩ := exists_deformation hT (fun i j h => by rcases cartanA_off i j h with h | h <;> rw [h]; decide) (qU h) (Or.inl rfl) ρ
    obtain ⟨N, hN⟩ := exists_pow_E_weights hht σ'.S
    exact ⟨W, i1, i2, i4, σ', N, fun μ => by rw [hσ, hP], hN σ' rfl⟩
  · have hq : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (QOU.Mass.KohnoAssembly.qC h) := fun n hn e => hh n hn (by
      rw [← e, QOU.Mass.KohnoAssembly.qC]; congr 2; ring)
    obtain ⟨U, hU⟩ := casimir_weyl (κ := h) hq hx ρ hE hF σ' (fun μ => by rw [hP, hwt]) hN
    let f : Module.End ℂ V →* Module.End ℂ W := (U.algConj ℂ : Module.End ℂ V →ₐ[ℂ] Module.End ℂ W)
    have hf : ∀ p v, f p (U v) = U (p v) := fun p v => by
      change U (p (U.symm (U v))) = _
      rw [LinearEquiv.symm_apply_apply]
    refine ⟨(Units.map f).comp (casimirRep hx (h / 2)), fun j => LinearMap.ext fun w => ?_, U, fun g v => (hf _ v).symm⟩
    obtain ⟨v, rfl⟩ := U.surjective w
    exact (hf _ v).trans (hU j v)

/-- **The monodromy of the Casimir connection of `𝔰𝔩_{m+1}` is the quantum Weyl group action**, over `ℂ⟦h⟧` and for every number `h` such that `e^{2πih}` is not a
root of unity. -/
theorem quantumWeyl_monodromy (φ : slEnd ℂ (Fin (m + 1)) →ₗ⁅ℂ⁆ Module.End ℂ V) :
    let hx := glRelations_of_rep φ
    ((∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ⟦X⟧ W) (_ : Module.Free ℂ⟦X⟧ W) (_ : Module.Finite ℂ⟦X⟧ W)
        (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) ∧ ∀ j, σ'.E j ^ N = 0) ∧
      ∀ (W : Type) [AddCommGroup W] [Module ℂ⟦X⟧ W] [Module.Free ℂ⟦X⟧ W] [Module.Finite ℂ⟦X⟧ W]
        (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ⟦X⟧ (LinearMap.range (σ'.P μ))) → (∀ j, σ'.E j ^ N = 0) →
        ∃ τ : BraidGroup m →* (Module.End ℂ⟦X⟧ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ⟦X⟧ W) = σ'.lusztigT N j) ∧
          ∃ U : (ℂ⟦X⟧ ⊗[ℂ] V) ≃ₗ[ℂ⟦X⟧] W, ∀ (g : BraidGroup m) z,
            U (formalAct (casimirFormal hx g : (Module.End ℂ V)⟦X⟧) z) = (τ g : Module.End ℂ⟦X⟧ W) (U z)) ∧
    ∀ h : ℂ, (∀ n : ℕ, 0 < n → Complex.exp (2 * Real.pi * Complex.I * h) ^ n ≠ 1) →
      (∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ W) (_ : FiniteDimensional ℂ W) (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) ∧ ∀ j, σ'.E j ^ N = 0) ∧
      ∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
        (∀ μ, Module.finrank ℂ (weightSpace (fun a b => φ (slE a b)) μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) → (∀ j, σ'.E j ^ N = 0) →
        ∃ τ : BraidGroup m →* (Module.End ℂ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ W) = σ'.lusztigT N j) ∧
          ∃ U : V ≃ₗ[ℂ] W, ∀ (g : BraidGroup m) v, U ((casimirRep hx (h / 2) g : Module.End ℂ V) v) = (τ g : Module.End ℂ W) (U v) :=
  ⟨toledano_laredo φ, fun _ hh => casimir_monodromy (glRelations_of_rep φ) hh⟩

end KZHolonomy
