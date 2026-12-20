import BraidKnotOctonion.PLStar
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `PLMapsTopology`, step 1 of 8: `continuous_affineMap`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMapsTopology` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuous_affineMap
-/

set_option autoImplicit false

/-!
# Topological and finite-dimensional Archimedean properties of PL maps and complexes (`qou-dk7p`)

Transcendental/topological companion of the ordered-field PL core (`PLMaps`, `PLTriangulation`,
`PLRegularNbhd`, `PLConeMap`, `PLStar`), isolating all `TopologicalSpace`, `NormedSpace ℝ`,
`IsClosed`, `IsCompact`, `nhds`, `Continuous`, and `Homeomorph` constructions behind
`QOU/Transcendental/BraidKnotOctonion/`.
-/

namespace QOU.MathlibExt.PL

open Set Geometry Finset Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- Every affine map on a finite-dimensional real normed space is continuous. -/
lemma continuous_affineMap [FiniteDimensional ℝ E] (A : E →ᵃ[ℝ] F) : Continuous A := by
  have heq : (A : E → F) = fun x => A.linear x + A 0 := funext (affine_apply_eq ℝ A)
  rw [heq]
  exact A.linear.continuous_of_finiteDimensional.add continuous_const
end QOU.MathlibExt.PL
