import QOU.Transcendental.InformationTheory.UniversalGates.NearIdentity
import QOU.Transcendental.InformationTheory.ToffoliHadamard.SmallUnitarySteps

/-!
# The real form of a complex gate

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_mem_eq_encode`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- On enough wires, the closed group contains the real form of every complex gate. -/
theorem exists_mem_eq_encode {G : Set (RealGate ℝ)} (hG : ∀ g ∈ G, IsOrthogonal g.kernel) {l m : ℕ}
    (hl : 2 ≤ l) (hlm : l ≤ m + 1) (h : ∀ κ : BitVec l → BitVec l → ℝ, (∀ x y, κ x y = -κ y x) →
      κ ∈ tangentKernels (circuitGroup hG l)) {V : ComplexGate ℝ m} (hV : V.IsUnitary) :
    ∃ u ∈ circuitGroup hG (m + 1), (u : WireOp (m + 1)) = op (encodeRealGate V) := by
  obtain ⟨ρ, hρ, hball⟩ := exists_ball hG hl hlm h
  obtain ⟨us, hus, hprod⟩ := exists_near_one_list hV hρ
  exact ⟨us.prod, Subgroup.list_prod_mem _ fun u hu => hball u (hus u hu), hprod⟩

end QOU.InformationTheory.ToffoliHadamard.Universal
