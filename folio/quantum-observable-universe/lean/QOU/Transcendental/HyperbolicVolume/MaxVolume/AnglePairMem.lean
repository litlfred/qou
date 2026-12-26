import QOU.Transcendental.HyperbolicVolume.RegularTetrahedron
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.VolChartIsMaxOnRegular

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `anglePair_mem`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `anglePair_mem`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- The first two dihedral angles of the tetrahedron of shape `z`. -/
noncomputable def anglePair (z : ℂ) : ℝ × ℝ := (tetAngle₁ z, tetAngle₂ z)

theorem anglePair_mem {z : ℂ} (hz : 0 < z.im) : anglePair z ∈ angleSimplex := by
  obtain ⟨h2, h3⟩ := tet_im_pos z hz
  have hs := tetAngles_sum_eq_pi z hz
  have a1 := arg_mem_Ioo_of_im_pos z hz
  have a2 := arg_mem_Ioo_of_im_pos _ h2
  have a3 := arg_mem_Ioo_of_im_pos _ h3
  simp only [tetAngle₁, tetAngle₂, tetAngle₃] at hs
  refine ⟨a1.1, a2.1, ?_⟩
  show z.arg + (1 / (1 - z)).arg < π
  linarith [a3.1]

end QOU.HyperbolicVolume
