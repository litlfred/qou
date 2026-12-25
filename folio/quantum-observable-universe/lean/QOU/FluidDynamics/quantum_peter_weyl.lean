/-!
# QOU.FluidDynamics.quantum_peter_weyl

Pointer module for the quantum Peter–Weyl claim (content block
`thm:quantum-peter-weyl`, which carries no `lean.ref`).

The typed statement of the quantum Peter–Weyl claim lives in `CompactQuantumMetrics/OqSU2PeterWeylFiltration.lean`; this module only points there.
-/

namespace QOU.FluidDynamics


/-! ### Retired carrier (2026-12-19, bean `qou-hprp`)

This module used to declare `QuantumPeterWeylContext`, a class with a free
`dim_V : ℕ → ℕ`, a caller-chosen `peter_weyl_holds : Prop`, a field asserting
it, and an implication into `dim_V n = n + 1`, plus a theorem
`quantum_peter_weyl` that applied the implication. The class was inhabited by
`dim_V n = n + 1` and `True`, so the theorem said nothing about `SU_q(2)`. No
declaration used it and no content block pointed at it. The two declarations
are in the Recycle Bin, fsh-guts `retired-lean/2026-12-19-hprp-carriers/`. -/

/-! ### Typed statement

The claim stated over the corpus `O_q(SU(2))` is
`QOU.AlgebraicSubstrate.OqSU2.QuantumPeterWeylStatement`
(`CompactQuantumMetrics/OqSU2PeterWeylFiltration.lean`), with its witnesses. It is proved, over any
commutative ring, in `CompactQuantumMetrics/OqSU2PeterWeylPerfect.lean`. -/

end QOU.FluidDynamics
