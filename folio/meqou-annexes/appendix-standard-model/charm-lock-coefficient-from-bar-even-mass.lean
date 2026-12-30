/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.BarEvenVertexConjugateMass

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:charm-lock-coefficient-from-bar-even-mass`

Re-exports, for
[`prop:charm-lock-coefficient-from-bar-even-mass`](charm-lock-coefficient-from-bar-even-mass.md),
the three items proved in
[`QOU.StandardModel.BarEvenVertexConjugateMass`](../../quantum-observable-universe/lean/QOU/StandardModel/BarEvenVertexConjugateMass.lean):
the norm of the Georgi–Jarlskog vertex, `c10 = [3]_q²` under premise B, and the equivalence of
the norm-form charm lock with the lepton-square lock.

-- Ref: [leitner2026] prop:charm-lock-coefficient-from-bar-even-mass — content block
-/

namespace QOU.StandardModel.CharmLockCoefficientFromBarEvenMassBlock

open QOU.StandardModel.BarEvenVertexConjugateMass

/-- Item 2 of `prop:charm-lock-coefficient-from-bar-even-mass`: under premise B, `c10 = [3]_q²`. -/
theorem prop_charm_lock_coefficient_from_bar_even_mass {R : Type*} [CommRing R]
    {q qinv : R} {bar : R →+* R} {g gC N : R}
    [inst : BarEvenVertexConjugateMass R q qinv bar g gC N]
    (hg : g = gjVertex q qinv) (hreg : (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0) :
    gC = gjVertexBar q qinv ∧ N = three q qinv ^ 2 :=
  ⟨conj_coupling_eq_bar (inst := inst) hg hreg, c10_eq_three_sq (inst := inst) hg hreg⟩

end QOU.StandardModel.CharmLockCoefficientFromBarEvenMassBlock
