/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `conj:physics-sm-infrared-incompleteness-branch`

Links [`conj:physics-sm-infrared-incompleteness-branch`](physics-sm-infrared-incompleteness-branch.md)
to the zero-instance Branch II carrier
[`QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredIncompleteAgainstQou`](../../quantum-observable-universe/lean/QOU/StandardModel/StandardModelCompletenessAndObstructions.lean)
and proves its `27 < qouIrFlatTotalCount` consequence and constructive `(28, 1, 0)` consistency
(`0` global instances).

-- Ref: [leitner2026] conj:physics-sm-infrared-incompleteness-branch — content block
-/

namespace QOU.StandardModel.PhysicsSmInfraredIncompletenessBranchBlock

open QOU.StandardModel.StandardModelCompletenessAndObstructions

/-- Under `[PhysicsSmInfraredIncompleteAgainstQou ...]`, QOU's flat low-energy operator catalog
strictly exceeds `27` classes and contradicts Branch I (`PhysicsSmInfraredCompleteAgainstQou`). -/
theorem branch_II_forces_gt_27_and_excludes_branch_I
    (qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount : ℕ)
    [hII : PhysicsSmInfraredIncompleteAgainstQou
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount] :
    27 < qouIrFlatTotalCount ∧
    ¬ PhysicsSmInfraredCompleteAgainstQou
        qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount := by
  have hiff :=
    physics_sm_ir_complete_iff_not_incomplete
      qouIrFlatTotalCount kerGsmNeutralKnotCount nonMarkovCentreCount
  refine ⟨hiff.2.2.mp hII, ?_⟩
  intro hI
  exact (hiff.1.mp hI) hII

/-- Constructive `(28, 1, 0)` consistency witness for `PhysicsSmInfraredIncompleteAgainstQou` (`0` global instances). -/
theorem branch_II_consistent_28_1_0 :
    PhysicsSmInfraredIncompleteAgainstQou 28 1 0 :=
  physicsSmInfraredBranches_both_consistent.2

end QOU.StandardModel.PhysicsSmInfraredIncompletenessBranchBlock
