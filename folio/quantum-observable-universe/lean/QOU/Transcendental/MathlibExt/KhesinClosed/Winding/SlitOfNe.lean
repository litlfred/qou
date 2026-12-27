import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarExistsInt

/-!
# The variation of the angle along a curve in the circle: `slit_of_ne`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 slit_of_ne
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma slit_of_ne {z : Circle} (hz : (z : ℂ) ≠ -1) : (z : ℂ) ∈ Complex.slitPlane := by
  rw [Complex.mem_slitPlane_iff_arg]
  refine ⟨fun h => hz ?_, z.coe_ne_zero⟩
  rw [← Circle.exp_arg z, Circle.coe_exp, h, Complex.exp_pi_mul_I]

end MathlibExt.KhesinClosed
