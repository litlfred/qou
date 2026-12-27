import QOU.Transcendental.QCalculus.ExtendedBloch.DilogReflect

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `pi_I_sq`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem pi_I_sq : ((Real.pi : ℂ) * I) * (Real.pi * I) = -(Real.pi : ℂ) ^ 2 := by
  linear_combination (Real.pi : ℂ) ^ 2 * I_sq

end ExtendedBloch
