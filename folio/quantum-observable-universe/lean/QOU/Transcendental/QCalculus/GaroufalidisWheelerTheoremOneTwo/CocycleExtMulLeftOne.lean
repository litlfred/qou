/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.CocycleExtMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the extension: `CocycleExt.mul_left_one`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `CocycleExt.mul_left_one`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

section

variable {Ω : SL(2, ℤ) → (MatMero r offReal)ˣ}

/-- The step when the left factor has the value `1`. -/
theorem CocycleExt.mul_left_one (hΩ : IsMeroCocycle Ω) {g h : SL(2, ℤ)} (hg : Ω g = 1) (hh : CocycleExt Ω h) (hs : halfDom (g * h) ⊆ halfDom h) : CocycleExt Ω (g * h) := by
  unfold CocycleExt; rw [hΩ g h, hg]
  exact (ExtTo.one _ _).act _ h (W' := Set.univ) (h' := Set.subset_univ _) (fun p hp => ⟨jfac_ne (hs hp), trivial⟩) |>.mul (hh.mono _ hs)

end

end MeroRing
