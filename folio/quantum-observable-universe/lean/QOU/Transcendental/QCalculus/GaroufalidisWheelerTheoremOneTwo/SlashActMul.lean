/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.IsOpenOffReal

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `slashAct_mul`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `slashAct_mul`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

theorem slashAct_mul (g h : SL(2, ℤ)) (a : Mero offReal) : slashAct (g * h) a = slashAct h (slashAct g a) := by
  unfold slashAct
  rw [comap_comap]
  exact comap_congr _ _ (fun p hp => Filter.mem_of_superset (isOpen_offReal.mem_nhds hp) fun x hx => moebius_mul g h (jfac_ne (offReal_subset h hx))) a

end MeroRing
