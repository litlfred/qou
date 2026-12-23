import QOU.Transcendental.MathlibExt.SmoothVectorsDense.ContinuousOnOrbit

/-!
# The smooth vectors of a representation are dense, step 2 of 6: `integrableOn_orbit`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsDense`.

Archimedean step: T3 `SmoothVectors.integrableOn_orbit`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

variable {l : Measure Aˣ} {f : A → ℝ} {K : Set A}

omit [NormedAlgebra ℝ A] in
theorem integrableOn_orbit [IsFiniteMeasureOnCompacts l] (hπ : ∀ v, Continuous fun g => π g v)
    (v : H) (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x}) :
    IntegrableOn (orbit π v) K (l.map ((↑) : Aˣ → A)) := by
  have h : l.map ((↑) : Aˣ → A) K < ⊤ := by
    rw [((Units.isOpenEmbedding_val (R := A)).measurableEmbedding).map_apply]
    exact ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage' hK
      fun x hx => hKu hx).measure_lt_top
  have : IsFiniteMeasure ((l.map ((↑) : Aˣ → A)).restrict K) :=
    ⟨by rwa [Measure.restrict_apply_univ]⟩
  have h₁ := ((continuousOn_orbit hπ v).mono hKu).integrableOn_compact
    (μ := (l.map ((↑) : Aˣ → A)).restrict K) hK
  rwa [IntegrableOn, Measure.restrict_restrict hK.measurableSet, inter_self] at h₁

end MathlibExt.SmoothVectors
