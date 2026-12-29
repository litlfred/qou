import QOU.Transcendental.InformationTheory.UniversalGates.NormSqWire

/-!
# Products of operators on wires, on entries

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `op_kmul`
-/

set_option autoImplicit false

open scoped BigOperators

open MathlibExt.RealKernel

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {k n : ℕ}

lemma op_kmul (κ κ' : BitVec k → BitVec k → ℝ) :
    (op (kmul κ κ') : WireOp k) = op κ * op κ' := op_mul κ κ'

end QOU.InformationTheory.ToffoliHadamard.Universal
