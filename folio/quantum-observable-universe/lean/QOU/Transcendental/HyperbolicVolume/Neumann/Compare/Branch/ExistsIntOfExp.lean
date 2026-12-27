import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.DataSigns
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue

/-!
# The branches of the logarithms of a surgery: `exists_int_of_exp`

Archimedean step: T1 exists_int_of_exp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv ExtendedBloch MathlibExt.PermFourWeight

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- Two logarithms of numbers that agree up to a sign. -/
theorem exists_int_of_exp {c c₀ : ℂ} {s : ℤ} (hc : exp (c - s * (Real.pi * I)) = exp c₀) :
    ∃ k : ℤ, c = c₀ + k * (Real.pi * I) ∧ (k : ZMod 2) = s := by
  obtain ⟨j, hj⟩ := exp_eq_exp_iff_exists_int.1 hc
  refine ⟨s + 2 * j, ?_, ?_⟩
  · push_cast; linear_combination hj
  · push_cast; rw [show (2 : ZMod 2) = 0 from rfl, zero_mul, add_zero]

end QOU.HyperbolicVolume.Neumann
