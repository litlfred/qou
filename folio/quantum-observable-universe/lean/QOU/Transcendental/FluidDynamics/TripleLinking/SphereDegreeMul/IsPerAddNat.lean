import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs

/-!
# The degree of maps into the 3-sphere is additive: `add_nat`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `add_nat`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

lemma IsPer.add_nat {A : Type*} {f : E3 → A} (h : IsPer f) (i : Fin 3) (n : ℕ) (x : E3) : f (x + Pi.single i (n : ℝ)) = f x := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    rw [show x + Pi.single i ((n + 1 : ℕ) : ℝ) = (x + Pi.single i 1) + Pi.single i (n : ℝ) by
      rw [add_assoc, ← Pi.single_add]; congr 2; push_cast; ring, ih, h]

end QOU.TripleLinking
