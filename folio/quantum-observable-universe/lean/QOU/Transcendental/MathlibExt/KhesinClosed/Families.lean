import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread

/-!
# Families of curves that start at the points of the manifold

`Fam I ν m a`: the curves `a p x`, for `x` in `M` and a parameter `p`, have uniformly bounded
speeds, are uniformly equicontinuous, and are spread out except near the point `m`: at each time
either all the curves are near `m`, or the image of the measure is at most a constant times the
measure. Almost all of them miss a given curve that does not pass through `m`. Joined curves,
reversed curves and curves that start at the image under a flow are again such families. The orbits
of a flow are an example, for every `m`.

Archimedean step: T1 a continuous function on a compact set is uniformly continuous
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {P : Type*}

/-- A family of curves that is spread out off the point `m`. -/
structure Fam (I : ModelWithCorners ℝ KhesinCorrected.E3 H) {M : Type*} [MetricSpace M]
    [ChartedSpace H M] [MeasurableSpace M] (ν : Measure M) (m : M) {P : Type*}
    (a : P → M → ℝ → M) : Prop where
  smooth : ∀ p x, PiecewiseC1 I (a p x) 1
  meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => a p x t
  spread : ∀ U ∈ 𝓝 m, ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, (∀ x, a p x t ∈ U) ∨
    ∀ A, MeasurableSet A → ν {x | a p x t ∈ A} ≤ C * ν A
  misses : ∀ p, ∀ b : ℝ → M, PiecewiseC1 I b 1 → (∀ t ∈ Icc (0 : ℝ) 1, b t ≠ m) →
    ∀ᵐ x ∂ν, Apart (a p x) b
  speed : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ p x, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
    ℓ (a p x t) (vel (a p x) t) ≤ C
  equi : ∀ ε > 0, ∃ δ > 0, ∀ p x, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
    dist (a p x s) (a p x t) < ε

variable {m : M} {a b : P → M → ℝ → M}

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
lemma ae_affine {p : ℝ → Prop} (h : ∀ᵐ t : ℝ, p t) {α : ℝ} (hα : α ≠ 0) (β : ℝ) :
    ∀ᵐ t : ℝ, p (α * t + β) := by
  have a1 : Measure.QuasiMeasurePreserving (fun s : ℝ => α * s) volume volume :=
    ⟨measurable_const_mul α, by
      rw [Real.map_volume_mul_left hα]; exact Measure.smul_absolutelyContinuous⟩
  exact ((measurePreserving_add_right volume β).quasiMeasurePreserving.comp a1).ae h

