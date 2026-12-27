import QOU.Transcendental.QCalculus.ExtendedBloch.SlitOr

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `dilogP_of_slit`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-! ### The Rogers dilogarithm on the split plane -/

/-- `Li₂(z) = −∫₀ᶻ log(1−t)/t dt` on the split plane: the integral off `[1,∞)`, and its
boundary value from the chosen side on `(1,∞)`. -/
noncomputable def dilogP (w : SplitPlane) : ℂ :=
  if w.z ∈ notCut then cLiTwoExt w.z
  else (Real.pi : ℂ) ^ 2 / 6 - w.logz * w.log1z - cLiTwoExt (1 - w.z)

theorem dilogP_of_slit {w : SplitPlane} (h : w.z ∈ slitPlane) :
    dilogP w = (Real.pi : ℂ) ^ 2 / 6 - w.logz * w.log1z - cLiTwoExt (1 - w.z) := by
  unfold dilogP
  split_ifs with hc
  · rw [w.logz_eq h, w.log1z_eq hc]
    linear_combination dilog_reflect ⟨h, hc⟩
  · rfl

end ExtendedBloch
