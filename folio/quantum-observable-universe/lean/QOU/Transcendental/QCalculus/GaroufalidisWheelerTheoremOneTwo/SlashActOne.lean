/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.GoodMapOnMoebius

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `slashAct_one`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `slashAct_one`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

/-- The right action `F|γ = F ∘ γ` on the meromorphic functions on `ℂ × (ℂ ∖ ℝ)`. -/
noncomputable def slashAct (γ : SL(2, ℤ)) : Mero offReal →+* Mero offReal := comap (goodMapOn_moebius γ)

theorem slashAct_one (a : Mero offReal) : slashAct 1 a = a :=
  (comap_congr (goodMapOn_moebius 1) (goodMapOn_id subset_rfl) (fun _ _ => Eventually.of_forall moebius_one) a).trans (comap_id a)

end MeroRing
