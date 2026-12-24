import QOU.Transcendental.HyperbolicVolume.Height.VolAboveSphere
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The height integral over a fan: `vol_above'`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `vol_above'`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

/-- `vol_above` for shadows in the closed disc. -/
theorem vol_above' {o : ℂ} {R : ℝ} {S : Set ℂ} (hS : MeasurableSet S)
    (hSR : S ⊆ Metric.closedBall o R) :
    H3.vol (above o R S) = ∫⁻ w in S, heightDensity o R w := by
  have hsplit : above o R S = above o R (S ∩ Metric.ball o R) ∪ above o R (S ∩ Metric.sphere o R) := by
    ext p; simp only [above, mem_union, mem_setOf_eq, mem_inter_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have := hSR h1
      rw [Metric.mem_closedBall] at this
      rcases this.lt_or_eq with h | h
      · exact Or.inl ⟨⟨h1, h⟩, h2⟩
      · exact Or.inr ⟨⟨h1, h⟩, h2⟩
    · rintro (⟨⟨h1, _⟩, h2⟩ | ⟨⟨h1, _⟩, h2⟩) <;> exact ⟨h1, h2⟩
  have hnull : H3.vol (above o R (S ∩ Metric.sphere o R)) = 0 :=
    vol_above_sphere o R inter_subset_right
  have hle : H3.vol (above o R S) = H3.vol (above o R (S ∩ Metric.ball o R)) := by
    apply le_antisymm
    · rw [hsplit]; exact (measure_union_le _ _).trans (by rw [hnull, add_zero])
    · exact measure_mono (fun p hp => ⟨hp.1.1, hp.2⟩)
  rw [hle, vol_above (hS.inter Metric.isOpen_ball.measurableSet) inter_subset_right]
  apply setLIntegral_congr
  have : (S ∩ Metric.ball o R : Set ℂ) =ᵐ[volume] (S ∩ Metric.ball o R ∪ S ∩ Metric.sphere o R : Set ℂ) :=
    (union_ae_eq_left_of_ae_eq_empty (ae_eq_empty.mpr (measure_mono_null inter_subset_right
      (Measure.addHaar_sphere volume o R)))).symm
  refine this.trans (Filter.EventuallyEq.of_eq ?_)
  ext w
  constructor
  · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
  · intro h
    have := hSR h
    rw [Metric.mem_closedBall] at this
    rcases this.lt_or_eq with h' | h'
    · exact Or.inl ⟨h, h'⟩
    · exact Or.inr ⟨h, h'⟩

end QOU.HyperbolicVolume
