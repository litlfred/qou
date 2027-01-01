/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `conj:physics-sm-infrared-completeness-branch`

Links [`conj:physics-sm-infrared-completeness-branch`](physics-sm-infrared-completeness-branch.md)
to the zero-instance Branch I carrier
[`QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredCompleteAgainstQou`](../../quantum-observable-universe/lean/QOU/StandardModel/StandardModelCompletenessAndObstructions.lean)
and proves its exact `qouIrFlatTotalCount = 27` consequence and constructive `(27, 0, 0)` consistency
(`0` global instances).

-- Ref: [leitner2026] conj:physics-sm-infrared-completeness-branch — content block
-/

namespace QOU.StandardModel.PhysicsSmInfraredCompletenessBranchBlock

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Under `[PhysicsSmInfraredCompleteAgainstQou ...]`, QOU's flat low-energy operator catalog has
exact cardinality `27` and contradicts Branch II (`PhysicsSmInfraredIncompleteAgainstQou`). -/
theorem branch_I_forces_exact_27_and_excludes_branch_II
    (qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount : ℕ)
    [hI : PhysicsSmInfraredCompleteAgainstQou
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount] :
    qouIrFlatTotalCount = 27 ∧
    ¬ PhysicsSmInfraredIncompleteAgainstQou
        qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount := by
  have hiff :=
    physics_sm_ir_complete_iff_not_incomplete
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount
  exact ⟨hiff.2.1.mp hI, hiff.1.mp hI⟩

/-- Constructive `(27, 0, 0)` consistency witness for `PhysicsSmInfraredCompleteAgainstQou` (`0` global instances). -/
theorem branch_I_consistent_27_0_0 :
    PhysicsSmInfraredCompleteAgainstQou 27 0 0 :=
  physicsSmInfraredBranches_both_consistent.1

end QOU.StandardModel.PhysicsSmInfraredCompletenessBranchBlock
