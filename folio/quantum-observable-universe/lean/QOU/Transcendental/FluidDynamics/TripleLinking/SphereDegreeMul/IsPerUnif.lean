import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.IsPerExistsCube

/-!
# The degree of maps into the 3-sphere is additive: `unif`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `unif`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

/-- A continuous periodic map is uniformly continuous. -/
lemma IsPer.unif {f : E3 → F} (h : IsPer f) (hc : Continuous f) {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ x y, dist y x < δ → dist (f y) (f x) < ε := by
  obtain ⟨δ, hδ, H⟩ := Metric.uniformContinuousOn_iff.1
    ((isCompact_Icc (a := (fun _ => -1 : E3)) (b := fun _ => 2)).uniformContinuousOn_of_continuous hc.continuousOn) ε hε
  refine ⟨min δ 1, lt_min hδ one_pos, fun x y hxy => ?_⟩
  obtain ⟨z, hz, c, rfl, hp⟩ := IsPer.exists_cube (A := F) x
  have e : y = (y - c) + c := by abel
  have hd : dist (y - c) z = dist y (z + c) := by rw [dist_eq_norm, dist_eq_norm]; congr 1; abel
  rw [e, hp h, hp h]
  have h1 : ∀ i, |(y - c) i - z i| < 1 := fun i => by
    have := (dist_pi_lt_iff one_pos).1 (hd.trans_lt (hxy.trans_le (min_le_right _ _))) i
    rwa [Real.dist_eq] at this
  refine H _ ⟨fun i => ?_, fun i => ?_⟩ _ ⟨fun i => ?_, fun i => ?_⟩ (hd.trans_lt (hxy.trans_le (min_le_left _ _)))
  · have := abs_lt.1 (h1 i); have := hz.1 i; simp only [Pi.zero_apply] at *; linarith
  · have := abs_lt.1 (h1 i); have := hz.2 i; simp only [Pi.one_apply] at *; linarith
  · have := hz.1 i; simp only [Pi.zero_apply] at *; linarith
  · have := hz.2 i; simp only [Pi.one_apply] at *; linarith

end QOU.TripleLinking
