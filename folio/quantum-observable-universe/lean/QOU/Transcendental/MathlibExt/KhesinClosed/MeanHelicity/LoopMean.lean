import QOU.Transcendental.MathlibExt.KhesinClosed.MeanHelicity.LintCellBdry

/-!
# The mean linking number of the unit loops is the helicity: `loop_mean`

One step towards `mean_eq_helicity`; see `MeanHelicity.lean`.

Archimedean step: T2 loop_mean
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
variable [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {α : OneForm I M}

/-- **The mean linking number of the unit loops with a fixed loop.** -/
theorem loop_mean (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) (hα : IsPotential μ ξ α) {z : R3} {a : ℝ → M}
    (ha : IsLoop I a) (ham : ∀ t ∈ Icc (0 : ℝ) 1, a t ≠ k.symm z) {L : M → ℝ}
    (hLn : ∀ᵐ y ∂ν, ∀ n : ℤ, Link μ (legLoop g (cone k ρ z) 1 y) a n → L y = n) :
    ∫ y, L y ∂ν = lint α a := by
  have hμ := h.volume
  have hI := h.interior
  have fl := fam_leg hI hμ hν hk hρ h hg z
  have fc := fam_cone_leg hI hμ hν hk hρ z
  have pc := isPath_cone hk hρ z
  let e1 : Icc (0 : ℝ) 1 := ⟨1, right_mem_Icc.2 zero_le_one⟩
  have ll : ∀ y, IsLoop I (legLoop g (cone k ρ z) 1 y) := fun y =>
    ⟨fl.smooth e1 y, legLoop_closed hg.zero (fun x => (pc x).1) _ _⟩
  obtain ⟨δ, hδ, hch⟩ := exists_inChart_ball (I := I) (M := M) hI
  obtain ⟨ι, _, K, t, e, he, hem⟩ := exists_cells (J := Unit) (c := fun _ _ => k.symm z) hI
    (fun _ => by exact piecewiseC1_const _) ha (fun _ s hs r _ => ham s hs) hδ
  choose w hw using he.small
  choose k' x₀ hk' hx hb using hch
  have hs : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, cellBdry e q t ∈ (k' (w q)).source := fun q => by
    have h1 : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ∈ (k' (w q)).source := fun i t ht =>
      hb _ (hw q i t ht)
    exact bdry_mem (h1 0) (h1 1) (h1 2) (h1 3)
  have hm : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, cellBdry e q t ≠ k.symm z := fun q => by
    have h1 : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ∈ {x | x ≠ k.symm z} := fun i t ht =>
      hem q i () t ht 0 ⟨le_rfl, zero_le_one⟩
    exact bdry_mem (h1 0) (h1 1) (h1 2) (h1 3)
  choose Lq hLm hLq _ using fun q => exists_linkFun hI hμ (Z := M)
    (X := fun y => legLoop g (cone k ρ z) 1 y) (Y := fun _ => cellBdry e q) (fl.meas e1)
    (fun _ _ => measurable_const) ll fun _ => he.isLoop q
  have key := fun q => cell_mean h hν hg hα fc (fun y => (pc y).1) (fun y => (pc y).2.1)
    (hk' (w q)) (hx (w q)) (he.isLoop q) (hs q) (hm q) (hLm q).aestronglyMeasurable
      (Eventually.of_forall fun y n hn => hLq q y n hn)
  have hq : ∀ᵐ y ∂ν, ∀ q i, Apart (legLoop g (cone k ρ z) 1 y) (e q i) :=
    ae_all_iff.2 fun q => ae_all_iff.2 fun i => fl.misses e1 _ (he.smooth q i) fun t ht =>
      hem q i () t ht 0 ⟨le_rfl, zero_le_one⟩
  have hsum : ∀ᵐ y ∂ν, L y = ∑ q, Lq q y := by
    filter_upwards [hLn, hq, fl.misses e1 a ha.piecewise ham] with y h1 h2 h3
    obtain ⟨n, hn⟩ := exists_link hI hμ (ll y) ha h3
    choose l hl using fun q => exists_link hI hμ (ll y) (he.isLoop q) (apart_cellBdry (h2 q))
    rw [h1 n hn, link_fill_right hI hμ (ll y) ha he h2 hn hl, Int.cast_sum]
    exact Finset.sum_congr rfl fun q _ => (hLq q y _ (hl q)).symm
  rw [integral_congr_ae hsum, integral_finset_sum _ fun q _ => (key q).1,
    he.sum (lint α) (lint_const α)
      (lint_pieces hI hμ h.smooth hα ha.piecewise he.t0 he.tK he.mem he.lt)]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [(key q).2, ← lint_cellBdry h hα (he.ends q) (he.smooth q 0) (he.smooth q 1) (he.smooth q 2)
    (he.smooth q 3), lint, intervalIntegral.integral_of_le zero_le_one]
  rfl

end

end MathlibExt.KhesinClosed
