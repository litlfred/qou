import QOU.Transcendental.BringsSurface.ChartStep
import QOU.Transcendental.MathlibExt.GermStabiliserCyclicReal
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# `ChartStep`, step 3 of 3: `isCyclic_stabilizer_of_chart`

Split from `QOU.Transcendental.BringsSurface.ChartStep` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isCyclic_stabilizer_of_chart
-/

namespace QOU.RiemannSurface.ChartStep
open Filter Topology
open GermStabiliserCyclic
variable {M : Type*} [TopologicalSpace M] {G : Type*} [Group G] [MulAction G M]
  [ContinuousConstSMul G M]
  (φ : OpenPartialHomeomorph M ℂ) (p : M) (hp : p ∈ φ.source) (hφp : φ p = 0)

include hp hφp in
/-- **Point stabilisers of a finite holomorphic action are cyclic.** -/
theorem isCyclic_stabilizer_of_chart [Finite G]
    (hhol : ∀ g ∈ MulAction.stabilizer G p, ∀ᶠ z in 𝓝 (0 : ℂ),
      DifferentiableAt ℂ (fun z => φ (g • φ.symm z)) z)
    (hloc : ∀ g ∈ MulAction.stabilizer G p, (∀ᶠ y in 𝓝 p, g • y = y) → g = 1) :
    IsCyclic (MulAction.stabilizer G p) := by
  haveI : Fintype (MulAction.stabilizer G p) := Fintype.ofFinite _
  haveI : ContinuousConstSMul (MulAction.stabilizer G p) M :=
    ⟨fun g => continuous_const_smul (g : G)⟩
  exact isCyclic_of_chart (G := MulAction.stabilizer G p) φ p hp hφp
    (fun g => g.2) (fun g => hhol g.1 g.2) (fun g hg => Subtype.ext (hloc g.1 g.2 hg))

end QOU.RiemannSurface.ChartStep
