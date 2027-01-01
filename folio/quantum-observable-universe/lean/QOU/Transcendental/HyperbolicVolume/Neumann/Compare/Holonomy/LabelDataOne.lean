import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength

/-!
# The periods of the logarithms of a surgery: `one`

Archimedean step: T1 LabelData.one
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

theorem LabelData.one (E : LabelData h Γ z) (c : E.V) : E.m 1 c = 0 ∧ E.w 1 c = 1 := by
  have h1 := E.m_mul 1 1 c
  have h2 := E.w_mul 1 1 c
  rw [mul_one, one_smul] at h1 h2
  exact ⟨by linear_combination -h1, (mul_eq_left₀ (E.exp_m 1 c).1).1 h2.symm⟩

end QOU.HyperbolicVolume.Neumann
