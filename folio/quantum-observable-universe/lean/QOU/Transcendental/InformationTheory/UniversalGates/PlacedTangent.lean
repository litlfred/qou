import QOU.Transcendental.InformationTheory.UniversalGates.PlacedGroup

/-!
# Tangent directions on fewer wires

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `placeOp_mem_tangent`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- A tangent direction on fewer wires is a tangent direction on more wires. -/
lemma placeOp_mem_tangent {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel)
    {σ : Fin k → Fin n} (hσ : Function.Injective σ) {X : WireOp k}
    (hX : X ∈ tangentSpace (circuitGroup hG k)) :
    placeOp σ X ∈ tangentSpace (circuitGroup hG n) := by
  have h1 : placeOp σ (1 : WireOp k) = 1 := congrArg Subtype.val (map_one (placeHom hσ))
  have h2 := norm_placeOp_le (k := k) hσ
  have h3 : ∀ g ∈ circuitGroup hG k, ∃ g' ∈ circuitGroup hG n, (g' : WireOp n) = placeOp σ g :=
    fun g hg => ⟨placeHom hσ g, placeHom_mem hG hσ hg, rfl⟩
  exact map_mem_tangentSpace (𝓡 := WireOp k) (𝓢 := WireOp n) (placeOp σ) h1 h2 h3 hX

end QOU.InformationTheory.ToffoliHadamard.Universal
