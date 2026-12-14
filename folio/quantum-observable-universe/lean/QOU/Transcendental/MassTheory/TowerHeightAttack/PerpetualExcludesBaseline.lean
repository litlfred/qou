import QOU.Transcendental.MassTheory.TowerHeightAttack.GeomDecompRelation

/-!
# `TowerHeightAttack`, step 5 of 6: `perpetual_excludes_baseline`

Split from `QOU.Transcendental.MassTheory.TowerHeightAttack` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TowerHeightAttack.lean`.

Archimedean step: T3 perpetual_excludes_baseline
-/

namespace QOU.Archimedean.TowerHeight
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- **No `CSEvaluationFaithful` over a perpetual tower can use a
`baselineDecomposition`.**

`baselineDecomposition` sets `Φ_n = 0` for `n ≥ 1` — a tower closed at height
`0`. Faithfulness over a perpetual tower forces every `Φ_n ≠ 0`. The two are
contradictory, so the corpus's only concrete decompositions
(`volumeTowerDecomp_4_1/5_2/B3`, all baseline) cannot instantiate step 3 of the
contrapositive. -/
theorem perpetual_excludes_baseline
    (csf : CSEvaluationFaithful)
    (h_tower : ∀ n, Nonempty (csf.ylc.obstructionClass n))
    (tower : QOU.Torsion.RecursiveBraneTower) (vol : ℝ) (hvol : 0 < vol)
    (hbase : csf.vtd = baselineDecomposition tower vol hvol) : False := by
  have h := QOU.Archimedean.infinitely_many_nonzero csf h_tower 1
  rw [hbase] at h
  exact h (by simp [baselineDecomposition])

end QOU.Archimedean.TowerHeight
