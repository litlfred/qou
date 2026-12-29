import Mathlib.Analysis.InnerProductSpace.MeanErgodic
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Function.SimpleFuncDenseLp
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# The mean ergodic theorem in `L¹` for a measure-preserving flow

`μ` is a finite measure and `g` a jointly measurable flow that preserves it. For integrable `f`
the time averages `T⁻¹ ∫₀ᵀ f (g_t x) dt` converge in `L¹(μ)` (`exists_tendsto_avg`). For two
flows on one space, the double averages converge in `L¹` as the two times tend to infinity
independently (`exists_tendsto_avg₂`), and the limit has the integral of `f`.

Mathlib has the mean ergodic theorem for one contraction of a Hilbert space. The steps here are:
`L²` to `L¹` by density, and a discrete time to a continuous one.

Archimedean step: T3 exists_tendsto_avg
-/

open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.AsymptoticLinking

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

/-- The `L¹` size, `∫ ‖f‖`. -/
noncomputable def n1 (μ : Measure Ω) (f : Ω → ℝ) : ℝ≥0∞ := ∫⁻ x, ‖f x‖ₑ ∂μ

lemma n1_add_le {f h : Ω → ℝ} (hf : AEStronglyMeasurable f μ) :
    n1 μ (fun x => f x + h x) ≤ n1 μ f + n1 μ h := by
  unfold n1
  rw [← lintegral_add_left' hf.enorm]
  exact lintegral_mono fun x => enorm_add_le _ _

lemma n1_sub_comm (f h : Ω → ℝ) : n1 μ (fun x => f x - h x) = n1 μ (fun x => h x - f x) := by
  unfold n1; congr 1; funext x; rw [← enorm_neg, neg_sub]

lemma n1_triangle {f h k : Ω → ℝ} (hf : AEStronglyMeasurable f μ) (hh : AEStronglyMeasurable h μ) :
    n1 μ (fun x => f x - k x) ≤ n1 μ (fun x => f x - h x) + n1 μ (fun x => h x - k x) := by
  have := n1_add_le (μ := μ) (f := fun x => f x - h x) (h := fun x => h x - k x) (hf.sub hh)
  simpa using this

/-- A measure-preserving flow. -/
structure MFlow (μ : Measure Ω) where
  g : ℝ → Ω → Ω
  meas : Measurable (Function.uncurry g)
  add : ∀ s t x, g (s + t) x = g s (g t x)
  zero : ∀ x, g 0 x = x
  pres : ∀ t, MeasurePreserving (g t) μ μ

/-- The time average `T⁻¹ ∫₀ᵀ f (g_t x) dt`. -/
noncomputable def avg (G : MFlow μ) (T : ℝ) (f : Ω → ℝ) (x : Ω) : ℝ :=
  T⁻¹ * ∫ t in (0 : ℝ)..T, f (G.g t x)

section Flow

variable [SFinite μ] (G : MFlow μ)

lemma quasi (T : ℝ) : Measure.QuasiMeasurePreserving (fun p : Ω × ℝ => G.g p.2 p.1)
    (μ.prod (volume.restrict (Ioc 0 T))) μ := by
  refine ⟨G.meas.comp measurable_swap, ?_⟩
  refine Measure.AbsolutelyContinuous.mk fun s hs h0 => ?_
  have hm : Measurable fun p : Ω × ℝ => G.g p.2 p.1 := G.meas.comp measurable_swap
  rw [Measure.map_apply hm hs, Measure.prod_apply_symm (hm hs)]
  refine (lintegral_eq_zero_iff' ?_).2 (Eventually.of_forall fun t => ?_)
  · exact (measurable_measure_prodMk_right (hm hs)).aemeasurable
  · show μ ((G.g t) ⁻¹' s) = 0
    rw [(G.pres t).measure_preimage hs.nullMeasurableSet, h0]

/-- `∬ ‖f (g_t x)‖ dt dx = T ‖f‖₁`. -/
lemma lintegral_flow {f : Ω → ℝ} (hf : AEStronglyMeasurable f μ) (s : Set ℝ) :
    ∫⁻ x, (∫⁻ t in s, ‖f (G.g t x)‖ₑ) ∂μ = volume s * n1 μ f := by
  have hswap : AEMeasurable (Function.uncurry fun (x : Ω) (t : ℝ) => ‖f (G.g t x)‖ₑ)
      (μ.prod (volume.restrict s)) := by
    have hq : Measure.QuasiMeasurePreserving (fun p : Ω × ℝ => G.g p.2 p.1)
        (μ.prod (volume.restrict s)) μ := by
      refine ⟨G.meas.comp measurable_swap, Measure.AbsolutelyContinuous.mk fun u hu h0 => ?_⟩
      have hm : Measurable fun p : Ω × ℝ => G.g p.2 p.1 := G.meas.comp measurable_swap
      rw [Measure.map_apply hm hu, Measure.prod_apply_symm (hm hu)]
      refine (lintegral_eq_zero_iff' (measurable_measure_prodMk_right (hm hu)).aemeasurable).2
        (Eventually.of_forall fun t => ?_)
      show μ ((G.g t) ⁻¹' u) = 0
      rw [(G.pres t).measure_preimage hu.nullMeasurableSet, h0]
    exact (hf.comp_quasiMeasurePreserving hq).enorm
  rw [lintegral_lintegral_swap hswap]
  have : ∀ t, ∫⁻ x, ‖f (G.g t x)‖ₑ ∂μ = n1 μ f := fun t => by
    have hmp := G.pres t
    unfold n1
    conv_rhs => rw [← hmp.map_eq]
    rw [lintegral_map' (by rw [hmp.map_eq]; exact hf.enorm) hmp.measurable.aemeasurable]
  simp only [this]
  rw [lintegral_const, Measure.restrict_apply MeasurableSet.univ, univ_inter, mul_comm]

lemma aesm_flow {f : Ω → ℝ} (hf : AEStronglyMeasurable f μ) (T : ℝ) :
    AEStronglyMeasurable (fun p : Ω × ℝ => f (G.g p.2 p.1))
      (μ.prod (volume.restrict (Ioc 0 T))) :=
  hf.comp_quasiMeasurePreserving (quasi G T)

lemma aesm_avg {f : Ω → ℝ} (hf : AEStronglyMeasurable f μ) {T : ℝ} (hT : 0 ≤ T) :
    AEStronglyMeasurable (avg G T f) μ := by
  unfold avg
  simp only [intervalIntegral.integral_of_le hT]
  exact ((aesm_flow G hf T).integral_prod_right').const_mul _

/-- Averaging does not increase the `L¹` size. -/
lemma n1_avg_le {f : Ω → ℝ} (hf : AEStronglyMeasurable f μ) {T : ℝ} (hT : 0 < T) :
    n1 μ (avg G T f) ≤ n1 μ f := by
  have h1 : n1 μ (avg G T f) ≤ ∫⁻ x, (ENNReal.ofReal T⁻¹ *
      ∫⁻ t in Ioc 0 T, ‖f (G.g t x)‖ₑ) ∂μ := by
    refine lintegral_mono fun x => ?_
    unfold avg
    rw [enorm_mul, Real.enorm_eq_ofReal (inv_nonneg.2 hT.le),
      intervalIntegral.integral_of_le hT.le]
    gcongr
    exact enorm_integral_le_lintegral_enorm _
  refine h1.trans ?_
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_flow G hf _,
    Real.volume_Ioc, sub_zero, ← mul_assoc, ← ENNReal.ofReal_mul (inv_nonneg.2 hT.le),
    inv_mul_cancel₀ hT.ne', ENNReal.ofReal_one, one_mul]

/-- For almost every `x`, `t ↦ f (g_t x)` is integrable on bounded intervals. -/
lemma ae_integrable_flow {f : Ω → ℝ} (hf : Integrable f μ) :
    ∀ᵐ x ∂μ, ∀ n : ℕ, IntegrableOn (fun t => f (G.g t x)) (Ioc 0 (n : ℝ)) := by
  rw [ae_all_iff]
  intro n
  have h1 := lintegral_flow G hf.1 (Ioc 0 (n : ℝ))
  have hfin : ∫⁻ x, (∫⁻ t in Ioc 0 (n : ℝ), ‖f (G.g t x)‖ₑ) ∂μ ≠ ⊤ := by
    rw [h1, Real.volume_Ioc]
    exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top hf.2.ne
  have hm := aesm_flow G hf.1 (n : ℝ)
  filter_upwards [ae_lt_top' hm.enorm.lintegral_prod_right' hfin, hm.prodMk_left] with x hx hx'
  exact ⟨hx', hx⟩

lemma avg_sub {f h : Ω → ℝ} (hf : Integrable f μ) (hh : Integrable h μ) {T : ℝ} (hT : 0 ≤ T) :
    avg G T (fun x => f x - h x) =ᵐ[μ] fun x => avg G T f x - avg G T h x := by
  obtain ⟨n, hn⟩ := exists_nat_ge T
  filter_upwards [ae_integrable_flow G hf, ae_integrable_flow G hh] with x hx hx'
  unfold avg
  have h1 : ∀ {k : Ω → ℝ}, IntegrableOn (fun t => k (G.g t x)) (Ioc 0 (n : ℝ)) →
      IntervalIntegrable (fun t => k (G.g t x)) volume 0 T := fun hk =>
    (intervalIntegrable_iff_integrableOn_Ioc_of_le hT).2
      (hk.mono_set (Ioc_subset_Ioc_right hn))
  rw [intervalIntegral.integral_sub (h1 (hx n)) (h1 (hx' n)), mul_sub]

lemma n1_avg_sub_le {f h : Ω → ℝ} (hf : Integrable f μ) (hh : Integrable h μ) {T : ℝ}
    (hT : 0 < T) : n1 μ (fun x => avg G T f x - avg G T h x) ≤ n1 μ (fun x => f x - h x) := by
  refine le_trans (le_of_eq ?_) (n1_avg_le G (hf.1.sub hh.1) hT)
  refine lintegral_congr_ae ?_
  filter_upwards [avg_sub G hf hh hT.le] with x hx
  exact congrArg _ hx.symm

lemma integrable_avg {f : Ω → ℝ} (hf : Integrable f μ) {T : ℝ} (hT : 0 < T) :
    Integrable (avg G T f) μ :=
  ⟨aesm_avg G hf.1 hT.le, (n1_avg_le G hf.1 hT).trans_lt hf.2⟩

end Flow

/-! ### Convergence for bounded functions, by the mean ergodic theorem in `L²` -/

section Bounded

variable (G : MFlow μ) {f : Ω → ℝ} {C : ℝ}

lemma flow_meas (hf : Measurable f) (x : Ω) : Measurable fun t => f (G.g t x) :=
  hf.comp (G.meas.comp (measurable_id.prodMk measurable_const))

lemma ii_bdd (hf : Measurable f) (hC : ∀ x, |f x| ≤ C) (x : Ω) (a b : ℝ) :
    IntervalIntegrable (fun t => f (G.g t x)) volume a b := by
  refine (intervalIntegrable_const (c := C)).mono_fun (flow_meas G hf x).aestronglyMeasurable
    (Eventually.of_forall fun t => ?_)
  change |f (G.g t x)| ≤ |C|
  exact (hC _).trans (le_abs_self C)

lemma iterate_eq (n : ℕ) (x : Ω) : (G.g 1)^[n] x = G.g n x := by
  induction n with
  | zero => rw [Function.iterate_zero, Nat.cast_zero, G.zero]; rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, ← G.add]; congr 1; push_cast; ring

lemma avg_nat (hf : Measurable f) (hC : ∀ x, |f x| ≤ C) (n : ℕ) (x : Ω) :
    avg G n f x = birkhoffAverage ℝ (G.g 1) (avg G 1 f) n x := by
  unfold birkhoffAverage birkhoffSum avg
  rw [smul_eq_mul]
  congr 1
  have h := intervalIntegral.sum_integral_adjacent_intervals (μ := volume)
    (f := fun t => f (G.g t x)) (a := fun k : ℕ => (k : ℝ)) (n := n)
    fun k _ => ii_bdd G hf hC x _ _
  beta_reduce at h
  rw [Nat.cast_zero] at h
  rw [← h]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [inv_one, one_mul, iterate_eq]
  have := intervalIntegral.integral_comp_add_right (a := 0) (b := 1)
    (fun t => f (G.g t x)) (k : ℝ)
  rw [zero_add, add_comm (1 : ℝ)] at this
  push_cast
  rw [← this]
  exact intervalIntegral.integral_congr fun t _ => by rw [G.add]

lemma abs_avg_le (hC : ∀ x, |f x| ≤ C) {T : ℝ} (hT : 0 < T) (x : Ω) :
    |avg G T f x| ≤ C := by
  unfold avg
  have := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := T) (C := C)
    (f := fun t => f (G.g t x)) fun t _ => hC _
  rw [abs_mul, abs_of_pos (inv_pos.2 hT), inv_mul_le_iff₀ hT]
  rw [sub_zero, abs_of_pos hT, Real.norm_eq_abs] at this
  linarith

lemma abs_avg_sub_floor (hf : Measurable f) (hC : ∀ x, |f x| ≤ C) {T : ℝ} (hT : 1 ≤ T) (x : Ω) :
    |avg G T f x - avg G (⌊T⌋₊ : ℝ) f x| ≤ 2 * C / T := by
  set n := ⌊T⌋₊
  have hn1 : (n : ℝ) ≤ T := Nat.floor_le (by linarith)
  have hn2 : T < n + 1 := Nat.lt_floor_add_one T
  have hn : (1 : ℝ) ≤ n := by exact_mod_cast (Nat.one_le_floor_iff T).2 hT
  have hT0 : 0 < T := by linarith
  have hn0 : (0 : ℝ) < n := by linarith
  have hC0 : 0 ≤ C := (abs_nonneg _).trans (hC x)
  have hadd := intervalIntegral.integral_add_adjacent_intervals (ii_bdd G hf hC x 0 n)
    (ii_bdd G hf hC x n T)
  have h1 := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := (n : ℝ)) (C := C)
    (f := fun t => f (G.g t x)) fun t _ => hC _
  have h2 := intervalIntegral.norm_integral_le_of_norm_le_const (a := (n : ℝ)) (b := T) (C := C)
    (f := fun t => f (G.g t x)) fun t _ => hC _
  rw [sub_zero, abs_of_pos hn0, Real.norm_eq_abs] at h1
  rw [abs_of_nonneg (by linarith), Real.norm_eq_abs] at h2
  set I := ∫ t in (0 : ℝ)..n, f (G.g t x)
  set J := ∫ t in (n : ℝ)..T, f (G.g t x)
  have e : avg G T f x - avg G (n : ℝ) f x = (J - (T - n) * (I / n)) / T := by
    unfold avg
    rw [← hadd]
    change T⁻¹ * (I + J) - (n : ℝ)⁻¹ * I = _
    field_simp
    ring
  rw [e, abs_div, abs_of_pos hT0]
  gcongr
  have h3 : |I / n| ≤ C := by rw [abs_div, abs_of_pos hn0, div_le_iff₀ hn0]; exact h1
  calc |J - (T - n) * (I / n)| ≤ |J| + |(T - n) * (I / n)| := abs_sub _ _
    _ ≤ C * 1 + 1 * C := by
      rw [abs_mul, abs_of_nonneg (by linarith : 0 ≤ T - n)]
      refine add_le_add (h2.trans ?_) ?_
      · exact mul_le_mul_of_nonneg_left (by linarith) hC0
      · exact mul_le_mul (by linarith) h3 (abs_nonneg _) zero_le_one
    _ = 2 * C := by ring

/-- For bounded `f` the averages over integer times converge in `L¹`. -/
theorem tendsto_avg_nat [IsFiniteMeasure μ] (hf : Measurable f) (hC : ∀ x, |f x| ≤ C) :
    ∃ P : Ω → ℝ, Integrable P μ ∧
      Tendsto (fun n : ℕ => n1 μ fun x => avg G n f x - P x) atTop (𝓝 0) := by
  have hFm : AEStronglyMeasurable (avg G 1 f) μ :=
    aesm_avg G hf.aestronglyMeasurable zero_le_one
  have hF : MemLp (avg G 1 f) 2 μ := MemLp.of_bound hFm C (Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs]; exact abs_avg_le G hC one_pos x)
  let K := Lp.compMeasurePreservingₗᵢ ℝ (E := ℝ) (p := 2) (G.g 1) (G.pres 1)
  have hK : ‖K.toContinuousLinearMap‖ ≤ 1 := K.norm_toContinuousLinearMap_le
  have hlim := K.toContinuousLinearMap.tendsto_birkhoffAverage_orthogonalProjection hK
    (hF.toLp (avg G 1 f))
  set P : Lp ℝ 2 μ := ((K.toContinuousLinearMap.eqLocus (1 : Lp ℝ 2 μ →L[ℝ] Lp ℝ 2 μ)).orthogonalProjectionOnto
    (hF.toLp (avg G 1 f)) : Lp ℝ 2 μ)
  have hit : ∀ k : ℕ, (K.toContinuousLinearMap^[k] (hF.toLp (avg G 1 f)) : Lp ℝ 2 μ) =ᵐ[μ]
      fun x => avg G 1 f ((G.g 1)^[k] x) := by
    intro k
    induction k with
    | zero => exact hF.coeFn_toLp
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      refine (Lp.coeFn_compMeasurePreserving _ (G.pres 1)).trans ?_
      refine ((G.pres 1).quasiMeasurePreserving.ae_eq_comp ih).trans ?_
      exact Eventually.of_forall fun x => by
        simp only [Function.comp_apply, Function.iterate_succ_apply]
  have hav : ∀ n : ℕ, (birkhoffAverage ℝ K.toContinuousLinearMap _root_.id n
      (hF.toLp (avg G 1 f)) : Lp ℝ 2 μ) =ᵐ[μ] fun x => avg G n f x := by
    intro n
    unfold birkhoffAverage birkhoffSum
    refine (Lp.coeFn_smul _ _).trans ?_
    have hs : ((∑ k ∈ Finset.range n, _root_.id (K.toContinuousLinearMap^[k]
        (hF.toLp (avg G 1 f))) : Lp ℝ 2 μ) : Ω → ℝ) =ᵐ[μ]
        fun x => ∑ k ∈ Finset.range n, avg G 1 f ((G.g 1)^[k] x) := by
      induction n with
      | zero => first | exact Lp.coeFn_zero ℝ 2 μ | simpa [Function.comp_def] using Lp.coeFn_zero ℝ 2 μ | (convert Lp.coeFn_zero ℝ 2 μ using 2 <;> simp [Function.comp_def])
      | succ n ihn =>
        rw [Finset.sum_range_succ]
        filter_upwards [Lp.coeFn_add (∑ k ∈ Finset.range n, _root_.id (K.toContinuousLinearMap^[k]
          (hF.toLp (avg G 1 f)))) (_root_.id (K.toContinuousLinearMap^[n]
          (hF.toLp (avg G 1 f)))), ihn, hit n] with x h1 h2 h3
        rw [h1, Pi.add_apply, h2, Finset.sum_range_succ]
        exact congrArg _ h3
    filter_upwards [hs] with x hx
    rw [Pi.smul_apply, hx, avg_nat G hf hC]
    rfl
  have hPi : Integrable P μ := (Lp.memLp P).integrable one_le_two
  refine ⟨P, hPi, ?_⟩
  rw [Lp.tendsto_Lp_iff_tendsto_eLpNorm'] at hlim
  have hbd : ∀ n : ℕ, n1 μ (fun x => avg G n f x - P x) ≤
      eLpNorm (⇑(birkhoffAverage ℝ K.toContinuousLinearMap _root_.id n
        (hF.toLp (avg G 1 f))) - ⇑P) 2 μ * μ univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / (2 : ℝ≥0∞).toReal) := by
    intro n
    refine le_trans (le_of_eq ?_) (eLpNorm_le_eLpNorm_mul_rpow_measure_univ one_le_two
      ((Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _)))
    rw [eLpNorm_one_eq_lintegral_enorm ((Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _))]
    refine lintegral_congr_ae ?_
    filter_upwards [hav n] with x hx
    rw [Pi.sub_apply, hx]
    all_goals try exact (Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ?_ (fun _ => zero_le) hbd
  have hne : μ univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / (2 : ℝ≥0∞).toReal) ≠ ⊤ :=
    ENNReal.rpow_ne_top_of_nonneg (by norm_num) (measure_ne_top μ _)
  simpa using ENNReal.Tendsto.mul_const hlim (Or.inr hne)

end Bounded

/-! ### All integrable functions -/

section General

variable [IsFiniteMeasure μ] (G : MFlow μ) {f : Ω → ℝ}

/-- For bounded `f` the averages converge in `L¹` as `T → ∞` through the reals. -/
theorem tendsto_avg_bdd {C : ℝ} (hf : Measurable f) (hC : ∀ x, |f x| ≤ C) :
    ∃ P : Ω → ℝ, Integrable P μ ∧
      Tendsto (fun T : ℝ => n1 μ fun x => avg G T f x - P x) atTop (𝓝 0) := by
  obtain ⟨P, hP, hlim⟩ := tendsto_avg_nat G hf hC
  refine ⟨P, hP, ?_⟩
  have hfl := hlim.comp (tendsto_nat_floor_atTop (α := ℝ))
  have hc : Tendsto (fun T : ℝ => ENNReal.ofReal (2 * C / T) * μ univ) atTop (𝓝 0) := by
    have h1 : Tendsto (fun T : ℝ => ENNReal.ofReal (2 * C / T)) atTop (𝓝 0) := by
      have := ENNReal.tendsto_ofReal (tendsto_const_nhds.div_atTop tendsto_id :
        Tendsto (fun T : ℝ => 2 * C / T) atTop (𝓝 0))
      rwa [ENNReal.ofReal_zero] at this
    simpa using ENNReal.Tendsto.mul_const h1 (Or.inr (measure_ne_top μ univ))
  have hsum := hc.add hfl
  rw [add_zero] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
    (Eventually.of_forall fun _ => zero_le) ?_
  filter_upwards [eventually_ge_atTop (1 : ℝ)] with T hT
  have hT0 : 0 < T := by linarith
  refine (n1_triangle (h := avg G (⌊T⌋₊ : ℝ) f) (aesm_avg G hf.aestronglyMeasurable hT0.le)
    (aesm_avg G hf.aestronglyMeasurable (Nat.cast_nonneg _))).trans ?_
  refine add_le_add ?_ le_rfl
  calc n1 μ (fun x => avg G T f x - avg G (⌊T⌋₊ : ℝ) f x)
      ≤ ∫⁻ _, ENNReal.ofReal (2 * C / T) ∂μ := lintegral_mono fun x => by
        rw [Real.enorm_eq_ofReal_abs]
        exact ENNReal.ofReal_le_ofReal (abs_avg_sub_floor G hf hC hT x)
    _ = _ := lintegral_const _

/-- **Mean ergodic theorem in `L¹` for a flow.** The time averages of an integrable function
converge in `L¹`. -/
theorem exists_tendsto_avg (hf : Integrable f μ) :
    ∃ P : Ω → ℝ, Integrable P μ ∧
      Tendsto (fun T : ℝ => n1 μ fun x => avg G T f x - P x) atTop (𝓝 0) := by
  have hmem : ∀ T : ℝ, MemLp (avg G (max T 1) f) 1 μ := fun T =>
    memLp_one_iff_integrable.2 (integrable_avg G hf (lt_max_of_lt_right one_pos))
  let u : ℝ → Lp ℝ 1 μ := fun T => (hmem T).toLp _
  have hcau : CauchySeq u := by
    rw [EMetric.cauchySeq_iff]
    intro ε hε
    have hε4 : ε / 4 ≠ 0 := (ENNReal.div_pos hε.ne' (by norm_num)).ne'
    obtain ⟨h, hh, hhm⟩ := (memLp_one_iff_integrable.2 hf).exists_simpleFunc_eLpNorm_sub_lt
      ENNReal.one_ne_top hε4
    have hhi : Integrable h μ := memLp_one_iff_integrable.1 hhm
    have hfh : n1 μ (fun x => f x - h x) < ε / 4 := by
      rw [eLpNorm_one_eq_lintegral_enorm (hf.aestronglyMeasurable.sub hhi.aestronglyMeasurable)] at hh; exact hh
    obtain ⟨C, hC⟩ := h.exists_forall_norm_le
    obtain ⟨P, hP, hlim⟩ := tendsto_avg_bdd G h.measurable hC
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim.eventually (gt_mem_nhds (pos_iff_ne_zero.2 hε4)))
    refine ⟨max N 1, fun S hS T hT => ?_⟩
    have key : ∀ T ≥ max N 1, n1 μ (fun x => avg G (max T 1) f x - P x) < ε / 4 + ε / 4 := by
      intro T hT
      have hT0 : 0 < max T 1 := lt_max_of_lt_right one_pos
      refine (n1_triangle (h := avg G (max T 1) h) (aesm_avg G hf.1 hT0.le)
        (aesm_avg G hhi.1 hT0.le)).trans_lt ?_
      exact ENNReal.add_lt_add ((n1_avg_sub_le G hf hhi hT0).trans_lt hfh)
        (hN _ (((le_max_left _ _).trans hT).trans (le_max_left _ _)))
    rw [Lp.edist_toLp_toLp, eLpNorm_one_eq_lintegral_enorm ((hmem S).aestronglyMeasurable.sub (hmem T).aestronglyMeasurable)]
    change n1 μ (fun x => avg G (max S 1) f x - avg G (max T 1) f x) < ε
    refine (n1_triangle (h := P) (hmem S).aestronglyMeasurable hP.aestronglyMeasurable).trans_lt ?_
    have h2 := key T hT
    rw [n1_sub_comm] at h2
    refine (ENNReal.add_lt_add (key S hS) h2).trans_le (le_of_eq ?_)
    calc ε / 4 + ε / 4 + (ε / 4 + ε / 4) = 4 * (ε / 4) := by ring
      _ = ε := ENNReal.mul_div_cancel (by norm_num) (by norm_num)
  obtain ⟨P, hP⟩ := cauchySeq_tendsto_of_complete hcau
  refine ⟨P, memLp_one_iff_integrable.1 (Lp.memLp P), ?_⟩
  rw [Lp.tendsto_Lp_iff_tendsto_eLpNorm'] at hP
  refine hP.congr' ?_
  filter_upwards [eventually_ge_atTop (1 : ℝ)] with T hT
  rw [eLpNorm_one_eq_lintegral_enorm ((Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _))]
  refine lintegral_congr_ae ?_
  filter_upwards [(hmem T).coeFn_toLp] with x hx
  rw [Pi.sub_apply, hx, max_eq_left hT]

/-- Averaging keeps the integral. -/
lemma integral_avg (hf : Integrable f μ) {T : ℝ} (hT : 0 < T) :
    ∫ x, avg G T f x ∂μ = ∫ x, f x ∂μ := by
  have hint : Integrable (fun p : Ω × ℝ => f (G.g p.2 p.1))
      (μ.prod (volume.restrict (Ioc 0 T))) := by
    refine ⟨aesm_flow G hf.1 T, ?_⟩
    have h := lintegral_flow G hf.1 (Ioc 0 T)
    unfold HasFiniteIntegral
    rw [lintegral_prod _ (aesm_flow G hf.1 T).enorm, h, Real.volume_Ioc]
    exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top hf.2
  unfold avg
  simp only [intervalIntegral.integral_of_le hT.le]
  rw [integral_const_mul, integral_integral_swap hint]
  have : ∀ t, ∫ x, f (G.g t x) ∂μ = ∫ x, f x ∂μ := fun t => by
    have hmp := G.pres t
    conv_rhs => rw [← hmp.map_eq]
    rw [integral_map hmp.measurable.aemeasurable (by rw [hmp.map_eq]; exact hf.1)]
  simp only [this]
  rw [integral_const, measureReal_restrict_apply MeasurableSet.univ, univ_inter,
    Real.volume_real_Ioc_of_le hT.le, sub_zero, smul_eq_mul, ← mul_assoc,
    inv_mul_cancel₀ hT.ne', one_mul]

omit [IsFiniteMeasure μ] in
/-- Convergence in `L¹` gives convergence of the integrals. -/
lemma tendsto_integral_of_n1 {ι : Type*} {l : Filter ι} {u : ι → Ω → ℝ} {P : Ω → ℝ}
    (hP : Integrable P μ) (hu : ∀ᶠ i in l, Integrable (u i) μ)
    (h : Tendsto (fun i => n1 μ fun x => u i x - P x) l (𝓝 0)) :
    Tendsto (fun i => ∫ x, u i x ∂μ) l (𝓝 (∫ x, P x ∂μ)) :=
  tendsto_integral_of_L1 P hP.aestronglyMeasurable hu h

/-- **Two flow times.** For two measure-preserving flows on one finite measure space and
integrable `f`, the double averages converge in `L¹` as both times tend to infinity
independently. The limit has the integral of `f`. -/
theorem exists_tendsto_avg₂ (H : MFlow μ) (hf : Integrable f μ) :
    ∃ Q : Ω → ℝ, Integrable Q μ ∧ ∫ x, Q x ∂μ = ∫ x, f x ∂μ ∧
      Tendsto (fun p : ℝ × ℝ => n1 μ fun x => avg G p.1 (avg H p.2 f) x - Q x)
        (atTop ×ˢ atTop) (𝓝 0) := by
  obtain ⟨P, hP, hPl⟩ := exists_tendsto_avg H hf
  obtain ⟨Q, hQ, hQl⟩ := exists_tendsto_avg G hP
  have hlim : Tendsto (fun p : ℝ × ℝ => n1 μ fun x => avg G p.1 (avg H p.2 f) x - Q x)
      (atTop ×ˢ atTop) (𝓝 0) := by
    have hs := (hPl.comp tendsto_snd).add (hQl.comp (tendsto_fst (f := atTop) (g := atTop)))
    rw [add_zero] at hs
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hs
      (Eventually.of_forall fun _ => zero_le) ?_
    filter_upwards [(eventually_gt_atTop (0 : ℝ)).prod_mk (eventually_gt_atTop (0 : ℝ))]
      with p hp
    refine (n1_triangle (h := avg G p.1 P)
      (integrable_avg G (integrable_avg H hf hp.2) hp.1).1 (integrable_avg G hP hp.1).1).trans ?_
    exact add_le_add (n1_avg_sub_le G (integrable_avg H hf hp.2) hP hp.1) le_rfl
  refine ⟨Q, hQ, ?_, hlim⟩
  have hev := (eventually_gt_atTop (0 : ℝ)).prod_mk (eventually_gt_atTop (0 : ℝ))
  have h1 := tendsto_integral_of_n1 hQ (hev.mono fun p hp =>
    integrable_avg G (integrable_avg H hf hp.2) hp.1) hlim
  refine tendsto_nhds_unique h1 (tendsto_const_nhds.congr' ?_)
  filter_upwards [hev] with p hp
  rw [integral_avg G (integrable_avg H hf hp.2) hp.1, integral_avg H hf hp.2]

end General

end MathlibExt.AsymptoticLinking
