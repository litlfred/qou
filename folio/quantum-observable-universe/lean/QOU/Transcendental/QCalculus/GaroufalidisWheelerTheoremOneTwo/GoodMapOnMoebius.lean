/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.GoodMapMoebius

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `goodMapOn_moebius`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `goodMapOn_moebius`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

theorem goodMapOn_moebius (γ : SL(2, ℤ)) : GoodMapOn (moebius γ) offReal offReal := fun p hp => by
  have hj := jfac_ne (offReal_subset γ hp)
  exact ⟨fun h => hp (by rw [← im_actT γ]; exact mul_eq_zero_of_left h _), goodMap_moebius γ hj⟩

end MeroRing
