import QOU.Transcendental.MathlibExt.SmoothVectorsDense.IntegrableSmulApply

/-!
# The smooth vectors of a representation are dense, step 5 of 6: `smoothing_mem`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsDense`.

Archimedean step: T3 `SmoothVectors.smoothing_mem`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

variable {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

/-- **The mean of an orbit with a smooth weight is a smooth vector.** -/
theorem smoothing_mem [FiniteDimensional ℝ A] [CompleteSpace H] [IsFiniteMeasureOnCompacts l]
    [l.IsMulLeftInvariant] (hπ : ∀ v, Continuous fun g => π g v) (v : H) (hf : ContDiff ℝ ∞ f)
    (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x}) (hfK : ∀ x, x ∉ K → f x = 0) :
    smoothing π l f v ∈ smoothVectors π := by
  have := borelSpace_units (A := A)
  refine (contDiffOn_integral_translate (l := l) hπ v hf hK hKu hfK).congr fun y ⟨g, hg⟩ => ?_
  rw [← hg, orbit_coe, smoothing,
    ← (π g).integral_comp_comm (integrable_smul_apply hπ v hf.continuous hK hKu hfK),
    ← integral_mul_left_eq_self (fun w : Aˣ => f (Ring.inverse (g : A) * w) • π w v) g]
  refine integral_congr_ae (Filter.Eventually.of_forall fun w => ?_)
  change π g (f w • π w v) = f (Ring.inverse (g : A) * ↑(g * w)) • π (g * w) v
  rw [Ring.inverse_unit, Units.val_mul, Units.inv_mul_cancel_left, map_smul, map_mul]
  rfl

end MathlibExt.SmoothVectors
