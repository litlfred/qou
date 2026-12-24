import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.IsPerAddInt

/-!
# The degree of maps into the 3-sphere is additive: `exists_cube`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `exists_cube`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

/-- Every point is a translate of a point of the unit cube. -/
lemma IsPer.exists_cube {A : Type*} (x : E3) : ∃ y ∈ Icc (0 : E3) 1, ∃ c : E3, x = y + c ∧
    ∀ {f : E3 → A}, IsPer f → ∀ z, f (z + c) = f z := by
  refine ⟨fun i => Int.fract (x i), ⟨fun i => Int.fract_nonneg _, fun i => (Int.fract_lt_one _).le⟩, fun i => (⌊x i⌋ : ℝ), ?_, ?_⟩
  · ext i; simp
  · intro f h z
    have e : (fun i => (⌊x i⌋ : ℝ) : E3) = Pi.single 0 (⌊x 0⌋ : ℝ) + Pi.single 1 (⌊x 1⌋ : ℝ) + Pi.single 2 (⌊x 2⌋ : ℝ) := by
      ext i; fin_cases i <;> simp
    rw [e, ← add_assoc, ← add_assoc, h.add_int, h.add_int, h.add_int]

end QOU.TripleLinking
