import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign

/-!
# Gauges: ways to measure the speed of a curve

A gauge `ℓ` is a function on the tangent vectors that is homogeneous and that is bounded by a
constant times the Euclidean norm on a ball of a smooth chart. Two gauges are used: the length in a
Riemannian metric (`isGauge_len`), and the Euclidean norm in one chart, on a ball of that chart
(`isGauge_chart`). A bound for all gauges is a bound for the speed that does not depend on a choice.

Archimedean step: T1 a continuous function on a compact set is bounded
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A function on the tangent vectors. -/
abbrev Gauge (I : ModelWithCorners ℝ KhesinCorrected.E3 H) (M : Type*) [TopologicalSpace M]
    [ChartedSpace H M] := ∀ x : M, TangentSpace I x → ℝ

/-- `ℓ` is a gauge. -/
structure IsGauge (ℓ : Gauge I M) : Prop where
  nonneg : ∀ x v, 0 ≤ ℓ x v
  smul : ∀ (x : M) (c : ℝ) (v : TangentSpace I x), ℓ x (c • v) = |c| * ℓ x v
  bound : ∀ k : OpenPartialHomeomorph M R3, SmoothChart I k → ∀ z₀ : R3, ∃ C : ℝ, 0 ≤ C ∧
    ∀ᶠ z in 𝓝 z₀, ∀ v : R3, ℓ (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) ≤ C * nrm v

omit [TopologicalSpace H] in
lemma nrm_le (z : R3) : nrm z ≤ 3 * ‖z‖ := by
  have h : ∀ i, |z i| ≤ ‖z‖ := fun i => norm_le_pi_norm z i
  refine (pow_le_pow_iff_left₀ (nrm_nonneg _) (by positivity) two_ne_zero).1 ?_
  rw [nrm_sq, dotProduct, Fin.sum_univ_three]
  have a := fun i => abs_le.1 (h i)
  have b := norm_nonneg z
  nlinarith [mul_self_le_mul_self (abs_nonneg _) (h 0), mul_self_le_mul_self (abs_nonneg _) (h 1),
    mul_self_le_mul_self (abs_nonneg _) (h 2), abs_mul_abs_self (z 0), abs_mul_abs_self (z 1),
    abs_mul_abs_self (z 2)]

lemma nrm_smul (c : ℝ) (z : R3) : nrm (c • z) = |c| * nrm z := by
  simp [nrm, norm_smul]

lemma norm_le_nrm (z : R3) : ‖z‖ ≤ nrm z :=
  (pi_norm_le_iff_of_nonneg (nrm_nonneg _)).2 fun i => abs_apply_le_nrm z i

lemma gauge_congr (ℓ : Gauge I M) {p q : M} (h : p = q) (v : KhesinCorrected.E3) :
    ℓ p (v : TangentSpace I p) = ℓ q (v : TangentSpace I q) := by subst h; rfl

