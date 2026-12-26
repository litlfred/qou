import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.CloseUpCommConst
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUmap
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeStar

/-!
# The end of a lift determines the degrees of the loop: `degree_comm_const`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `degree_comm_const`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion commutatorElement

namespace QOU.TripleLinking

/-- The commutator with a constant path. -/
lemma degree_comm_const {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} {p q : Fin 3 → ℤ} (hf : HasDegs f q) {W : pathGroup f}
    (hW : HasDegs (conjLoop W.1 f) p) (b : Fin 3 → ℤ) :
    D (closeUp ⁅W, commPath (uMap_expMap b hf.umap.1 hf.umap.2.1 hf.umap.2.2) fun _ => circ_comm _ _ _⁆.1) = 2 * ∑ i, b i * p i - 2 * ∑ i, b i * q i := by
  have u1 := uMap_expMap b hf.umap.1 hf.umap.2.1 hf.umap.2.2
  have u2 := uMap_expMap b hW.umap.1 hW.umap.2.1 hW.umap.2.2
  rw [← hf.degree hD b, ← hW.degree hD b, sub_eq_add_neg, ← hD.star u1, ← hD.mul u2 u1.star]
  exact congrArg D (funext fun x => closeUp_comm_const hf.umap.1 hf.umap.2.1 hf.umap.2.2 W b x)

end QOU.TripleLinking
