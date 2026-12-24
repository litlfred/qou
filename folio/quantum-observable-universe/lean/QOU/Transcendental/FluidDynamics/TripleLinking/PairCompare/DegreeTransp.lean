import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare.Defs

/-!
# The composition law for two pairs of curves: `degree_transp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare`.

Archimedean step: T2 `degree_transp`

-- Ref: [dgkmsv2009] §5; [milnor1954] J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The degree does not change under the conjugation. -/
lemma degree_transp {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f f' : E3 → ℍ[ℝ]} {V : C(E3, UQ)} (pV : ∀ (x : E3) (i : Fin 3), V (x + Pi.single i 1) = V x)
    (hV : ∀ x, (V x : ℍ[ℝ]) * f' x = f x * V x) {M : pathGroup f'} (hM : M ∈ loopGroup f') :
    pathTransport V pV hV M ∈ loopGroup f ∧ D (closeUp (pathTransport V pV hV M).1) = D (closeUp M.1) := by
  refine ⟨⟨fun x => ?_, fun x => ?_⟩, ?_⟩
  · show V x * M.1 (0, x) * (V x)⁻¹ = 1; rw [hM.1, mul_one, mul_inv_cancel]
  · show V x * M.1 (1, x) * (V x)⁻¹ = 1; rw [hM.2, mul_one, mul_inv_cancel]
  · exact hD.conj (v := fun x => (V x : ℍ[ℝ])) ⟨continuous_subtype_val.comp V.continuous, fun x i => by simp only [pV], fun x => UQ.norm _⟩
      (uMap_closeUp M.2.1 fun x => (hM.1 x).trans (hM.2 x).symm)

end QOU.TripleLinking
