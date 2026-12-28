import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Clausen.NegCl2Lt
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2Neg
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The integral of the logarithm of the factors: `cosF_eq`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosF_eq`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

/-- The factor `2 cos b - 2 cos x`. -/
noncomputable def cosF (b x : ℝ) : ℝ := 2 * Real.cos b - 2 * Real.cos x

theorem cosF_eq (b x : ℝ) : cosF b x = 4 * Real.sin ((x + b) / 2) * Real.sin ((x - b) / 2) := by
  rw [cosF, ← mul_sub, Real.cos_sub_cos, show (b - x) / 2 = -((x - b) / 2) by ring, Real.sin_neg,
    add_comm b x]
  ring

end MathlibExt.MurakamiYokota
