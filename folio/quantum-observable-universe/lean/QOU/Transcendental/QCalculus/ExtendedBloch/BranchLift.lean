import QOU.Transcendental.QCalculus.ExtendedBloch.ExpBranch

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates: `branch_lift`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- A branch of `log` through a lift stays a lift. -/
theorem branch_lift {z₀ c z : ℂ} (h0 : z₀ ≠ 0) (hz : z ≠ 0) {p : ℤ}
    (hc : c = log z₀ + p * (Real.pi * I)) :
    ∃ n : ℤ, log (z / z₀) + c = log z + n * (Real.pi * I) := by
  have h : exp (log (z / z₀) + log z₀) = exp (log z) := by
    rw [exp_branch h0 hz, exp_log h0, exp_log hz, div_mul_cancel₀ _ h0]
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp h
  refine ⟨2 * n + p, ?_⟩
  rw [hc, ← add_assoc, hn]
  push_cast
  ring

end ExtendedBloch
