/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.NeutralStateHigherStrands

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `conj:physics-sm-completeness-against-qou`

The conjecture is `NoNeutralStateFourOrMore`, a statement about braids on four or more strands. It is
not proved. What is proved is that it follows from injectivity of `B_n → H_n(q)` for every `n ≥ 4`.

-- Ref: [leitner2026] conj:physics-sm-completeness-against-qou — content block
-/

#check @QOU.StandardModel.NeutralStateHigherStrands.NoNeutralStateFourOrMore
#check @QOU.StandardModel.NeutralStateHigherStrands.noNeutralState_of_injective
