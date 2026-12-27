import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.EquiJn

/-!
# Random curves that are spread out over the manifold: `Scatter.jn`

One step towards `Scatter.mean_dbl`; see `RandomLoops.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z Z' : Type*} [MeasurableSpace Z] [MeasurableSpace Z'] {P : Measure Z} {P' : Measure Z'}
  {ν : Measure M} {S S' : Type*}

/-- A family of random curves that is spread out over the manifold. -/
structure Scatter (I : ModelWithCorners ℝ KhesinCorrected.E3 H) {M : Type*} [MetricSpace M]
    [ChartedSpace H M] [MeasurableSpace M] {Z : Type*} [MeasurableSpace Z] (P : Measure Z)
    (ν : Measure M) {S : Type*} (a : S → Z → ℝ → M) : Prop where
  smooth : ∀ p z, PiecewiseC1 I (a p z) 1
  meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => a p z t
  spread : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A →
    P {z | a p z t ∈ A} ≤ C * ν A
  speed : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ p z, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
    ℓ (a p z t) (vel (a p z) t) ≤ C
  equi : ∀ ε > 0, ∃ δ > 0, ∀ p z, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
    dist (a p z s) (a p z t) < ε

variable {a b : S → Z → ℝ → M}

/-- **Joining two families.** -/
theorem Scatter.jn (ha : Scatter I P ν a) (hb : Scatter I P ν b) (h : ∀ p z, a p z 1 = b p z 0) :
    Scatter I P ν fun p z => jn (a p z) (b p z) where
  smooth := fun p z => piecewiseC1_jn (ha.smooth p z) (hb.smooth p z) (h p z)
  meas := fun p t ht => by
    rcases le_or_gt t (1 / 2) with h1 | h1
    · simp_rw [jn_left _ _ h1]
      exact ha.meas p _ ⟨by linarith [ht.1], by linarith⟩
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h1)]
      exact hb.meas p _ ⟨by linarith, by linarith [ht.2]⟩
  spread := by
    obtain ⟨C, hC, h1⟩ := ha.spread
    obtain ⟨D, hD, h2⟩ := hb.spread
    refine ⟨max C D, (max_lt hC.lt_top hD.lt_top).ne, fun p t ht A hA => ?_⟩
    rcases le_or_gt t (1 / 2) with h3 | h3
    · simp_rw [jn_left _ _ h3]
      exact (h1 p _ ⟨by linarith [ht.1], by linarith⟩ A hA).trans
        (mul_le_mul_right' (le_max_left _ _) _)
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h3)]
      exact (h2 p _ ⟨by linarith, by linarith [ht.2]⟩ A hA).trans
        (mul_le_mul_right' (le_max_right _ _) _)
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    obtain ⟨D, hD, h2⟩ := hb.speed ℓ hℓ
    exact ⟨2 * (C + D), by positivity, fun p z =>
      speed_jn hℓ (ha.smooth p z) (hb.smooth p z) hC hD (h1 p z) (h2 p z)⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := equi_jn (J := S × Z) (a := fun j => a j.1 j.2) (b := fun j => b j.1 j.2)
      (fun ε hε => (ha.equi ε hε).imp fun δ h => ⟨h.1, fun j => h.2 j.1 j.2⟩)
      (fun ε hε => (hb.equi ε hε).imp fun δ h => ⟨h.1, fun j => h.2 j.1 j.2⟩)
      (fun j => h j.1 j.2) ε hε
    exact ⟨δ, hδ, fun p z => h1 (p, z)⟩

end

end MathlibExt.KhesinClosed
