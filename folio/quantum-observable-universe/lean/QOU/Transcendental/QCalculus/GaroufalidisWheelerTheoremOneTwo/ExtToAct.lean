/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.ExtToInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `ExtTo.act`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `ExtTo.act`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

variable {r : ℕ}

/-- The pullback under `γ` of a function that extends to `W'` extends to `W`, when `γ` maps `W` to `W'`. -/
theorem ExtTo.act {W W' : Set (ℂ × ℂ)} {h' : offReal ⊆ W'} (h : offReal ⊆ W) (γ : SL(2, ℤ))
    (hγ : ∀ p ∈ W, jfac γ p.2 ≠ 0 ∧ moebius γ p ∈ W') {a : MatMero r offReal} (ha : ExtTo W' h' a) :
    ExtTo W h (mapEnd (slashAct γ) a) := by
  obtain ⟨F, rfl⟩ := ha
  have g : GoodMapOn (moebius γ) W W' := fun p hp => ⟨(hγ p hp).2, goodMap_moebius γ (hγ p hp).1⟩
  refine ⟨mapEnd (comap g) F, ?_⟩
  rw [mapEnd_mapEnd, mapEnd_mapEnd]
  exact mapEnd_congr (fun a => (comap_comap g (goodMapOn_id h) a).trans (comap_comap (goodMapOn_id h') (goodMapOn_moebius γ) a).symm) F

end MeroRing
