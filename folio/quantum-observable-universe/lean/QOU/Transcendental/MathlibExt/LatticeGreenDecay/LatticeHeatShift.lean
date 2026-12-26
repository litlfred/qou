import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.HeatShift
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.SymbolEq
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `latticeHeat_shift`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 latticeHeat_shift
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The heat kernel at any shift, as an integral over the torus. -/
theorem latticeHeat_shift {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (t : ℝ) (v : ι → ℤ) (η : ι → ℝ) :
    latticeHeat S w t v = tilt η v * ∫ x : UnitAddTorus ι,
      mFourier v x * Complex.exp (-(t * (((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w η x))) := by
  have e : ∀ (θ : ι → ℝ) (x : UnitAddTorus ι),
      mFourier v x * Complex.exp (-(t * (((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w θ x)))
        = Complex.exp (-(t * ((∑ e ∈ S, w e : ℝ) : ℂ)))
          * (mFourier v x * Complex.exp (t * jump S w θ x)) := fun θ x => by
    rw [mul_left_comm, ← Complex.exp_add]; congr 2; ring
  simp only [latticeHeat, symbol_eq hS, e, integral_const_mul]
  rw [← heat_shift S w η t v]; ring

end LatticeGreenDecay
