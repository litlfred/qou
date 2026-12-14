import QOU.Transcendental.MassTheory.TowerHeightAttack.GeomDecompLevel

/-!
# `TowerHeightAttack`, step 2 of 6: `geomDecomp_total`

Split from `QOU.Transcendental.MassTheory.TowerHeightAttack` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TowerHeightAttack.lean`.

Archimedean step: T3 geomDecomp_total
-/

namespace QOU.Archimedean.TowerHeight
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

@[simp] theorem geomDecomp_total (tower : QOU.Torsion.RecursiveBraneTower)
    (s r : ℝ) (hs : 0 < s) (hr0 : 0 ≤ r) (hr1 : r < 1) :
    (geomDecomp tower s r hs hr0 hr1).totalVolume = s * (1 - r)⁻¹ := rfl

end QOU.Archimedean.TowerHeight
