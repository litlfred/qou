/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cutting.ArcsUnionNil

/-!
# Cutting a Jordan domain along finitely many arcs: `arcsUnion_cons`

One step of `QOU.Transcendental.MathlibExt.Rado.Cutting`.

Archimedean step: T3 `arcsUnion_cons`
-/

namespace MathlibExt.Rado

open Set Schoenflies

theorem arcsUnion_cons (a : Set Plane × Plane × Plane) (L : List (Set Plane × Plane × Plane)) :
    arcsUnion (a :: L) = arcsUnion L ∪ a.1 := by
  ext z; simp [arcsUnion, or_comm]

end MathlibExt.Rado
