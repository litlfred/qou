import CompactQuantumMetrics.OqSU2Relations
import MathlibExt.QuantumSL2.SquareEnd

/-!
# Quotients of quantum `SL₂` that keep the fundamental comodule simple

LaTeX label: `thm:quantum-quotient-fusion`
-/

set_option autoImplicit false

open MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

/-- **Quotients that keep `V` simple keep the fusion rule.** Let `π` be a homomorphism of algebras from `O_q(SU(2))` to `H`
over a commutative ring `R` in which `q⁴ - 1` and `q⁶ - 1` are units. If every matrix that commutes with the coaction of
`H` on `V = R²` is a scalar, then a matrix commutes with the coaction of `H` on `V ⊗ V` if and only if it is
`s • 1 + t • cupCap q` for a pair `(s, t)`, and the pair is unique. -/
theorem quantum_quotient_fusion {R H : Type*} [CommRing R] [Ring H] [Algebra R H] (q : Rˣ) (π : OqSU2 R q →ₐ[R] H)
    (h4 : IsUnit ((q : R) ^ 4 - 1)) (h6 : IsUnit ((q : R) ^ 6 - 1))
    (hV : ∀ f : Matrix (Fin 2) (Fin 2) R, IsEnd (mat (π (α q)) (π (β q)) (π (γ q)) (π (δ q))) f → ∃ r : R, f = r • 1)
    (Φ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) :
    IsEnd₂ (mat (π (α q)) (π (β q)) (π (γ q)) (π (δ q))) Φ ↔ ∃! x : R × R, Φ = x.1 • 1 + x.2 • cupCap q := by
  have h := rel_of_algHom π
  exact ⟨existsUnique_of_isEnd₂ h h4 h6 hV, fun ⟨x, hx, _⟩ => (isEnd₂_iff_exists h h4 h6 hV).2 ⟨x.1, x.2, hx⟩⟩

end QOU.QuantumObservableUniverses
