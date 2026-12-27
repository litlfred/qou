import QOU.InformationTheory.UniversalGates.Placement
import QOU.Transcendental.InformationTheory.ToffoliHadamard.WireOperators
import MathlibExt.RealKernelOperator

/-!
# The norm of a real state

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `norm_sq_wire`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

lemma norm_sq_wire (v : WireSpace k) : ‖v‖ ^ 2 = normSq (R := ℝ) v := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)]
  simp [normSq]

end QOU.InformationTheory.ToffoliHadamard.Universal
