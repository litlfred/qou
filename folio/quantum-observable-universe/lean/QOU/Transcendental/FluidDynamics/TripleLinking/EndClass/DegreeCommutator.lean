import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.DegreeCommConst
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.DegreeCommEnd
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUmap

/-!
# The end of a lift determines the degrees of the loop: `degree_commutator`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `degree_commutator`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion commutatorElement

namespace QOU.TripleLinking

/-- **The degree of the commutator of two lifts.** -/
theorem degree_commutator {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} {p q b : Fin 3 → ℤ} (hf : HasDegs f q) {W V : pathGroup f}
    (hW : HasDegs (conjLoop W.1 f) p) (h0 : ∀ x, W.1 (0, x) = 1) (h1 : ∀ x, (V.1 (1, x) : ℍ[ℝ]) = expMap b f x) :
    D (closeUp ⁅W, V⁆.1) = 2 * ∑ i, b i * p i - 2 * ∑ i, b i * q i := by
  rw [← degree_comm_const hD hf hW b]
  exact degree_comm_end hD hf.umap.2.2 h0 fun u x => Subtype.ext (h1 x).symm

end QOU.TripleLinking
