import QOU.Transcendental.QCalculus.ExtendedBloch.HasDerivAtBranch

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `exp_branch`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem exp_branch {z₀ c z : ℂ} (h0 : z₀ ≠ 0) (hz : z ≠ 0) :
    exp (log (z / z₀) + c) = z / z₀ * exp c := by
  rw [exp_add, exp_log (div_ne_zero hz h0)]

end ExtendedBloch
