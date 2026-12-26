/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.ExtToAct

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the extension: `IsMeroCocycle.map_one`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `IsMeroCocycle.map_one`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul entries_det)

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

/-- A cocycle of `SL(2, ℤ)` with values in the invertible `r × r` matrices of meromorphic functions of `(z, τ) ∈ ℂ × (ℂ ∖ ℝ)`:
`Ω_{γγ'}(z, τ) = Ω_γ(γ'(z, τ)) Ω_{γ'}(z, τ)`, equation (5). -/
def IsMeroCocycle (Ω : SL(2, ℤ) → (MatMero r offReal)ˣ) : Prop := ∀ g h, (Ω (g * h)).1 = mapEnd (slashAct h) (Ω g).1 * (Ω h).1

section

variable {Ω : SL(2, ℤ) → (MatMero r offReal)ˣ}

theorem IsMeroCocycle.map_one (h : IsMeroCocycle Ω) : Ω 1 = 1 := by
  have h1 := h 1 1
  rw [mul_one, mapEnd_congr (ψ := RingHom.id _) slashAct_one, mapEnd_id] at h1
  exact mul_eq_left.1 (Units.ext h1).symm

end

end MeroRing
