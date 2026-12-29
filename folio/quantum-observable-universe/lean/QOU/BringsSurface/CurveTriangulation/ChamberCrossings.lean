/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberCurves

/-!
# The intersection numbers of the eight curves

Each number is a sum over the tables of the curves, computed by the kernel.
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open QOU.Core.AngledGluing Finset

theorem crossT_AB : ∀ o, ∀ k k' : Fin 4, ∑ j ∈ range (len true),
    sgn (turn o true k' j) * fluxT o false k (ent thT 10 (num o true k') j) =
      if k = k' then 2 else 0 := by decide +kernel

theorem crossT_AA : ∀ o, ∀ k k' : Fin 4, ∑ j ∈ range (len false),
    sgn (turn o false k' j) * fluxT o false k (ent thT 10 (num o false k') j) = 0 := by
  decide +kernel

theorem crossT_BB : ∀ o, ∀ k k' : Fin 4, ∑ j ∈ range (len true),
    sgn (turn o true k' j) * fluxT o true k (ent thT 10 (num o true k') j) = 0 := by
  decide +kernel

end QOU.Brings.ChamberTable