omit [MeasurableSpace M] in
/-- The speed of a curve that is run through at another speed. -/
lemma gauge_affine {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c c' : ℝ → M} (hc : PiecewiseC1 I c 1) {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C) {α β : ℝ} (hα : α ≠ 0) {A : Set ℝ}
    (hA : IsOpen A) (hm : ∀ t ∈ A, α * t + β ∈ Icc (0 : ℝ) 1) (he : ∀ t ∈ A, c' t = c (α * t + β)) :
    ∀ᵐ t : ℝ, t ∈ A → ℓ (c' t) (vel c' t) ≤ |α| * C := by
  filter_upwards [ae_affine (h.and (ae_mdifferentiableAt_of_piecewise hc)) hα β] with t h1 ht
  have e : c' =ᶠ[𝓝 t] fun t => c (α * t + β) := by
    filter_upwards [hA.mem_nhds ht] with r hr using he r hr
  refine (gauge_vel_congr ℓ e).trans_le ?_
  rw [vel_comp_affine (h1.2 (hm t ht)), hℓ.smul]
  exact mul_le_mul_of_nonneg_left (h1.1 (hm t ht)) (abs_nonneg _)

omit [MeasurableSpace M] in
lemma speed_jn {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c c' : ℝ → M} (hc : PiecewiseC1 I c 1)
    (hc' : PiecewiseC1 I c' 1) {C D : ℝ} (hC : 0 ≤ C) (hD : 0 ≤ D)
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C)
    (h' : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c' t) (vel c' t) ≤ D) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (jn c c' t) (vel (jn c c') t) ≤ 2 * (C + D) := by
  have h1 := gauge_affine hℓ hc h (c' := jn c c') (α := 2) (β := 0) two_ne_zero
    (isOpen_Ioo (a := 0) (b := 1 / 2)) (fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    fun t ht => by rw [jn_left _ _ ht.2.le, add_zero]
  have h2 := gauge_affine hℓ hc' h' (c' := jn c c') (α := 2) (β := -1) two_ne_zero
    (isOpen_Ioo (a := 1 / 2) (b := 1)) (fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    fun t ht => by rw [jn, if_neg (not_le.2 ht.1)]; congr 1
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1 / 2, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 ((((countable_singleton 1).insert _).insert _).measure_zero _)
  filter_upwards [h1, h2, h3] with t g1 g2 g3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at g3
  have t0 : 0 < t := lt_of_le_of_ne ht.1 (Ne.symm g3.1)
  have t1 : t < 1 := lt_of_le_of_ne ht.2 g3.2.2
  rw [abs_two] at g1 g2
  rcases lt_or_gt_of_ne g3.2.1 with h | h
  · linarith [g1 ⟨t0, h⟩]
  · linarith [g2 ⟨h, t1⟩]

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
lemma jn_apart {c c' e : ℝ → M} (h : Apart c e) (h' : Apart c' e) : Apart (jn c c') e :=
  fun s hs t ht => (jn_mem (A := {x | x ≠ e t}) (fun s hs => h s hs t ht)
    (fun s hs => h' s hs t ht) s hs)

/-- **Joining two families.** -/
theorem Fam.jn (ha : Fam I ν m a) (hb : Fam I ν m b) (h : ∀ p x, a p x 1 = b p x 0) :
    Fam I ν m fun p x => jn (a p x) (b p x) where
  smooth := fun p x => piecewiseC1_jn (ha.smooth p x) (hb.smooth p x) (h p x)
  meas := fun p t ht => by
    rcases le_or_gt t (1 / 2) with h1 | h1
    · simp_rw [jn_left _ _ h1]
      exact ha.meas p _ ⟨by linarith [ht.1], by linarith⟩
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h1)]
      exact hb.meas p _ ⟨by linarith, by linarith [ht.2]⟩
  spread := fun U hU => by
    obtain ⟨C, hC, h1⟩ := ha.spread U hU
    obtain ⟨D, hD, h2⟩ := hb.spread U hU
    refine ⟨max C D, (max_lt hC.lt_top hD.lt_top).ne, fun p t ht => ?_⟩
    rcases le_or_gt t (1 / 2) with h3 | h3
    · simp_rw [jn_left _ _ h3]
      refine (h1 p _ ⟨by linarith [ht.1], by linarith⟩).imp id fun h4 A hA => ?_
      exact (h4 A hA).trans (mul_le_mul_right' (le_max_left _ _) _)
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h3)]
      refine (h2 p _ ⟨by linarith, by linarith [ht.2]⟩).imp id fun h4 A hA => ?_
      exact (h4 A hA).trans (mul_le_mul_right' (le_max_right _ _) _)
  misses := fun p e he hem => by
    filter_upwards [ha.misses p e he hem, hb.misses p e he hem] with x h1 h2 using jn_apart h1 h2
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    obtain ⟨D, hD, h2⟩ := hb.speed ℓ hℓ
    exact ⟨2 * (C + D), by positivity, fun p x => speed_jn hℓ (ha.smooth p x) (hb.smooth p x) hC hD
      (h1 p x) (h2 p x)⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := ha.equi (ε / 2) (by linarith)
    obtain ⟨δ', hδ', h2⟩ := hb.equi (ε / 2) (by linarith)
    have hle : ∀ p x, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, s ≤ t →
        dist s t < min δ δ' / 2 →
        dist (KhesinClosed.jn (a p x) (b p x) s) (KhesinClosed.jn (a p x) (b p x) t) < ε := by
      intro p x s hs t ht hst hd
      rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)] at hd
      have d1 : 2 * (t - s) < δ := by linarith [min_le_left δ δ']
      have d2 : 2 * (t - s) < δ' := by linarith [min_le_right δ δ']
      have k1 : ∀ s t, s ∈ Icc (0 : ℝ) (1 / 2) → t ∈ Icc (0 : ℝ) (1 / 2) → s ≤ t →
          2 * (t - s) < δ → dist (a p x (2 * s)) (a p x (2 * t)) < ε / 2 := fun s t hs ht hst hd =>
        h1 p x _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
          (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
      have k2 : ∀ s t, s ∈ Icc (1 / 2 : ℝ) 1 → t ∈ Icc (1 / 2 : ℝ) 1 → s ≤ t →
          2 * (t - s) < δ' → dist (b p x (2 * s - 1)) (b p x (2 * t - 1)) < ε / 2 :=
        fun s t hs ht hst hd =>
        h2 p x _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
          (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
      rcases le_total t (1 / 2) with h3 | h3
      · rw [jn_left _ _ (hst.trans h3), jn_left _ _ h3]
        linarith [k1 s t ⟨hs.1, hst.trans h3⟩ ⟨ht.1, h3⟩ hst d1]
      rcases le_total s (1 / 2) with h4 | h4
      · rw [jn_left _ _ h4, jn_right (h p x) h3]
        have e1 := k1 s (1 / 2) ⟨hs.1, h4⟩ ⟨by norm_num, le_rfl⟩ h4 (by linarith)
        have e2 := k2 (1 / 2) t ⟨le_rfl, by norm_num⟩ ⟨h3, ht.2⟩ h3 (by linarith)
        have e3 : a p x (2 * (1 / 2)) = b p x (2 * (1 / 2) - 1) := by
          rw [show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self]; exact h p x
        rw [← e3] at e2
        linarith [dist_triangle (a p x (2 * s)) (a p x (2 * (1 / 2))) (b p x (2 * t - 1))]
      · rw [jn_right (h p x) h4, jn_right (h p x) h3]
        linarith [k2 s t ⟨h4, hs.2⟩ ⟨h3, ht.2⟩ hst d2]
    refine ⟨min δ δ' / 2, by have := lt_min hδ hδ'; linarith, fun p x s hs t ht hd => ?_⟩
    rcases le_total s t with h3 | h3
    · exact hle p x s hs t ht h3 hd
    · rw [dist_comm]; exact hle p x t ht s hs h3 (by rwa [dist_comm])

omit [MeasurableSpace M] in
lemma speed_rev {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c : ℝ → M} (hc : PiecewiseC1 I c 1) {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (rev 1 c t) (vel (rev 1 c) t) ≤ C := by
  have h1 := gauge_affine hℓ hc h (c' := rev 1 c) (α := -1) (β := 1) (by norm_num)
    (isOpen_Ioo (a := 0) (b := 1)) (fun t ht => ⟨by linarith [ht.2], by linarith [ht.1]⟩)
    fun t _ => by rw [rev]; congr 1; ring
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h1, h3] with t g1 g3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at g3
  have := g1 ⟨lt_of_le_of_ne ht.1 (Ne.symm g3.1), lt_of_le_of_ne ht.2 g3.2⟩
  simpa using this

/-- **Reversing the curves.** -/
theorem Fam.rev (ha : Fam I ν m a) : Fam I ν m fun p x => rev 1 (a p x) := by
  have hr : ∀ t ∈ Icc (0 : ℝ) 1, 1 - t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.2], by linarith [ht.1]⟩
  refine ⟨fun p x => piecewiseC1_rev (ha.smooth p x), fun p t ht => ha.meas p _ (hr t ht),
    fun U hU => ?_, fun p e he hem => ?_, fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · obtain ⟨C, hC, h1⟩ := ha.spread U hU
    exact ⟨C, hC, fun p t ht => h1 p _ (hr t ht)⟩
  · filter_upwards [ha.misses p e he hem] with x h1 s hs using h1 _ (hr s hs)
  · obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun p x => speed_rev hℓ (ha.smooth p x) (h1 p x)⟩
  · obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    refine ⟨δ, hδ, fun p x s hs t ht hd => h1 p x _ (hr s hs) _ (hr t ht) ?_⟩
    rw [Real.dist_eq] at hd ⊢
    rw [abs_sub_comm] at hd
    convert hd using 2; ring

/-- **Starting at the image under measure-preserving maps.** -/
theorem Fam.comp (ha : Fam I ν m a) {Q : Type*} (π : Q → P) {φ : Q → M → M}
    (hφ : ∀ q, MeasurePreserving (φ q) ν ν) : Fam I ν m fun q x => a (π q) (φ q x) where
  smooth := fun q x => ha.smooth _ _
  meas := fun q t ht => (ha.meas _ t ht).comp (hφ q).measurable
  spread := fun U hU => by
    obtain ⟨C, hC, h1⟩ := ha.spread U hU
    refine ⟨C, hC, fun q t ht => (h1 (π q) t ht).imp (fun h x => h _) fun h A hA => ?_⟩
    have h2 := (hφ q).measure_preimage ((ha.meas (π q) t ht) hA).nullMeasurableSet
    exact h2.le.trans (h A hA)
  misses := fun q e he hem => (hφ q).quasiMeasurePreserving.ae (ha.misses _ e he hem)
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun q x => h1 _ _⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    exact ⟨δ, hδ, fun q x => h1 _ _⟩

/-! ### Orbits -/

variable [IsManifold I ∞ M]

omit [MeasurableSpace M] in
/-- An integral curve of a smooth field is of class `C¹`. -/
lemma IsCurve.contMDiff {ξ : Field I M} (hξ : SmoothField ∞ ξ)
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {c : ℝ → M} (h : IsCurve ξ c) :
    ContMDiff 𝓘(ℝ, ℝ) I 1 c := fun t => by
  refine contMDiffAt_iff_target.2 ⟨h.continuous.continuousAt, contMDiffAt_iff_contDiffAt.2 ?_⟩
  let e := extChartAt I (c t)
  have h1 : ∀ᶠ s in 𝓝 t, c s ∈ e.source ∧ e.target ∈ 𝓝 (e (c s)) := by
    have h2 : ∀ᶠ y in 𝓝 (c t), y ∈ e.source ∧ e.target ∈ 𝓝 (e y) :=
      inter_mem (extChartAt_source_mem_nhds (I := I) (c t))
        ((continuousAt_extChartAt (I := I) (c t)).eventually
          (eventually_mem_nhds_iff.2 (target_mem_nhds (hI (c t)))))
    exact h.continuous.continuousAt.eventually h2
  refine contDiffAt_one_iff.2 ⟨fun s => (1 : ℝ →L[ℝ] ℝ).smulRight (coord ξ (c t) (e (c s))), _, h1,
    fun s hs => ?_, fun s hs => (h.hasDerivAt hs.1).hasFDerivAt⟩
  have h2 : ContinuousAt (coord ξ (c t)) (e (c s)) := (hξ (c t)).continuousOn.continuousAt hs.2
  have h3 : ContinuousAt (fun s => e (c s)) s := (h.hasDerivAt hs.1).continuousAt
  have h4 : ContinuousAt (fun s => coord ξ (c t) (e (c s))) s :=
    ContinuousAt.comp (g := coord ξ (c t)) (f := fun s => e (c s)) h2 h3
  exact ((ContinuousLinearMap.smulRightL ℝ ℝ _ (1 : ℝ →L[ℝ] ℝ)).continuous.continuousAt.comp
    h4).continuousWithinAt

variable [BorelSpace M] [CompactSpace M] {μ : ThreeForm I M}

/-- **The orbits of a flow**, for times at most one. -/
theorem fam_orbit {ξ : Field I M} (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) {g : ℝ → M → M}
    (hg : IsFlow ξ g) (m : M) :
    Fam I ν m fun (p : Icc (0 : ℝ) 1) x t => g (p * t) x := by
  have hc := continuous_flow_manifold h hν hg
  have hsm : ∀ x, ContMDiff 𝓘(ℝ, ℝ) I 1 fun t => g t x := fun x =>
    (isCurve_flow hg x).contMDiff h.smooth h.interior
  refine ⟨fun p x => ⟨∅, fun s t _ _ _ _ => ?_⟩, fun p t _ => ?_, fun U _ => ?_, fun p e he _ => ?_,
    fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · have h1 : ContDiff ℝ 1 fun t : ℝ => (p : ℝ) * t := by fun_prop
    exact ((hsm x).comp h1.contMDiff).contMDiffOn
  · exact (hc.comp (Continuous.prodMk_right _)).measurable
  · refine ⟨1, by simp, fun p t _ => Or.inr fun A hA => ?_⟩
    rw [one_mul]
    exact ((flow_pres h hν hg _).measure_preimage hA.nullMeasurableSet).le
  · filter_upwards [measure_eq_zero_iff_ae_notMem.1 (orbit_meets_null h hν hg he)] with x hx s _ t
      ht
      h2 using hx ⟨_, t, ht, h2⟩
  · obtain ⟨C, hC, h1⟩ := hℓ.field h.interior h.smooth
    refine ⟨C, hC, fun p x => Eventually.of_forall fun t _ => ?_⟩
    have h2 : (fun t => g ((p : ℝ) * t) x) = fun t => (fun t => g t x) ((p : ℝ) * t + 0) := by
      funext t; rw [add_zero]
    have h3 := (hg.deriv x (p * t + 0))
    have h4 : vel (I := I) (fun t => g ((p : ℝ) * t) x) t =
        (p : ℝ) • (ξ (g ((p : ℝ) * t + 0) x) : KhesinCorrected.E3) := by
      rw [h2]
      refine (vel_comp_affine (c := fun t => g t x) h3.mdifferentiableAt).trans ?_
      congr 1
      unfold vel
      rw [h3.mfderiv]
      change (1 : ℝ) • (ξ (g ((p : ℝ) * t + 0) x) : KhesinCorrected.E3) = _
      rw [one_smul]
    rw [h4]
    refine (le_of_eq (hℓ.smul (g ((p : ℝ) * t) x) (p : ℝ) (ξ (g ((p : ℝ) * t + 0) x) :
      KhesinCorrected.E3))).trans ?_
    rw [add_zero, abs_of_nonneg p.2.1]
    exact (mul_le_of_le_one_left (hℓ.nonneg _ _) p.2.2).trans (h1 _)
  · have h1 : UniformContinuousOn (fun q : ℝ × M => g q.1 q.2) (Icc 0 1 ×ˢ univ) :=
      (isCompact_Icc.prod isCompact_univ).uniformContinuousOn_of_continuous hc.continuousOn
    obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 h1 ε hε
    refine ⟨δ, hδ, fun p x s hs t ht hd => h2 (p * s, x) ⟨?_, trivial⟩ (p * t, x) ⟨?_, trivial⟩ ?_⟩
    · exact ⟨mul_nonneg p.2.1 hs.1, mul_le_one₀ p.2.2 hs.1 hs.2⟩
    · exact ⟨mul_nonneg p.2.1 ht.1, mul_le_one₀ p.2.2 ht.1 ht.2⟩
    · rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq, ← mul_sub, abs_mul,
        abs_of_nonneg p.2.1]
      exact (mul_le_of_le_one_left (abs_nonneg _) p.2.2).trans_lt hd

end

end MathlibExt.KhesinClosed
