import CompactQuantumMetrics.OqSU2Relations
import MathlibExt.QuantumSL2.Coaction

/-!
# Quotients of quantum `SL₂` that keep the fundamental comodule simple

LaTeX label: `thm:quantum-quotient-fusion`
-/

set_option autoImplicit false

open TensorProduct MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

/-- **Quotients that keep `V` simple keep the fusion rule.** Let `V` be a free module with two basis vectors over a
commutative ring `R` in which `q⁴ - 1` and `q⁶ - 1` are units, and let `π` be a homomorphism of algebras from `O_q(SU(2))` to
`H`. If every linear endomorphism of `V` that commutes with the coaction of `H` is a scalar, then a linear endomorphism of
`V ⊗ V` commutes with the coaction of `H` if and only if it is `s • 1 + t • cupCapEnd b q` for a pair `(s, t)`, and the pair
is unique. -/
theorem quantum_quotient_fusion {R V H : Type*} [CommRing R] [AddCommGroup V] [Module R V] [Ring H] [Algebra R H]
    (b : Module.Basis (Fin 2) R V) (q : Rˣ) (π : OqSU2 R q →ₐ[R] H) (h4 : IsUnit ((q : R) ^ 4 - 1))
    (h6 : IsUnit ((q : R) ^ 6 - 1)) (T : Fin 2 → Fin 2 → H) (hT : T = mat (π (α q)) (π (β q)) (π (γ q)) (π (δ q)))
    (hV : ∀ f : Module.End R V, coact b T ∘ₗ f = f.rTensor H ∘ₗ coact b T → ∃ r : R, f = r • 1)
    (Φ : Module.End R (V ⊗[R] V)) :
    coact₂ b T ∘ₗ Φ = Φ.rTensor H ∘ₗ coact₂ b T ↔ ∃! x : R × R, Φ = x.1 • 1 + x.2 • cupCapEnd b (q : R) := by
  subst hT
  have h := rel_of_algHom π
  have hV' := scalar_of_isEnd b hV
  simp only [commutes_coact₂_iff, eq_smul_one_add_iff]
  exact ⟨existsUnique_of_isEnd₂ h h4 h6 hV', fun ⟨x, hx, _⟩ => (isEnd₂_iff_exists h h4 h6 hV').2 ⟨x.1, x.2, hx⟩⟩

end QOU.QuantumObservableUniverses
