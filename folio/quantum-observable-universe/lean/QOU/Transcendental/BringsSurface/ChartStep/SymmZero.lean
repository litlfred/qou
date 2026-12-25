import QOU.Transcendental.MathlibExt.GermStabiliserCyclicReal
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# `ChartStep`, step 1 of 3: `symm_zero`

Split from `QOU.Transcendental.BringsSurface.ChartStep` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 symm_zero
-/

namespace QOU.RiemannSurface.ChartStep
open Filter Topology
open GermStabiliserCyclic
variable {M : Type*} [TopologicalSpace M] {G : Type*} [Group G] [MulAction G M]
  [ContinuousConstSMul G M]
  (φ : OpenPartialHomeomorph M ℂ) (p : M) (hp : p ∈ φ.source) (hφp : φ p = 0)

include hp hφp in
theorem symm_zero : φ.symm 0 = p := by rw [← hφp, φ.left_inv hp]
end QOU.RiemannSurface.ChartStep
