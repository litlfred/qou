import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.OffFamCurve

/-!
# The mean linking number of a family of loops with a fixed loop: `cell_dom`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 cell_dom
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
variable [CompactSpace M] [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {P Q : Type*} {m : M}
  {μ : ThreeForm I M}

/-- **The linking number with cells in a chart** has a bound with a bounded mean. -/
theorem cell_dom [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    (hal : ∀ p x, a p x 1 = a p x 0) {e : Fin 4 → Q → M → ℝ → M} (he : ∀ i, OffFam ν m (e i))
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (ρ : ℝ) {E : ℝ} (hE0 : 0 ≤ E) :
    ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q x y,
      CellEnds (e 0 q y) (e 1 q y) (e 2 q y) (e 3 q y) → (∀ i, PiecewiseC1 I (e i q y) 1) →
      (∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e i q y t ∈ k.source ∧ nrm (k (e i q y t)) ≤ ρ) →
      (∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i q y t)) t) ≤ E) →
      ∀ n : ℤ, Link μ (a p x) (bdry (e 0 q y) (e 1 q y) (e 2 q y) (e 3 q y)) n →
        ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) := by
  let R := ρ + 4 * E + 1
  obtain ⟨A, -, hA⟩ := ha.speed _ (isGauge_chart hk R)
  refine ⟨fun p q z => 4 * ∑ i, ENNReal.ofReal (6 * (A * E)) * dbl k R (a p z.1) (e i q z.2),
    (Dom.sum _ fun i => Dom.const_mul ?_ ENNReal.ofReal_ne_top).const_mul (by norm_num),
    fun p q x y h1 h2 h3 h4 n hn => ?_⟩
  · have h1 : ∀ p, Measurable fun z : M × ℝ => a p z.1 (cut z.2) := fun p =>
      measurable_cut (ha.meas p) fun x => continuousOn_of_piecewise (ha.smooth p x)
    have h2 : ∀ q, Measurable fun z : M × ℝ => e i q z.1 (cut z.2) := fun q =>
      measurable_cut ((he i).meas q) ((he i).cont q)
    obtain ⟨C, hC, h3⟩ := mean_dbl hI hμ hν ha (he i).off (he i).meas h1 h2 hk R
    exact ⟨C, hC, fun p q => ⟨measurable_dbl (h1 p) (h2 q), h3 p q⟩⟩
  · exact link_cell_le hμ hk hE0 (show ρ + 4 * E < R by simp [R]) ⟨ha.smooth p x, hal p x⟩
      (chart_speed hk (ha.smooth p x) (hA p x)) (e := fun i => e i q y) h1 h2 h3 h4 hn

end

end MathlibExt.KhesinClosed
