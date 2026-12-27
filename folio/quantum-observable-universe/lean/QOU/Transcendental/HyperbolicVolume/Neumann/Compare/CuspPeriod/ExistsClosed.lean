import QOU.Core.CurveCrossing
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Branch
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Holonomy

/-!
# The periods at a filled cusp: `exists_closed`

Archimedean step: T1 LabelData.exists_closed
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The holonomy of a closed curve.** -/
theorem LabelData.exists_closed (E : LabelData h Γ z) (C : (linkSides h).Curve) : ∃ δ : Γ, δ • E.v C.start.1.1 C.start.1.2.1 = E.v C.start.1.1 C.start.1.2.1 ∧
    C.eval (linkCochain E.L.edgeLog) = 2 * E.m δ (E.v C.start.1.1 C.start.1.2.1) ∧
      exp (C.eval (linkCochain (logParam z))) = E.w δ (E.v C.start.1.1 C.start.1.2.1) ^ 2 := by
  obtain ⟨δ, h1, h2, h3⟩ := E.exists_holonomy C.start C.turns C.length
  rw [C.closed] at h1 h2 h3
  exact ⟨δ, h1.symm, by rw [Sides.Curve.eval, h2, sub_self, zero_add], mul_right_cancel₀ (E.L.length_ne C.start.2) h3⟩

end QOU.HyperbolicVolume.Neumann