/-- The Euclidean length in the chart `k`, on the closed ball of radius `R`. -/
def chartGauge (k : OpenPartialHomeomorph M R3) (R : ℝ) : Gauge I M := fun x v =>
  (k.source ∩ k ⁻¹' {z | nrm z ≤ R}).indicator (fun _ => (1 : ℝ)) x *
    nrm (mfderiv I 𝓘(ℝ, R3) k x v : R3)

lemma chartGauge_of_mem {k : OpenPartialHomeomorph M R3} {R : ℝ} {x : M} (hx : x ∈ k.source)
    (hR : nrm (k x) ≤ R) (v : TangentSpace I x) :
    chartGauge k R x v = nrm (mfderiv I 𝓘(ℝ, R3) k x v : R3) := by
  have h : x ∈ k.source ∩ k ⁻¹' {z | nrm z ≤ R} := ⟨hx, hR⟩
  rw [chartGauge, indicator_of_mem h, one_mul]

/-- The change of charts is of class `C¹`. -/
lemma contDiffAt_change {k k' : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hk' : SmoothChart I k') {z : R3} (hz : k'.symm z ∈ k.source) :
    ContDiffAt ℝ 1 (fun z => k (k'.symm z)) z :=
  contMDiffAt_iff_contDiffAt.1 ((hk.smooth.contMDiffAt (k.open_source.mem_nhds hz)).comp z
    hk'.smooth_symm.contMDiffAt)

lemma eventually_fderiv_le {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {f : V → W} {z₀ : V} (h : ContDiffAt ℝ 1 f z₀) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ z in 𝓝 z₀, ‖fderiv ℝ f z‖ ≤ C := by
  have h1 : ContinuousAt (fun z => ‖fderiv ℝ f z‖) z₀ :=
    ((h.fderiv_right (m := 0) (by norm_num)).continuousAt).norm
  refine ⟨‖fderiv ℝ f z₀‖ + 1, by positivity, ?_⟩
  filter_upwards [h1.eventually (gt_mem_nhds (lt_add_one _))] with z hz using hz.le

/-- **The length in one chart is a gauge.** -/
theorem isGauge_chart [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    IsGauge (chartGauge (I := I) k R) where
  nonneg := fun x v => mul_nonneg (indicator_nonneg (fun _ _ => zero_le_one) x) (nrm_nonneg _)
  smul := fun x c v => by
    unfold chartGauge
    rw [map_smul]
    have h1 : nrm (c • (mfderiv I 𝓘(ℝ, R3) k x v : R3)) = |c| * nrm
        (mfderiv I 𝓘(ℝ, R3) k x v : R3) :=
      nrm_smul _ _
    rw [show nrm ((c • mfderiv I 𝓘(ℝ, R3) k x v : R3)) = _ from h1]
    ring
  bound := fun k' hk' z₀ => by
    by_cases hz : k'.symm z₀ ∈ k.source
    · obtain ⟨C, hC, h1⟩ := eventually_fderiv_le (contDiffAt_change hk hk' hz)
      refine ⟨3 * C, by positivity, ?_⟩
      filter_upwards [h1, hk'.smooth_symm.continuous.continuousAt.eventually
        (k.open_source.mem_nhds hz)] with z h2 h3 v
      have h4 : (mfderiv I 𝓘(ℝ, R3) k (k'.symm z) (mfderiv 𝓘(ℝ, R3) I k'.symm z v) : R3) =
          fderiv ℝ (fun z => k (k'.symm z)) z v := by
        rw [← mfderiv_eq_fderiv]
        exact (congrArg (fun T => T v) (mfderiv_comp z (hk.mdiff h3) (hk'.mdiff_symm z))).symm
      have h5 : nrm (fderiv ℝ (fun z => k (k'.symm z)) z v) ≤ 3 * C * nrm v := by
        refine (nrm_le _).trans ?_
        have h6 := (fderiv ℝ (fun z => k (k'.symm z)) z).le_opNorm v
        have h7 := mul_le_mul h2 (norm_le_nrm v) (norm_nonneg _) hC
        linarith
      unfold chartGauge
      rw [h4]
      refine (mul_le_of_le_one_left (nrm_nonneg _) ?_).trans h5
      exact indicator_le_self' (fun _ _ => zero_le_one) _
    · refine ⟨0, le_rfl, ?_⟩
      have h1 : IsCompact {z : R3 | nrm z ≤ R} := by
        refine Metric.isCompact_of_isClosed_isBounded
          (isClosed_le continuous_nrm continuous_const) ?_
        exact (Metric.isBounded_closedBall (x := (0 : R3)) (r := R)).subset fun z hz =>
          mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)
      have h2 : IsClosed (k.symm '' {z : R3 | nrm z ≤ R}) :=
        (h1.image hk.smooth_symm.continuous).isClosed
      have h3 : k'.symm z₀ ∉ k.symm '' {z : R3 | nrm z ≤ R} := fun ⟨w, _, hw⟩ =>
        hz (hw ▸ hk.symm_mem w)
      filter_upwards [hk'.smooth_symm.continuous.continuousAt.eventually
        (h2.isOpen_compl.mem_nhds h3)] with z h4 v
      unfold chartGauge
      rw [indicator_of_notMem, zero_mul, zero_mul]
      exact fun h5 => h4 ⟨k (k'.symm z), h5.2, k.left_inv h5.1⟩

variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {ℓ : Gauge I M}
    (hℓ : IsGauge ℓ)

include hI hℓ

/-- Near a point of an extended chart. -/
lemma IsGauge.near {x₀ : M} {u₀ : KhesinCorrected.E3} (hu : (extChartAt I x₀).target ∈ 𝓝 u₀) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ u in 𝓝 u₀, ∀ v : KhesinCorrected.E3,
      ℓ ((extChartAt I x₀).symm u) (chartVec x₀ u v) ≤ C * ‖v‖ := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let e := extChartAt I x₀
  obtain ⟨k, hk, hpk, -⟩ := exists_smoothChart (hI (e.symm u₀)) (univ_mem (α := M))
  have hsymm : ∀ {u}, e.target ∈ 𝓝 u → ContMDiffAt 𝓘(ℝ, KhesinCorrected.E3) I 1 e.symm u :=
    fun h => (contMDiffOn_extChartAt_symm x₀).contMDiffAt h
  have hf : ContDiffAt ℝ 1 (fun u => k (e.symm u)) u₀ :=
    contMDiffAt_iff_contDiffAt.1 ((hk.smooth.contMDiffAt (k.open_source.mem_nhds hpk)).comp u₀
      (hsymm hu))
  obtain ⟨C, hC, h1⟩ := eventually_fderiv_le hf
  obtain ⟨D, hD, h2⟩ := hℓ.bound k hk (k (e.symm u₀))
  refine ⟨D * (3 * C), by positivity, ?_⟩
  filter_upwards [h1, hf.continuousAt.eventually h2, (hsymm hu).continuousAt.eventually
    (k.open_source.mem_nhds hpk), eventually_mem_nhds_iff.2 hu] with u h3 h4 h5 h6 v
  have h7 : range I ∈ 𝓝 u := mem_of_superset h6 (extChartAt_target_subset_range x₀)
  have h8 : (mfderiv I 𝓘(ℝ, R3) k (e.symm u) (chartVec x₀ u v) : R3) =
      fderiv ℝ (fun u => k (e.symm u)) u v := by
    unfold chartVec
    rw [mfderivWithin_of_mem_nhds h7, ← mfderiv_eq_fderiv]
    exact (congrArg (fun T => T v) (mfderiv_comp u (hk.mdiff h5)
      ((hsymm h6).mdifferentiableAt le_rfl))).symm
  have h9 := h4 (mfderiv I 𝓘(ℝ, R3) k (e.symm u) (chartVec x₀ u v))
  rw [hk.symm_comp h5, gauge_congr ℓ (k.left_inv h5)] at h9
  refine h9.trans ?_
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hD
  rw [h8]
  refine (nrm_le _).trans ?_
  have h10 := (fderiv ℝ (fun u => k (e.symm u)) u).le_of_opNorm_le h3 v
  linarith

/-- On a compact set of an extended chart. -/
theorem IsGauge.on_compact {x₀ : M} {K : Set KhesinCorrected.E3} (hK : IsCompact K)
    (hKt : ∀ u ∈ K, (extChartAt I x₀).target ∈ 𝓝 u) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ u ∈ K, ∀ v : KhesinCorrected.E3,
      ℓ ((extChartAt I x₀).symm u) (chartVec x₀ u v) ≤ C * ‖v‖ := by
  refine hK.induction_on (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ u ∈ A, ∀ v : KhesinCorrected.E3,
    ℓ ((extChartAt I x₀).symm u) (chartVec x₀ u v) ≤ C * ‖v‖) ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu v => ?_⟩
    rcases hu with hu | hu
    · exact (h u hu v).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _))
    · exact (h' u hu v).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _))
  · intro u hu
    obtain ⟨C, hC, h⟩ := hℓ.near hI (hKt u hu)
    exact ⟨_, mem_nhdsWithin_of_mem_nhds h, C, hC, fun u hu => hu⟩

omit [IsManifold I ∞ M] hI in
/-- On a ball of a smooth chart. -/
theorem IsGauge.on_ball {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z : R3, nrm z ≤ R → ∀ v : R3,
      ℓ (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) ≤ C * nrm v := by
  have hK : IsCompact {z : R3 | nrm z ≤ R} := by
    refine Metric.isCompact_of_isClosed_isBounded
      (isClosed_le continuous_nrm continuous_const) ?_
    exact (Metric.isBounded_closedBall (x := (0 : R3)) (r := R)).subset fun z hz =>
      mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)
  refine hK.induction_on (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ z ∈ A, ∀ v : R3,
    ℓ (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) ≤ C * nrm v) ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu v => ?_⟩
    rcases hu with hu | hu
    · exact (h u hu v).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (nrm_nonneg _))
    · exact (h' u hu v).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (nrm_nonneg _))
  · intro z _
    obtain ⟨C, hC, h⟩ := hℓ.bound k hk z
    exact ⟨_, mem_nhdsWithin_of_mem_nhds h, C, hC, fun u hu => hu⟩

/-- **A smooth field is bounded in every gauge.** -/
theorem IsGauge.field [CompactSpace M] {ξ : Field I M} (hξ : SmoothField ∞ ξ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x, ℓ x (ξ x) ≤ C := by
  have key := isCompact_univ.induction_on (X := M)
    (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ A, ℓ x (ξ x) ≤ C) ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · obtain ⟨C, hC, h⟩ := key
    exact ⟨C, hC, fun x => h x (mem_univ x)⟩
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu => ?_⟩
    rcases hu with hu | hu
    · exact (h u hu).trans (le_max_left _ _)
    · exact (h' u hu).trans (le_max_right _ _)
  · intro x₀ _
    have ht := target_mem_nhds (hI x₀)
    obtain ⟨C, hC, h⟩ := hℓ.near hI ht
    have h1 : ContinuousAt (coord ξ x₀) (extChartAt I x₀ x₀) :=
      (hξ x₀).continuousOn.continuousAt ht
    have h2 := h1.norm.eventually (gt_mem_nhds (lt_add_one _))
    have h3 := (continuousAt_extChartAt (I := I) x₀).eventually (h.and h2)
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (inter_mem h3 (extChartAt_source_mem_nhds (I := I) x₀)),
      C * (‖coord ξ x₀ (extChartAt I x₀ x₀)‖ + 1), by positivity, fun x hx => ?_⟩
    have h4 := hx.1.1 (coord ξ x₀ (extChartAt I x₀ x))
    have h5 : chartVec x₀ (extChartAt I x₀ x) (coord ξ x₀ (extChartAt I x₀ x)) =
        ξ ((extChartAt I x₀).symm (extChartAt I x₀ x)) :=
      chartVec_mfderiv ((extChartAt I x₀).map_source hx.2) _
    rw [h5, (extChartAt I x₀).left_inv hx.2] at h4
    exact h4.trans (mul_le_mul_of_nonneg_left hx.1.2.le hC)

omit hℓ in
/-- **The length in a Riemannian metric is a gauge.** -/
theorem isGauge_len {G : Metric2 I M} (hG : IsMetric G) : IsGauge (len G) where
  nonneg := fun x v => Real.sqrt_nonneg _
  smul := fun x c v => by
    unfold len
    rw [map_smul, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul, smul_eq_mul, ← mul_assoc,
      Real.sqrt_mul (mul_self_nonneg c), Real.sqrt_mul_self_eq_abs]
  bound := fun k hk z₀ => by
    haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
    let x₀ := k.symm z₀
    let e := extChartAt I x₀
    have ht : e.target ∈ 𝓝 (e x₀) := target_mem_nhds (hI x₀)
    have hs : e.source ∈ 𝓝 x₀ := extChartAt_source_mem_nhds (I := I) x₀
    have he : ContMDiffAt I 𝓘(ℝ, KhesinCorrected.E3) 1 e x₀ := contMDiffAt_extChartAt (I := I)
    have hf : ContDiffAt ℝ 1 (fun z => e (k.symm z)) z₀ :=
      contMDiffAt_iff_contDiffAt.1 (he.comp z₀ hk.smooth_symm.contMDiffAt)
    obtain ⟨C, hC, h1⟩ := eventually_fderiv_le hf
    have h2 : ∀ i j : Fin 3, ∃ D : ℝ, 0 ≤ D ∧ ∀ᶠ u in 𝓝 (e x₀),
        |G (e.symm u) (chartVec (I := I) x₀ u (ee i)) (chartVec (I := I) x₀ u (ee j))| ≤ D :=
            fun i j => by
      have h3 := ((hG.smooth x₀ (ee i) (ee j)).continuousOn.continuousAt ht).abs
      exact ⟨_, by positivity, (h3.eventually (gt_mem_nhds (lt_add_one _))).mono
        fun u hu => hu.le⟩
    choose D hD h3 using h2
    let D' := ∑ i, ∑ j, D i j
    have hD' : 0 ≤ D' := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => hD i j
    refine ⟨Real.sqrt D' * C, by positivity, ?_⟩
    have h4 : ∀ᶠ u in 𝓝 (e x₀), ∀ i j,
        |G (e.symm u) (chartVec (I := I) x₀ u (ee i)) (chartVec (I := I) x₀ u (ee j))| ≤ D i j :=
      eventually_all.2 fun i => eventually_all.2 fun j => h3 i j
    filter_upwards [h1, hf.continuousAt.eventually h4,
      hk.smooth_symm.continuous.continuousAt.eventually hs] with z h5 h6 h7 v
    let w : KhesinCorrected.E3 := fderiv ℝ (fun z => e (k.symm z)) z v
    let u := e (k.symm z)
    have hsu : e.symm u = k.symm z := e.left_inv h7
    have h9 : MDifferentiableAt I 𝓘(ℝ, KhesinCorrected.E3) e (k.symm z) :=
      mdifferentiableAt_extChartAt (by rwa [extChartAt_source] at h7)
    have h8 : chartVec (I := I) x₀ u w = mfderiv 𝓘(ℝ, R3) I k.symm z v := by
      have h10 : w = mfderiv I 𝓘(ℝ, KhesinCorrected.E3) e (e.symm u)
          (mfderiv 𝓘(ℝ, R3) I k.symm z v : KhesinCorrected.E3) := by
        rw [hsu]
        change fderiv ℝ (fun z => e (k.symm z)) z v = _
        rw [← mfderiv_eq_fderiv]
        exact congrArg (fun T => T v) (mfderiv_comp z h9 (hk.mdiff_symm z))
      rw [h10]
      exact chartVec_mfderiv (e.map_source h7) _
    have hw : ‖w‖ ≤ C * nrm v :=
      ((fderiv ℝ (fun z => e (k.symm z)) z).le_of_opNorm_le h5 v).trans
        (mul_le_mul_of_nonneg_left (norm_le_nrm v) hC)
    have hB : G (e.symm u) (chartVec x₀ u w) (chartVec x₀ u w) ≤ D' * ‖w‖ ^ 2 := by
      have e1 : chartVec (I := I) x₀ u w = ∑ i, w i • chartVec x₀ u (ee i) := by
        conv_lhs => rw [eq_sum_ee w]
        rw [Fin.sum_univ_three, Fin.sum_univ_three, chartVec_add, chartVec_add, chartVec_smul,
          chartVec_smul, chartVec_smul]
      have hwi : ∀ i, |w i| ≤ ‖w‖ := fun i => PiLp.norm_apply_le w i
      rw [e1, map_sum]
      simp only [map_smul, ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply, map_sum,
        smul_eq_mul]
      rw [Finset.sum_mul]
      refine Finset.sum_le_sum fun i _ => ?_
      rw [Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_le_sum fun j _ => ?_
      refine (le_abs_self _).trans ?_
      rw [abs_mul, abs_mul, pow_two]
      have a1 := mul_le_mul (hwi i) (hwi j) (abs_nonneg _) (norm_nonneg _)
      have a2 : |w i| * |w j| * |G (e.symm u) (chartVec (I := I) x₀ u (ee i))
          (chartVec (I := I) x₀ u (ee j))| ≤ ‖w‖ * ‖w‖ * D i j :=
        mul_le_mul a1 (h6 i j) (abs_nonneg _) (mul_self_nonneg _)
      rw [hG.symm _ (chartVec x₀ u (ee j))]
      linarith
    have h11 := gauge_congr (len G) hsu.symm (mfderiv 𝓘(ℝ, R3) I k.symm z v)
    refine (le_of_eq h11).trans ?_
    rw [mul_assoc]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hw (Real.sqrt_nonneg _))
    change Real.sqrt _ ≤ _
    rw [← h8]
    refine (Real.sqrt_le_sqrt hB).trans (le_of_eq ?_)
    rw [Real.sqrt_mul hD', Real.sqrt_sq (norm_nonneg _)]

end

end MathlibExt.KhesinClosed
