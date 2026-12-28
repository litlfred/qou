import QOU.Transcendental.InformationTheory.UniversalGates.TangentKernels

/-!
# Brackets of tangent directions

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `bracket_mem_tangentKernels`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- The bracket of two tangent directions is tangent. -/
lemma bracket_mem_tangentKernels {K : Subgroup (unitary (WireOp n))}
    (κ : BitVec n → BitVec n → ℝ) (h : κ ∈ tangentKernels K) (κ' : BitVec n → BitVec n → ℝ)
    (h' : κ' ∈ tangentKernels K) : kmul κ κ' - kmul κ' κ ∈ tangentKernels K := by
  have h1 : (op κ * op κ' - op κ' * op κ : WireOp n) ∈ tangentSpace K := IsTangent.lie h h'
  rw [← op_kmul, ← op_kmul, ← map_sub] at h1
  exact h1

end QOU.InformationTheory.ToffoliHadamard.Universal
