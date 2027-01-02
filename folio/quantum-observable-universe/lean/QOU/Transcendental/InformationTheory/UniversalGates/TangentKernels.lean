import QOU.Transcendental.InformationTheory.UniversalGates.CircuitGroup

/-!
# Tangent directions are skew

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `skew_of_mem`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

/-- The kernels of the tangent directions. -/
noncomputable def tangentKernels (K : Subgroup (unitary (WireOp n))) :
    Submodule ℝ (BitVec n → BitVec n → ℝ) :=
  (tangentSpace (𝓡 := WireOp n) K).comap (op (ι := BitVec n)).toLinearMap

/-- A tangent direction has a skew kernel. -/
lemma skew_of_mem {K : Subgroup (unitary (WireOp n))} {κ : BitVec n → BitVec n → ℝ}
    (h : κ ∈ tangentKernels K) (x y : BitVec n) : κ x y = -κ y x := by
  have h1 : star (op κ : WireOp n) = -op κ := star_eq_neg_of_mem_tangentSpace h
  rw [star_op, ← map_neg] at h1
  have := congrFun (congrFun (op.injective h1) y) x
  simpa using this

end QOU.InformationTheory.ToffoliHadamard.Universal
