import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.IsPerAddNat

/-!
# The degree of maps into the 3-sphere is additive: `add_int`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `add_int`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

lemma IsPer.add_int {A : Type*} {f : E3 → A} (h : IsPer f) (i : Fin 3) (n : ℤ) (x : E3) : f (x + Pi.single i (n : ℝ)) = f x := by
  obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
  · exact_mod_cast h.add_nat i k x
  · rw [← h.add_nat i k (x + _), add_assoc, ← Pi.single_add]; simp

end QOU.TripleLinking
