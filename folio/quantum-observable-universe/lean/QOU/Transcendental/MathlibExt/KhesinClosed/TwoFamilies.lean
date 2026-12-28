import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.ClassDom

/-!
# The mean linking number of two families of loops

Let `a` and `b` be families of loops on a closed simply connected 3-manifold that are spread out off
the points `m₁ ≠ m₂`. Then the linking numbers of the loops of `a` and `b` have a bound whose mean
over the two starting points is bounded uniformly in the parameters (`link_families`). The loops of
`b` fall into finitely many classes of nearby loops; in each class they are joined by a ladder to a
fixed loop.

Archimedean step: T1 link_families compact space has finite nets
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}
variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] [BorelSpace M]
  [IsFiniteMeasure ν] {P : Type*} {μ : ThreeForm I M}

/-- **The mean linking number of two families of loops** is bounded uniformly in the parameters. -/
theorem link_families (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    (hal : ∀ p x, a p x 1 = a p x 0) {m' : M} {b : Q → M → ℝ → M} (hb : Fam I ν m' b)
    (hbl : ∀ q y, b q y 1 = b q y 0) (hm : m ≠ m') :
    ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q, ∀ᵐ y ∂ν, ∀ᵐ x ∂ν, ∀ n : ℤ,
      Link μ (a p x) (b q y) n → ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) := by
  have hbo : OffFam ν m b :=
      ⟨hb.off hm, hb.meas, fun q y => continuousOn_of_piecewise (hb.smooth q y)⟩
  obtain ⟨U, hU, c, hc0, hc⟩ := hb.off hm
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨d, hd, hch⟩ := exists_chart_ball (I := I) (M := M) hI one_pos
  let ε := min (r / 3) (d / 5)
  have hε : 0 < ε := lt_min (by positivity) (by positivity)
  have hε1 : 3 * ε ≤ r := by have := min_le_left (r / 3) (d / 5); simp only [ε]; linarith
  have hε2 : 5 * ε ≤ d := by have := min_le_right (r / 3) (d / 5); simp only [ε]; linarith
  obtain ⟨δ', hδ', hch'⟩ := exists_chart_ball (I := I) (M := M) hI hε
  let δ := min δ' (d / 5)
  have hδ : 0 < δ := lt_min hδ' (by positivity)
  have hδ2 : 5 * δ ≤ d := by have := min_le_right δ' (d / 5); simp only [δ]; linarith
  choose k ρ hk hkρ _ using hch
  choose k' ρ' hk' hkρ' hkε using hch'
  -- the times
  obtain ⟨η, hη, heq⟩ := hb.equi (d / 5) (by positivity)
  obtain ⟨K', hK'⟩ := exists_nat_one_div_lt hη
  let K := K' + 1
  have hK : 0 < K := Nat.succ_pos _
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  let t : ℕ → ℝ := fun j => min 1 (j / K)
  have ht1 : ∀ j ≤ K, t j = j / K := fun j hj =>
    min_eq_right ((div_le_one hKr).2 (Nat.cast_le.2 hj))
  have ht : ∀ j, t j ∈ Icc (0 : ℝ) 1 := fun j =>
    ⟨le_min zero_le_one (by positivity), min_le_left _ _⟩
  have hstep : ∀ j < K, t (j + 1) = t j + 1 / K := fun j hj => by
    rw [ht1 _ hj, ht1 _ hj.le]; push_cast; ring
  have hlt : ∀ j < K, t j < t (j + 1) := fun j hj => by
    rw [hstep j hj]; have : (0 : ℝ) < 1 / K := by positivity
    linarith
  have heq' : ∀ q y, ∀ j < K, ∀ s ∈ Icc (t j) (t (j + 1)), 5 * dist (b q y s) (b q y (t j)) < d :=
    fun q y j hj s hs => by
      have h1 := heq q y s ⟨(ht j).1.trans hs.1, hs.2.trans (ht _).2⟩ (t j) (ht j) (by
        rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.2 hs.1)]
        have h2 := hs.2
        rw [hstep j hj] at h2
        have h3 : (1 : ℝ) / K < η := by simpa [K] using hK'
        linarith)
      linarith
  -- the classes
  obtain ⟨s, -, hsf, hs⟩ := Metric.totallyBounded_iff.1 (isCompact_univ (X := M)).totallyBounded δ
      hδ
    |>.imp fun s h => (⟨trivial, h.1, h.2⟩ : True ∧ s.Finite ∧ _)
  haveI := hsf.fintype
  have h1 : ∀ σ : Fin K → s, ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q, ∀ᵐ y ∂ν,
      InClass b t (fun j => (σ j : M)) δ q y → (∀ s ∈ Icc (0 : ℝ) 1, b q y s ≠ m) →
        ∀ᵐ x ∂ν, ∀ n : ℤ, Link μ (a p x) (b q y) n → ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) :=
    fun σ => by
      by_cases h : ∃ q y, InClass b t (fun j => (σ j : M)) δ q y ∧
          ∀ s ∈ Icc (0 : ℝ) 1, b q y s ≠ m
      · obtain ⟨q₀, y₀, h2, h3⟩ := h
        exact class_dom hI hμ hν ha hal hb.smooth hbl hbo hb.speed hd hε2 hδ2 hc0
          (fun q t ht A hA hAU => hc q t ht A hA
            (hAU.trans ((Metric.ball_subset_ball hε1).trans hrU))) hK
          (by rw [ht1 0 hK.le, Nat.cast_zero, zero_div]) (by rw [ht1 K le_rfl, div_self hKr.ne'])
          ht hlt heq' (fun j => hk _) (fun j => hk' _) (fun j => hkρ _)
          (fun j y hy => hkρ' _ y (Metric.ball_subset_ball (min_le_left _ _) hy)) (fun j => hkε _)
          h2 h3
      · exact ⟨fun _ _ _ => 0, ⟨0, ENNReal.zero_ne_top, fun _ _ => ⟨measurable_const, by simp⟩⟩,
          fun p q => Eventually.of_forall fun y h2 h3 => absurd ⟨q, y, h2, h3⟩ h⟩
  choose F hF h2 using h1
  refine ⟨_, Dom.sum Finset.univ hF, fun p q => ?_⟩
  filter_upwards [ae_all_iff.2 fun σ => h2 σ p q, hb.misses q (fun _ => m) (piecewiseC1_const m)
    fun _ _ => hm] with y hy hym
  have h3 : ∀ j : Fin K, ∃ z : s, dist (b q y (t j)) z < δ := fun j => by
    obtain ⟨z, hz, h4⟩ := mem_iUnion₂.1 (hs (mem_univ (b q y (t j))))
    exact ⟨⟨z, hz⟩, h4⟩
  choose σ hσ using h3
  filter_upwards [hy σ hσ fun s hs => hym s hs 0 ⟨le_rfl, zero_le_one⟩] with x hx n hn
  exact (hx n hn).trans (Finset.single_le_sum (f := fun σ => F σ p q (x, y))
    (fun _ _ => zero_le _) (Finset.mem_univ σ))

end

end MathlibExt.KhesinClosed
