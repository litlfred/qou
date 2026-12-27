import QOU.Transcendental.MathlibExt.KhesinClosed.CellMean
import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral
import QOU.Transcendental.MathlibExt.KhesinClosed.ErrorMean

/-!
# The mean linking number of the unit loops is the helicity

The mean over `y` of the linking number of the unit loop of `y` with a fixed loop `a` is the
integral along `a` of a potential `α` of the field (`loop_mean`): fill `a` by small loops. If `a`
is the unit loop of `x`, the mean over `x` of this integral is `∫ α(ξ)` (`mean_eq_helicity`).

Archimedean step: T2 Fubini's theorem
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal Matrix
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]

/-- Small balls lie in small charts inside the charts of the atlas. -/
theorem exists_inChart_ball (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ (k : OpenPartialHomeomorph M R3) (x₀ : M), SmoothChart I k ∧
      InChart I k x₀ ∧ Metric.ball x δ ⊆ k.source := by
  have h1 := fun x : M => exists_inChart (hI x) (univ_mem (α := M))
  choose k hk hx _ hi using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := M))
    (fun x => (k x).open_source) fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨y, hy⟩ := h2 x (mem_univ x)
  exact ⟨k y, y, hk y, hi y, hy⟩

omit [CompactSpace M] in
/-- The potential on the field is continuous. -/
lemma continuous_form_field (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {μ : ThreeForm I M}
    {ξ : Field I M} {α : OneForm I M} (hμ : IsVolumeForm μ) (hξ : SmoothField ∞ ξ)
    (hα : IsPotential μ ξ α) : Continuous fun x => α x (ξ x) := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  obtain ⟨k, hk, hm, -, hx⟩ := exists_inChart (hI x₀) (univ_mem (α := M))
  obtain ⟨a, ha, hca, hcurl, hcoef⟩ := exists_chart_potential hμ hξ hα hk hx
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  have hq : ∀ z, chartDensity μ k z ≠ 0 := fun z h => hσ0 (by rw [← hσ z, h, sign_zero])
  have h1 : Continuous fun z => a z ⬝ᵥ ((chartDensity μ k z)⁻¹ • curl a z) := by
    have := ((continuous_chartDensity hk hμ).inv₀ hq).smul hca.continuous
    exact dotL.continuous₂.comp (ha.continuous.prodMk this)
  refine (h1.continuousAt.comp (k.continuousAt hm)).congr ?_
  filter_upwards [k.open_source.mem_nhds hm] with y hy
  have h2 : ∀ z (_ : z = y), (α z (ξ z) : ℝ) = α y (ξ y) := by rintro y rfl; rfl
  change a (k y) ⬝ᵥ ((chartDensity μ k (k y))⁻¹ • curl a (k y)) = _
  rw [hcurl, smul_smul, inv_mul_cancel₀ (hq _), one_smul, hcoef]
  refine Eq.trans ?_ (h2 _ (k.left_inv hy))
  exact congrArg (fun v => (α (k.symm (k y)) : KhesinCorrected.E3 →L[ℝ] ℝ) v)
    (((hk.symm_comp (hk.symm_mem (k y)) (ξ (k.symm (k y)))).symm.trans (by
      have h3 : ∀ w (_ : w = k y) (v : R3), (mfderiv 𝓘(ℝ, R3) I k.symm w v : KhesinCorrected.E3) =
        mfderiv 𝓘(ℝ, R3) I k.symm (k y) v := by rintro w rfl v; rfl
      exact h3 _ (hk.right_inv _) _)).symm)

variable [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {α : OneForm I M}

omit [CompactSpace M] [SimplyConnectedSpace M] [MeasurableSpace M] [BorelSpace M] in
/-- The integral along the boundary of a cell. -/
lemma lint_cellBdry (h : IsFieldOn I μ ξ) (hα : IsPotential μ ξ α) {e₁ e₂ e₃ e₄ : ℝ → M}
    (hc : CellEnds e₁ e₂ e₃ e₄) (h₁ : PiecewiseC1 I e₁ 1) (h₂ : PiecewiseC1 I e₂ 1)
    (h₃ : PiecewiseC1 I e₃ 1) (h₄ : PiecewiseC1 I e₄ 1) :
    lint α (bdry e₁ e₂ e₃ e₄) = lint α e₁ + lint α e₂ - lint α e₃ - lint α e₄ := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  have hj := fun {e e' : ℝ → M} => lint_jn (e := e) (e' := e') h.interior h.volume h.smooth hα
  rw [bdry, hj (piecewiseC1_jn h₁ h₂ hc.h₁) (piecewiseC1_jn (piecewiseC1_rev h₃)
    (piecewiseC1_rev h₄) j1) j2, hj h₁ h₂ hc.h₁, hj (piecewiseC1_rev h₃) (piecewiseC1_rev h₄) j1,
    lint_rev, lint_rev]
  ring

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

/-- **The mean linking number of the unit loops is the helicity.** -/
theorem mean_eq_helicity (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) (hα : IsPotential μ ξ α) {z₁ z₂ : R3}
        (hz : z₁ ≠ z₂)
    {Λ : M × M → ℝ} (hΛ : Integrable Λ (ν.prod ν))
    (hΛn : ∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ z₁) 1 p.1) (legLoop g (cone k ρ z₂) 1 p.2) n →
      Λ p = n) : ∫ p, Λ p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν := by
  have hμ := h.volume
  have hI := h.interior
  let e1 : Icc (0 : ℝ) 1 := ⟨1, right_mem_Icc.2 zero_le_one⟩
  have pc := fun z => isPath_cone hk hρ z
  have fl := fun z => fam_leg hI hμ hν hk hρ h hg z
  have ll : ∀ z y, IsLoop I (legLoop g (cone k ρ z) 1 y) := fun z y =>
    ⟨(fl z).smooth e1 y, legLoop_closed hg.zero (fun x => (pc z x).1) _ _⟩
  have hinj : k.symm z₂ ≠ k.symm z₁ := fun e => hz (by
    rw [← k.right_inv (x := z₁) (by rw [hk.target]; trivial), ← e,
      k.right_inv (by rw [hk.target]; trivial)])
  have fc := fam_cone_leg hI hμ hν hk hρ z₁
  have hf : Integrable (fun x => α x (ξ x)) ν :=
    (continuous_form_field hI hμ h.smooth hα).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  obtain ⟨o1, o2⟩ := mean_unit_time h hν hg hf
  have h1 : ∀ᵐ x ∂ν, ∫ y, Λ (x, y) ∂ν = lint α (legLoop g (cone k ρ z₁) 1 x) := by
    filter_upwards [(fl z₁).misses e1 (fun _ => k.symm z₂) (piecewiseC1_const _) fun _ _ => hinj]
      with x hx
    exact loop_mean hk hρ h hν hg hα (ll z₁ x) (fun t ht => hx t ht 0 ⟨le_rfl, zero_le_one⟩)
      (Eventually.of_forall fun y n hn => hΛn (x, y) n (Link.symm hI hμ (ll z₂ y) (ll z₁ x) hn))
  have h2 : ∀ x, lint α (legLoop g (cone k ρ z₁) 1 x) = (∫ s in (0 : ℝ)..1, α (g s x) (ξ (g s x))) +
      (lint α (cone k ρ z₁ (g 1 x)) - lint α (cone k ρ z₁ x)) := fun x => by
    have p1 : PiecewiseC1 I (orb g 1 x) 1 := (fam_orbit h hν hg (k.symm z₁)).smooth e1 x
    have p2 := fc.smooth () (g 1 x)
    have p3 := piecewiseC1_rev (fc.smooth () x)
    have j1 : cone k ρ z₁ (g 1 x) 1 = rev 1 (cone k ρ z₁ x) 0 := by
      rw [(pc z₁ _).2.1, rev, sub_zero, (pc z₁ _).2.1]
    have j2 : orb g 1 x 1 = jn (cone k ρ z₁ (g 1 x)) (rev 1 (cone k ρ z₁ x)) 0 := by
      rw [jn_zero, (pc z₁ _).1, orb, one_mul]
    have hj := fun {e e' : ℝ → M} => lint_jn (e := e) (e' := e') hI hμ h.smooth hα
    rw [legLoop, hj p1 (piecewiseC1_jn p2 p3 j1) j2, hj p2 p3 j1, lint_rev, ← sub_eq_add_neg]
    congr 1
    have e2 : orb g 1 x = fun s => g s x := funext fun s => by rw [orb, one_mul]
    rw [e2, lint]
    refine intervalIntegral.integral_congr fun s _ => ?_
    beta_reduce
    have e3 : vel (fun s => g s x) s = ξ (g s x) := by
      unfold vel; rw [(hg.deriv x s).mfderiv]; exact one_smul ℝ _
    rw [e3]
  obtain ⟨C, hC, hsp⟩ := fc.speed _ (isGauge_form hI hμ h.smooth hα)
  obtain ⟨d1, d2⟩ := coboundary_mean (flow_pres h hν hg 1)
    (D := fun x => ∫ y, Λ (x, y) ∂ν - ∫ s in (0 : ℝ)..1, α (g s x) (ξ (g s x)))
    (ℓ := fun x => lint α (cone k ρ z₁ x)) (F := fun _ => ENNReal.ofReal C)
    (hΛ.integral_prod_left.sub o1).1 measurable_const (by simp [ENNReal.mul_eq_top])
    (Eventually.of_forall fun x => ENNReal.ofReal_le_ofReal (abs_lint_le (hsp () x))) (by
      filter_upwards [h1] with x hx
      rw [hx, h2]; ring)
  rw [integral_prod _ hΛ, ← o2, ← sub_eq_zero, ← integral_sub hΛ.integral_prod_left o1]
  exact d2

end

end MathlibExt.KhesinClosed
