import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.ReStarMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.SphDegHalf

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `sphDeg_near`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `sphDeg_near`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Maps that are close to each other have the same degree. -/
lemma sphDeg_near {f g : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (hg : ContDiff ℝ 1 g) (pf : IsPer f) (pg : IsPer g)
    (hf1 : ∀ x, ‖f x‖ = 1) (hg1 : ∀ x, ‖g x‖ = 1) (h : ∀ x, ‖f x - g x‖ ≤ 1) : sphDeg f = sphDeg g := by
  have s : ContDiff ℝ 1 fun x => star (f x) * g x := (contDiff_star (n := 1) hf).mul hg
  have ps : IsPer fun x => star (f x) * g x := fun x i => by simp only [pf x i, pg x i]
  have s1 : ∀ x, ‖star (f x) * g x‖ = 1 := fun x => by rw [norm_mul, norm_star, hf1, hg1, one_mul]
  have z := sphDeg_half s ps s1 fun x => by
    have := re_star_mul (hf1 x) (hg1 x)
    have := pow_le_one₀ (n := 2) (norm_nonneg _) (h x)
    linarith
  have m := sphDeg_mul hf s pf ps hf1 s1
  have e : (fun x => f x * (star (f x) * g x)) = g := funext fun x => by rw [← mul_assoc, mul_star_self_of_norm (hf1 x), one_mul]
  rw [e, z, add_zero] at m
  exact m.symm

end QOU.TripleLinking
