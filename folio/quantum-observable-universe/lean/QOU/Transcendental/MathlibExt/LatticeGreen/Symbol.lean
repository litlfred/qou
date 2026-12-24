import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Fourier.AddCircleMulti

/-!
# The symbol and the Green function of a lattice walk

The walk on `ℤ^ι` steps by `e ∈ S` with weight `w e`. Its symbol is `∑ w e (1 - cos 2π e·x)`, and
its Green function is the Fourier integral of the inverse of the symbol.

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 green
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι]

/-- The symbol of the walk with weights `w` on the steps `S`. -/
noncomputable def symbol (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (x : UnitAddTorus ι) : ℝ :=
  ∑ e ∈ S, w e * (1 - (mFourier e x).re)

/-- The Green function of the walk with weights `w` on the steps `S`. -/
noncomputable def green (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (v : ι → ℤ) : ℝ :=
  ∫ x : UnitAddTorus ι, (mFourier v x).re * (symbol S w x)⁻¹

end LatticeGreen
