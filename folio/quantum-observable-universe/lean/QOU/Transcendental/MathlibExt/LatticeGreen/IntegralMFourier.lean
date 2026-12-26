import QOU.Transcendental.MathlibExt.LatticeGreen.AeNeZero
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.MeasureTheory.Group.Integral

/-!
# The integral of a character

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 integral_mFourier
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Orthogonality: a nontrivial character has integral `0`. -/
theorem integral_mFourier (v : ι → ℤ) :
    ∫ x : UnitAddTorus ι, mFourier v x = if v = 0 then (1 : ℂ) else 0 := by
  haveI : (volume : Measure (UnitAddTorus ι)).IsAddHaarMeasure :=
    inferInstanceAs (Measure.pi fun _ : ι => (volume : Measure UnitAddCircle)).IsAddHaarMeasure
  split_ifs with h
  · subst h
    have : (volume : Measure (UnitAddTorus ι)).real univ = 1 := by
      simp [Measure.real, volume_pi]
    simp [mFourier_zero, this]
  · obtain ⟨j, hj⟩ := Function.ne_iff.1 h
    set a : UnitAddTorus ι := Pi.single j (((1 : ℝ) / 2 / v j : ℝ) : UnitAddCircle)
    have ha : ∀ x, mFourier v (x + a) = -mFourier v x := fun x => by
      change ∏ i, fourier (v i) (x i + a i) = -∏ i, fourier (v i) (x i)
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j),
        ← Finset.mul_prod_erase _ _ (Finset.mem_univ j), ← neg_mul]
      congr 1
      · simp only [a, Pi.single_eq_same]
        exact fourier_add_half_inv_index hj one_pos (x j)
      · refine Finset.prod_congr rfl fun i hi => ?_
        simp [a, Pi.single_eq_of_ne (Finset.ne_of_mem_erase hi)]
    have := integral_add_right_eq_self (μ := (volume : Measure (UnitAddTorus ι)))
      (fun x => mFourier v x) a
    simp only [ha, integral_neg] at this
    linear_combination (-1 / 2 : ℂ) * this

end LatticeGreen
