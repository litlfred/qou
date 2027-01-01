import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.FacZero

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 6 of 36: `contDiff_fac`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.contDiff_fac`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

theorem contDiff_fac : ContDiff ℝ ∞ facE := by
  have h : ContDiff ℝ ∞ fun u : E6 => aff u ⬝ᵥ aff u := by
    simp only [aff_dot_aff]
    exact contDiff_const.add (dotE.contDiff.clm_apply contDiff_id)
  exact (h.sqrt fun u => (aff_pos u).ne').inv fun u => (Real.sqrt_pos.mpr (aff_pos u)).ne'

end QOU.Eightfold.ButruilleNK.S6
