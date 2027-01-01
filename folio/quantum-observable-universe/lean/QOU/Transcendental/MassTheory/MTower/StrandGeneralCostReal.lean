import QOU.Transcendental.MassTheory.MTower.StrandGeneralCostReal.CostRemainder
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds

/-!
# The general binding cost, summed over all colours

**Human statement.** For one coloured strand of degree two and the present slot function, the sum over all colours is the
present binding cost `towerMassS`. Convergence and the error bound at every degree are in the
imported files.

Archimedean step: T2 tsum_strandCost_two

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open QOU.MTower.ColourFidelity

theorem tsum_strandCost_two {q : ℝ} (hq : 1 < q) (x : ℕ → ℝ) :
    ∑' l : StrandColour 2, strandWeight q q⁻¹ 2 l * (slotF q (x (l 0)) - slotF q 1) =
      towerMassS q x := by
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hh : IsUnit (q - q⁻¹) := (sub_pos.2 (hi.trans hq)).ne'.isUnit
  refine (tsum_congr fun l => ?_).trans ((Equiv.funUnique (Fin 1) ℕ).tsum_eq
    fun j => colourWeight q q⁻¹ j * (slotF q (x j) - slotF q 1))
  rw [strandWeight_two hh]
  rfl

end QOU.MTower.StrandBindingCost
