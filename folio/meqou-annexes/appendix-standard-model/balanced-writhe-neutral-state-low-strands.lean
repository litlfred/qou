/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.BalancedWritheNeutralState

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:balanced-writhe-neutral-state-low-strands`

Links [`prop:balanced-writhe-neutral-state-low-strands`](balanced-writhe-neutral-state-low-strands.md)
to [`QOU.StandardModel.BalancedWritheNeutralState`](../../quantum-observable-universe/lean/QOU/StandardModel/BalancedWritheNeutralState.lean).

-- Ref: [leitner2026] prop:balanced-writhe-neutral-state-low-strands — content block
-/

namespace QOU.StandardModel.BalancedWritheNeutralStateBlock

open QOU.StandardModel.BalancedWritheNeutralState

/-- Block statement: the package theorem. -/
theorem block_statement {R : Type*} [CommRing R] [IsDomain R]
    (q qInv : R) (h : q * qInv = 1) (hq : qInv ^ 2 ≠ 1) :
    M2.mul (M2.mul (vertex (qInv ^ 2) (q ^ 2)) (vertex (qInv ^ 2) (q ^ 2)))
        (vertex (qInv ^ 2) (q ^ 2)) ≠ M2.one :=
  (balanced_writhe_neutral_state_package q qInv h hq).2.2.2.2.2

end QOU.StandardModel.BalancedWritheNeutralStateBlock
