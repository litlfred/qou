import QOU.Transcendental.QCalculus.ExtendedBloch.RogOfSlit

/-!
# The Rogers dilogarithm in logarithmic coordinates: `hasDerivAt_branch`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The local branch of `log` through a chosen value at `z₀`. -/
theorem hasDerivAt_branch {z₀ c z : ℂ} (h0 : z₀ ≠ 0) (hz : z / z₀ ∈ slitPlane) :
    HasDerivAt (fun w => log (w / z₀) + c) z⁻¹ z := by
  have hz0 : z ≠ 0 := by
    rintro rfl
    simp at hz
  have h := (((hasDerivAt_id z).div_const z₀).clog hz).add_const c
  convert h using 1
  all_goals (try simp only [id_eq, id])
  all_goals field_simp

end ExtendedBloch
