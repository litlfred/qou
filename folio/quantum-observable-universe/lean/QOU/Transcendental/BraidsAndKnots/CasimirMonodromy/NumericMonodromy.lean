import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ModuleWeyl
import BraidKnotOctonion.GlWeights
import MathlibExt.QuantumCasimir.Deformation

/-!
# The monodromy of the Casimir connection is the quantum Weyl group action, for numerical `h`

**`casimir_monodromy`**, for numerical `h` with `q = e^{2πih}` not a root of unity: the module `W` of `U_q(𝔰𝔩_{m+1})` with the weight multiplicities of `V` exists, and
for each such `W` the quantum Weyl group action of the braid group `B_{m+1}` on `W` is isomorphic to the monodromy of `∇` on `V`. Here `∇` is the Casimir connection
with the coupling `h`. The sum in `casimirRep` runs over ordered pairs, so the coupling `h` is `casimirRep (h/2)`.

*Proof.* `V` is a weight module (`exists_qwt`), `W` exists by `exists_deformation` over the field `ℂ`, and the isomorphism is `casimir_weyl`. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `casimir_monodromy`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

variable {m : ℕ} {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem casimir_monodromy (hx : GLRelations x) {h : ℂ} (hh : ∀ n : ℕ, 0 < n → Complex.exp (2 * Real.pi * Complex.I * h) ^ n ≠ 1) :
    (∃ (W : Type) (_ : AddCommGroup W) (_ : Module ℂ W) (_ : FiniteDimensional ℂ W) (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
      (∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) ∧ ∀ j, σ'.E j ^ N = 0) ∧
    ∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (σ' : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) (N : ℕ),
      (∀ μ, Module.finrank ℂ (weightSpace x μ) = Module.finrank ℂ (LinearMap.range (σ'.P μ))) → (∀ j, σ'.E j ^ N = 0) →
      ∃ τ : BraidGroup m →* (Module.End ℂ W)ˣ, (∀ j, (τ (σ j) : Module.End ℂ W) = σ'.lusztigT N j) ∧
        ∃ U : V ≃ₗ[ℂ] W, (∀ μ, ∀ v ∈ weightSpace x μ, σ'.P μ (U v) = U v) ∧
          ∀ (g : BraidGroup m) v, U ((casimirRep hx (h / 2) g : Module.End ℂ V) v) = (τ g : Module.End ℂ W) (U v) := by
  have hT := finType_cartanA m
  obtain ⟨ht, hht⟩ := hT.exists_ht
  obtain ⟨ρ, hE, hF, hP⟩ := exists_qwt hx
  refine ⟨?_, fun W _ _ _ σ' N hwt hN => ?_⟩
  · obtain ⟨W, i1, i2, -, i4, σ', hσ⟩ := exists_deformation hT (fun i j h => by rcases cartanA_off i j h with h | h <;> rw [h]; decide) (qU h) (Or.inl rfl) ρ
    obtain ⟨N, hN⟩ := exists_pow_E_weights hht σ'.S
    exact ⟨W, i1, i2, i4, σ', N, fun μ => by rw [hσ, hP], hN σ' rfl⟩
  · have hq : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (QOU.Mass.KohnoAssembly.qC h) := fun n hn e => hh n hn (by
      rw [← e, QOU.Mass.KohnoAssembly.qC]; congr 2; ring)
    obtain ⟨U, hUP, hU⟩ := casimir_weyl (κ := h) hq hx ρ hE hF σ' (fun μ => by rw [hP, hwt]) hN
    let f : Module.End ℂ V →* Module.End ℂ W := (U.conjAlgEquiv ℂ : Module.End ℂ V →ₐ[ℂ] Module.End ℂ W)
    have hf : ∀ p v, f p (U v) = U (p v) := fun p v => by
      change U (p (U.symm (U v))) = _
      rw [LinearEquiv.symm_apply_apply]
    refine ⟨(Units.map f).comp (casimirRep hx (h / 2)), fun j => LinearMap.ext fun w => ?_, U, fun μ v hv => ?_, fun g v => (hf _ v).symm⟩
    · obtain ⟨v, rfl⟩ := U.surjective w
      exact (hf _ v).trans (hU j v)
    · rw [← hP] at hv
      rw [← hUP, ρ.mem_range_P.1 hv]

end KZHolonomy
