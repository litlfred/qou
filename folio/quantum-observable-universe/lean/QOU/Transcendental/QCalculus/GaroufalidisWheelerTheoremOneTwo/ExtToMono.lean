/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.ExtToMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `ExtTo.mono`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `ExtTo.mono`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

variable {r : ℕ}

theorem ExtTo.mono {W W' : Set (ℂ × ℂ)} {h : offReal ⊆ W} (h' : offReal ⊆ W') (hW : W' ⊆ W) {a : MatMero r offReal}
    (ha : ExtTo W h a) : ExtTo W' h' a := by
  obtain ⟨F, rfl⟩ := ha
  exact ⟨mapEnd (meroRes hW) F, (mapEnd_mapEnd _ _ F).trans (mapEnd_congr (φ := (meroRes h').comp (meroRes hW)) (ψ := meroRes h) (fun a => comap_comap (goodMapOn_id hW) (goodMapOn_id h') a) F)⟩

end MeroRing
