import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.CellDom

/-!
# The mean linking number of a family of loops with a fixed loop

Bounds with a uniformly bounded mean over the two starting points (`Dom`) add up. The linking number
of the loops of a family `a` with cells in a chart has such a bound (`cell_dom`), and therefore so
has the linking number with a fixed loop off the centre of the family (`link_fixed`): the fixed
loop is filled by finitely many small cells.

Archimedean step: T2 link_fixed kernel `1/r²` is integrable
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

/-- **The linking number with a fixed loop** has a bound with a bounded mean. -/
theorem link_fixed [SimplyConnectedSpace M] [IsFiniteMeasure ν]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    (hal : ∀ p x, a p x 1 = a p x 0) {b : ℝ → M} (hb : IsLoop I b)
    (hbm : ∀ t ∈ Icc (0 : ℝ) 1, b t ≠ m) :
    ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q y, ∀ᵐ x ∂ν, ∀ n : ℤ, Link μ (a p x) b n →
        ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) := by
  obtain ⟨δ, hδ, hch⟩ := exists_chart_ball (I := I) (M := M) hI one_pos
  obtain ⟨ι, _, K, t, e, he, hem⟩ := exists_cells (J := Unit) (c := fun _ _ => m) hI
    (fun _ => by exact piecewiseC1_const m) hb (fun _ s hs r _ => hbm s hs) hδ
  choose z hz using he.small
  choose k ρ hk hkρ _ using hch
  have h1 : ∀ q i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ∈ (k (z q)).source ∧
      nrm (k (z q) (e q i t)) ≤ ρ (z q) := fun q i t ht => hkρ _ _ (hz q i t ht)
  choose E hE0 hE using fun q i => exists_chart_speed (hk (z q)) (he.smooth q i) fun t ht =>
    (h1 q i t ht).1
  have hEs : ∀ q i, E q i ≤ ∑ j, E q j := fun q i =>
    Finset.single_le_sum (f := fun j => E q j) (fun j _ => hE0 q j) (Finset.mem_univ i)
  have hav : ∀ q i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ≠ m := fun q i t ht =>
    hem q i () t ht 0 ⟨le_rfl, zero_le_one⟩
  choose F hF h2 using fun q => cell_dom (Q := Q) hI hμ hν ha hal (e := fun i _ _ => e q i)
    (fun i => offFam_curve (continuousOn_of_piecewise (he.smooth q i)) (hav q i)) (hk (z q))
    (ρ (z q)) (Finset.sum_nonneg fun j _ => hE0 q j)
  refine ⟨_, Dom.sum Finset.univ hF, fun p q' y => ?_⟩
  have h3 : ∀ᵐ x ∂ν, ∀ q i, Apart (a p x) (e q i) := ae_all_iff.2 fun q => ae_all_iff.2 fun i =>
    ha.misses p _ (he.smooth q i) (hav q i)
  filter_upwards [h3] with x hx n hn
  have hal' : IsLoop I (a p x) := ⟨ha.smooth p x, hal p x⟩
  choose l hl using fun q => exists_link hI hμ hal' (he.isLoop q) (apart_cellBdry (hx q))
  rw [link_fill_right hI hμ hal' hb he hx hn hl, Int.cast_sum]
  calc ENNReal.ofReal |∑ q, ((l q : ℤ) : ℝ)| ≤ ENNReal.ofReal (∑ q, |((l q : ℤ) : ℝ)|) :=
        ENNReal.ofReal_le_ofReal (Finset.abs_sum_le_sum_abs _ _)
    _ = ∑ q, ENNReal.ofReal |((l q : ℤ) : ℝ)| := ENNReal.ofReal_sum_of_nonneg fun _ _ =>
        abs_nonneg _
    _ ≤ _ := Finset.sum_le_sum fun q _ => h2 q p q' x y (he.ends q) (he.smooth q) (h1 q)
        (fun i => by filter_upwards [hE q i] with t h ht using (h ht).trans (hEs q i)) _ (hl q)

end

end MathlibExt.KhesinClosed
