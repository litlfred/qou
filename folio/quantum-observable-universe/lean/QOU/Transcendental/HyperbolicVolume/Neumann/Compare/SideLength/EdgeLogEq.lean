import QOU.Core.RotFaceFacts
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue

/-!
# The sides of the vertex links: `edgeLog_eq`

Archimedean step: T1 TileLabels.edgeLog_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- The logarithm of the length of a side. -/
noncomputable def TileLabels.logLength (L : TileLabels G) (d : Side n) : ℂ :=
  L.c d.1 (.v (rotFace d.2.1 d.2.2)) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2))) - L.c d.1 (.v d.2.1) (.v (rotFace d.2.1 d.2.2)) -
    L.c d.1 (.v d.2.1) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2)))

/-- The length of a side, as a complex number. -/
noncomputable def TileLabels.length (L : TileLabels G) (d : Side n) : ℂ :=
  labelP (L.x d.1) (.v (rotFace d.2.1 d.2.2)) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2))) / (labelP (L.x d.1) (.v d.2.1) (.v (rotFace d.2.1 d.2.2)) *
    labelP (L.x d.1) (.v d.2.1) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2))))

theorem TileLabels.edgeLog_eq (L : TileLabels G) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    L.edgeLog (sideKey d) = L.logLength (rot (rot d)) - L.logLength (rot d) := by
  obtain ⟨i, a, k⟩ := d
  have h01 := L.symm i (.v 0) (.v 1)
  have h02 := L.symm i (.v 0) (.v 2)
  have h03 := L.symm i (.v 0) (.v 3)
  have h12 := L.symm i (.v 1) (.v 2)
  have h13 := L.symm i (.v 1) (.v 3)
  have h23 := L.symm i (.v 2) (.v 3)
  fin_cases a <;> fin_cases k <;> first | exact absurd rfl hd | skip
  all_goals
    simp [TileLabels.edgeLog, TileLabels.logLength, sideKey, rot, rotFace, edgeLabel, h01, h02, h03, h12, h13, h23]
    ring

end QOU.HyperbolicVolume.Neumann
