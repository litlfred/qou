import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.MemTarget

/-!
# The action of `SU(3)` on the flag manifold, step 4 of 15: `mem_source`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.mem_source`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The first denominator. -/
noncomputable def den0 (g : SU 3) (u : E6) : ℂ := lin g (ptP (toC u)) 0

/-- The second denominator. -/
noncomputable def den2 (g : SU 3) (u : E6) : ℂ := lin' g (ptQ (toC u)) 2

theorem mem_source (g : SU 3) (u : E6) :
    g • chartM.symm u ∈ chartM.source ↔ den0 g u ≠ 0 ∧ den2 g u ≠ 0 :=
  (mk_mem_cellM (g * sectM (toC u))).trans (mul_sect_mem (toC u) _ _ g)

end QOU.Eightfold.ButruilleNK.Flag
