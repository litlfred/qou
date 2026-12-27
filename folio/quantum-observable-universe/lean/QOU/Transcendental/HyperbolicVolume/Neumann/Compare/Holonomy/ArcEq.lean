import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.Holonomy.LabelDataOne

/-!
# The periods of the logarithms of a surgery: `arc_eq`

Archimedean step: T1 LabelData.arc_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **One segment of a curve.** -/
theorem LabelData.arc_eq (E : LabelData h Γ z) (b : Bool) (e : ProperSide n) :
    (linkSides h).arc (linkCochain E.L.edgeLog) b e = E.L.logLength ((linkSides h).exit b e).1 - E.L.logLength e.1 ∧
      exp ((linkSides h).arc (linkCochain (logParam z)) b e) * E.L.length e.1 = -E.L.length ((linkSides h).exit b e).1 := by
  have r3 := rot_rot_rot e.1
  cases b
  · have hd := ((linkSides h).rot e).2
    have a1 := E.L.edgeLog_eq hd
    have a2 := E.exp_mul_length hd
    change E.L.edgeLog (sideKey (rot e.1)) = E.L.logLength (rot (rot (rot e.1))) - E.L.logLength (rot (rot e.1)) at a1
    change exp (logParam z (sideKey (rot e.1))) * E.L.length (rot (rot e.1)) = -E.L.length (rot (rot (rot e.1))) at a2
    rw [r3] at a1 a2
    constructor
    · show (-1 : ℤ) • E.L.edgeLog (sideKey (rot e.1)) = E.L.logLength (rot (rot e.1)) - E.L.logLength e.1
      rw [a1, neg_one_zsmul]; ring
    · show exp ((-1 : ℤ) • logParam z (sideKey (rot e.1))) * E.L.length e.1 = -E.L.length (rot (rot e.1))
      have h0 := exp_ne_zero (logParam z (sideKey (rot e.1)))
      rw [neg_one_zsmul, exp_neg, inv_mul_eq_iff_eq_mul₀ h0]
      linear_combination a2
  · have hd := ((linkSides h).rot ((linkSides h).rot e)).2
    have a1 := E.L.edgeLog_eq hd
    have a2 := E.exp_mul_length hd
    change E.L.edgeLog (sideKey (rot (rot e.1))) = E.L.logLength (rot (rot (rot (rot e.1)))) - E.L.logLength (rot (rot (rot e.1))) at a1
    change exp (logParam z (sideKey (rot (rot e.1)))) * E.L.length (rot (rot (rot e.1))) = -E.L.length (rot (rot (rot (rot e.1)))) at a2
    rw [r3] at a1 a2
    constructor
    · show (1 : ℤ) • E.L.edgeLog (sideKey (rot (rot e.1))) = E.L.logLength (rot e.1) - E.L.logLength e.1
      rw [a1, one_zsmul]
    · show exp ((1 : ℤ) • logParam z (sideKey (rot (rot e.1)))) * E.L.length e.1 = -E.L.length (rot e.1)
      rw [one_zsmul, a2]

end QOU.HyperbolicVolume.Neumann
