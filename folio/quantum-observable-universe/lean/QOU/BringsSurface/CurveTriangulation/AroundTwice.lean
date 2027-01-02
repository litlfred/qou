/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberCrossing
import QOU.BringsSurface.CurveTriangulation.ChamberCurves

/-!
# Two steps around a corner of order 5
-/

set_option autoImplicit false

open QOU.Core.AngledGluing

namespace QOU.Brings.ChamberTable

theorem around_around (o : Bool) (i : Fin 240) : ((sides o).around ((sides o).around (i, 0))).1 =
    if sg i = o then nb 2 (nb 1 i) else nb 1 (nb 2 i) := by
  cases o <;> cases h : sg i <;>
    simp [Sides.around, sides, sg_nb, h]

end QOU.Brings.ChamberTable
