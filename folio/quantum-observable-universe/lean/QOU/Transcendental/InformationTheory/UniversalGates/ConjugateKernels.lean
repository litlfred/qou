import QOU.Transcendental.InformationTheory.UniversalGates.TangentKernels

/-!
# Conjugates of tangent directions

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `conj_mem_tangentKernels`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- Conjugating a tangent direction by an element of the group gives a tangent direction. -/
lemma conj_mem_tangentKernels {K : Subgroup (unitary (WireOp n))} {u : unitary (WireOp n)}
    (hu : u ∈ K) {ρ : BitVec n → BitVec n → ℝ} (hρ : (u : WireOp n) = op ρ)
    {κ : BitVec n → BitVec n → ℝ} (h : κ ∈ tangentKernels K) :
    kmul (kmul ρ κ) (fun x y => ρ y x) ∈ tangentKernels K := by
  have h1 : (u : WireOp n) * op κ * star (u : WireOp n) ∈ tangentSpace K :=
    conj_mem_tangentSpace h hu
  rw [hρ, star_op, ← op_kmul, ← op_kmul] at h1
  exact h1

end QOU.InformationTheory.ToffoliHadamard.Universal
