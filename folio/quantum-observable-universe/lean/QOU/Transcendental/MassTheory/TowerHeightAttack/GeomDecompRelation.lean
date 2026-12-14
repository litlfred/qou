import QOU.Transcendental.MassTheory.TowerHeightAttack.RelationDoesNotForceClosure

/-!
# `TowerHeightAttack`, step 4 of 6: `geomDecomp_relation`

Split from `QOU.Transcendental.MassTheory.TowerHeightAttack` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TowerHeightAttack.lean`.

Archimedean step: T1 geomDecomp_relation
-/

namespace QOU.Archimedean.TowerHeight
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- The same counterexample packaged as two genuine `VolumeTowerDecomposition`s
over one brane tower — every level non-zero, totals satisfying `3·A − 2·B = 0`.

Stated with a *single* universe-carrying binder (`tower`) and both
decompositions derived from it, per §7d U4. -/
theorem geomDecomp_relation (tower : QOU.Torsion.RecursiveBraneTower) :
    (∀ n, (geomDecomp tower 1 (1/2) one_pos (by norm_num) (by norm_num)
             ).levelContribution n ≠ 0) ∧
    (∀ n, (geomDecomp tower 2 (1/3) two_pos (by norm_num) (by norm_num)
             ).levelContribution n ≠ 0) ∧
    3 * (geomDecomp tower 1 (1/2) one_pos (by norm_num) (by norm_num)).totalVolume
      - 2 * (geomDecomp tower 2 (1/3) two_pos (by norm_num) (by norm_num)).totalVolume
      = 0 := by
  refine ⟨fun n => ?_, fun n => ?_, ?_⟩
  · simp only [geomDecomp_level, one_mul]; positivity
  · simp only [geomDecomp_level]; positivity
  · simp only [geomDecomp_total]; norm_num

end QOU.Archimedean.TowerHeight
