import QOU.Transcendental.MathlibExt.AsymptoticLinking.MeanErgodicFlow

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps

`μ` is a finite measure. For a measure-preserving map `φ` and integrable `f` the averages
`n⁻¹ ∑_{k<n} f (φᵏ x)` converge in `L¹(μ)` (`exists_tendsto_bav`). For two maps the double averages
converge as the two numbers tend to infinity independently (`exists_tendsto_bav₂`), and the limit
has the integral of `f`.

Archimedean step: T3 exists_tendsto_bav
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}

/-- The average `n⁻¹ ∑_{k<n} f (φᵏ x)`. -/
noncomputable def bav (φ : Ω → Ω) (n : ℕ) (f : Ω → ℝ) (x : Ω) : ℝ :=
  (n : ℝ)⁻¹ * ∑ k ∈ Finset.range n, f (φ^[k] x)

lemma n1_comp (hφ : MeasurePreserving φ μ μ) (hf : AEStronglyMeasurable f μ) :
    n1 μ (fun x => f (φ x)) = n1 μ f := by
  unfold n1
  conv_rhs => rw [← hφ.map_eq]
  rw [lintegral_map' (by rw [hφ.map_eq]; exact hf.enorm) hφ.measurable.aemeasurable]

lemma integrable_bav (hφ : MeasurePreserving φ μ μ) (hf : Integrable f μ) (n : ℕ) :
    Integrable (bav φ n f) μ :=
  (integrable_finset_sum _ fun k _ => (hφ.iterate k).integrable_comp_of_integrable hf).const_mul _

lemma n1_sum_le {ι : Type*} (s : Finset ι) {F : ι → Ω → ℝ}
    (hF : ∀ i ∈ s, AEStronglyMeasurable (F i) μ) :
    n1 μ (fun x => ∑ i ∈ s, F i x) ≤ ∑ i ∈ s, n1 μ (F i) := by
  unfold n1
  rw [← lintegral_finset_sum' _ fun i hi => (hF i hi).enorm]
  exact lintegral_mono fun x => enorm_sum_le _ _

lemma n1_const_mul (c : ℝ) (f : Ω → ℝ) : n1 μ (fun x => c * f x) = ‖c‖ₑ * n1 μ f := by
  unfold n1
  simp only [enorm_mul]
  exact lintegral_const_mul' _ _ enorm_ne_top

/-- Averaging does not increase the `L¹` size. -/
lemma n1_bav_le (hφ : MeasurePreserving φ μ μ) (hf : AEStronglyMeasurable f μ) (n : ℕ) :
    n1 μ (bav φ n f) ≤ n1 μ f := by
  unfold bav
  rw [n1_const_mul]
  have h1 : n1 μ (fun x => ∑ k ∈ Finset.range n, f (φ^[k] x)) ≤ n * n1 μ f := by
    refine (n1_sum_le (F := fun k x => f (φ^[k] x)) _ fun k _ =>
      hf.comp_measurePreserving (hφ.iterate k)).trans (le_of_eq ?_)
    rw [Finset.sum_congr rfl fun k _ => n1_comp (hφ.iterate k) hf, Finset.sum_const,
      Finset.card_range, nsmul_eq_mul]
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  refine (mul_le_mul_left' h1 _).trans (le_of_eq ?_)
  have hn' : (0 : ℝ) < n := Nat.cast_pos.2 hn
  rw [← mul_assoc, Real.enorm_eq_ofReal (inv_nonneg.2 hn'.le), ← ENNReal.ofReal_natCast,
    ← ENNReal.ofReal_mul (inv_nonneg.2 hn'.le), inv_mul_cancel₀ hn'.ne', ENNReal.ofReal_one,
        one_mul]

lemma n1_bav_sub_le (hφ : MeasurePreserving φ μ μ) (hf : AEStronglyMeasurable f μ)
    (hh : AEStronglyMeasurable h μ) (n : ℕ) :
    n1 μ (fun x => bav φ n f x - bav φ n h x) ≤ n1 μ (fun x => f x - h x) := by
  have e : (fun x => bav φ n f x - bav φ n h x) = bav φ n fun x => f x - h x := by
    funext x
    simp only [bav, Finset.sum_sub_distrib, mul_sub]
  rw [e]
  exact n1_bav_le hφ (hf.sub hh) n

variable [IsFiniteMeasure μ]

/-- For `f` in `L²` the averages converge in `L¹`. -/
theorem tendsto_bav_of_memLp (hφ : MeasurePreserving φ μ μ) (hF : MemLp f 2 μ) :
    ∃ P : Ω → ℝ, Integrable P μ ∧
      Tendsto (fun n : ℕ => n1 μ fun x => bav φ n f x - P x) atTop (𝓝 0) := by
  let K := Lp.compMeasurePreservingₗᵢ ℝ (E := ℝ) (p := 2) φ hφ
  have hK : ‖K.toContinuousLinearMap‖ ≤ 1 := K.norm_toContinuousLinearMap_le
  have hlim := K.toContinuousLinearMap.tendsto_birkhoffAverage_orthogonalProjection hK (hF.toLp f)
  set P : Lp ℝ 2 μ := ((LinearMap.eqLocus K.toContinuousLinearMap 1).orthogonalProjection
    (hF.toLp f) : Lp ℝ 2 μ)
  have hit : ∀ k : ℕ, (K.toContinuousLinearMap^[k] (hF.toLp f) : Lp ℝ 2 μ) =ᵐ[μ]
      fun x => f (φ^[k] x) := by
    intro k
    induction k with
    | zero => exact hF.coeFn_toLp
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      refine (Lp.coeFn_compMeasurePreserving _ hφ).trans ?_
      refine (hφ.quasiMeasurePreserving.ae_eq_comp ih).trans ?_
      exact Eventually.of_forall fun x => by
        simp only [Function.comp_apply, Function.iterate_succ_apply]
  have hs : ∀ n : ℕ, ((∑ k ∈ Finset.range n, _root_.id (K.toContinuousLinearMap^[k]
      (hF.toLp f)) : Lp ℝ 2 μ) : Ω → ℝ) =ᵐ[μ] fun x => ∑ k ∈ Finset.range n, f (φ^[k] x) := by
    intro n
    induction n with
    | zero => simpa using Lp.coeFn_zero ℝ 2 μ
    | succ n ihn =>
      rw [Finset.sum_range_succ]
      filter_upwards [Lp.coeFn_add (∑ k ∈ Finset.range n, _root_.id (K.toContinuousLinearMap^[k]
        (hF.toLp f))) (_root_.id (K.toContinuousLinearMap^[n] (hF.toLp f))), ihn, hit n]
        with x h1 h2 h3
      rw [h1, Pi.add_apply, h2, Finset.sum_range_succ]
      exact congrArg _ h3
  have hav : ∀ n : ℕ, (birkhoffAverage ℝ K.toContinuousLinearMap _root_.id n
      (hF.toLp f) : Lp ℝ 2 μ) =ᵐ[μ] fun x => bav φ n f x := by
    intro n
    unfold birkhoffAverage birkhoffSum
    refine (Lp.coeFn_smul _ _).trans ?_
    filter_upwards [hs n] with x hx
    rw [Pi.smul_apply, hx]
    rfl
  refine ⟨P, (Lp.memLp P).integrable one_le_two, ?_⟩
  rw [Lp.tendsto_Lp_iff_tendsto_eLpNorm'] at hlim
  have hbd : ∀ n : ℕ, n1 μ (fun x => bav φ n f x - P x) ≤
      eLpNorm (⇑(birkhoffAverage ℝ K.toContinuousLinearMap _root_.id n (hF.toLp f)) - ⇑P) 2 μ *
        μ univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / (2 : ℝ≥0∞).toReal) := by
    intro n
    refine le_trans (le_of_eq ?_) (eLpNorm_le_eLpNorm_mul_rpow_measure_univ one_le_two
      ((Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _)))
    rw [eLpNorm_one_eq_lintegral_enorm]
    refine lintegral_congr_ae ?_
    filter_upwards [hav n] with x hx
    rw [Pi.sub_apply, hx]
  have hc := ENNReal.Tendsto.mul_const (b := μ univ ^ (1 / (1 : ℝ≥0∞).toReal -
    1 / (2 : ℝ≥0∞).toReal)) hlim (Or.inr (ENNReal.rpow_ne_top_of_nonneg (by norm_num)
      (measure_ne_top _ _)))
  rw [zero_mul] at hc
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hc (fun _ => zero_le _) hbd

/-- **Mean ergodic theorem in `L¹` for a map.** -/
theorem exists_tendsto_bav (hφ : MeasurePreserving φ μ μ) (hf : Integrable f μ) :
    ∃ P : Ω → ℝ, Integrable P μ ∧
      Tendsto (fun n : ℕ => n1 μ fun x => bav φ n f x - P x) atTop (𝓝 0) := by
  have hmem : ∀ n : ℕ, MemLp (bav φ n f) 1 μ := fun n =>
    memLp_one_iff_integrable.2 (integrable_bav hφ hf n)
  let u : ℕ → Lp ℝ 1 μ := fun n => (hmem n).toLp _
  have hcau : CauchySeq u := by
    rw [EMetric.cauchySeq_iff]
    intro ε hε
    have hε4 : ε / 4 ≠ 0 := (ENNReal.div_pos hε.ne' (by norm_num)).ne'
    obtain ⟨h, hh, hhm⟩ := (memLp_one_iff_integrable.2 hf).exists_simpleFunc_eLpNorm_sub_lt
      ENNReal.one_ne_top hε4
    have hhi : Integrable h μ := memLp_one_iff_integrable.1 hhm
    have hfh : n1 μ (fun x => f x - h x) < ε / 4 := by
      rw [eLpNorm_one_eq_lintegral_enorm] at hh; exact hh
    obtain ⟨C, hC⟩ := h.exists_forall_norm_le
    obtain ⟨P, hP, hlim⟩ := tendsto_bav_of_memLp hφ
      (MemLp.of_bound h.aestronglyMeasurable C (Eventually.of_forall hC))
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim.eventually (gt_mem_nhds (pos_iff_ne_zero.2 hε4)))
    have key : ∀ n ≥ N, n1 μ (fun x => bav φ n f x - P x) < ε / 4 + ε / 4 := fun n hn =>
      (n1_triangle (h := bav φ n h) (integrable_bav hφ hf n).1
        (integrable_bav hφ hhi n).1).trans_lt (ENNReal.add_lt_add
          ((n1_bav_sub_le hφ hf.1 hhi.1 n).trans_lt hfh) (hN n hn))
    refine ⟨N, fun m hm n hn => ?_⟩
    rw [Lp.edist_toLp_toLp, eLpNorm_one_eq_lintegral_enorm]
    change n1 μ (fun x => bav φ m f x - bav φ n f x) < ε
    refine (n1_triangle (h := P) (hmem m).1 hP.1).trans_lt ?_
    have h2 := key n hn
    rw [n1_sub_comm] at h2
    refine (ENNReal.add_lt_add (key m hm) h2).trans_le (le_of_eq ?_)
    calc ε / 4 + ε / 4 + (ε / 4 + ε / 4) = 4 * (ε / 4) := by ring
      _ = ε := ENNReal.mul_div_cancel (by norm_num) (by norm_num)
  obtain ⟨P, hP⟩ := cauchySeq_tendsto_of_complete hcau
  refine ⟨P, memLp_one_iff_integrable.1 (Lp.memLp P), ?_⟩
  rw [Lp.tendsto_Lp_iff_tendsto_eLpNorm'] at hP
  refine hP.congr fun n => ?_
  rw [eLpNorm_one_eq_lintegral_enorm]
  refine lintegral_congr_ae ?_
  filter_upwards [(hmem n).coeFn_toLp] with x hx
  rw [Pi.sub_apply, hx]

omit [IsFiniteMeasure μ] in
/-- Averaging keeps the integral. -/
lemma integral_bav (hφ : MeasurePreserving φ μ μ) (hf : Integrable f μ) {n : ℕ} (hn : 0 < n) :
    ∫ x, bav φ n f x ∂μ = ∫ x, f x ∂μ := by
  have h1 : ∀ k, ∫ x, f (φ^[k] x) ∂μ = ∫ x, f x ∂μ := fun k => by
    have hk := hφ.iterate k
    conv_rhs => rw [← hk.map_eq]
    rw [integral_map hk.measurable.aemeasurable (by rw [hk.map_eq]; exact hf.1)]
  have h2 : ∀ k ∈ Finset.range n, Integrable (fun x => f (φ^[k] x)) μ := fun k _ =>
    (hφ.iterate k).integrable_comp_of_integrable hf
  unfold bav
  rw [integral_const_mul, integral_finset_sum _ h2]
  simp only [h1]
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← mul_assoc,
    inv_mul_cancel₀ (Nat.cast_ne_zero.2 hn.ne'), one_mul]

/-- **Two maps.** The double averages converge in `L¹` as both numbers tend to infinity
independently, and the limit has the integral of `f`. -/
theorem exists_tendsto_bav₂ {ψ : Ω → Ω} (hφ : MeasurePreserving φ μ μ)
    (hψ : MeasurePreserving ψ μ μ) (hf : Integrable f μ) :
    ∃ Q : Ω → ℝ, Integrable Q μ ∧ ∫ x, Q x ∂μ = ∫ x, f x ∂μ ∧
      Tendsto (fun p : ℕ × ℕ => n1 μ fun x => bav φ p.1 (bav ψ p.2 f) x - Q x)
        (atTop ×ˢ atTop) (𝓝 0) := by
  obtain ⟨P, hP, hPl⟩ := exists_tendsto_bav hψ hf
  obtain ⟨Q, hQ, hQl⟩ := exists_tendsto_bav hφ hP
  have hlim : Tendsto (fun p : ℕ × ℕ => n1 μ fun x => bav φ p.1 (bav ψ p.2 f) x - Q x)
      (atTop ×ˢ atTop) (𝓝 0) := by
    have hs := (hPl.comp tendsto_snd).add (hQl.comp (tendsto_fst (f := atTop) (g := atTop)))
    rw [add_zero] at hs
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hs (fun _ => zero_le _)
      fun p => ?_
    refine (n1_triangle (h := bav φ p.1 P)
      (integrable_bav hφ (integrable_bav hψ hf _) _).1 (integrable_bav hφ hP _).1).trans ?_
    exact add_le_add (n1_bav_sub_le hφ (integrable_bav hψ hf _).1 hP.1 _) le_rfl
  refine ⟨Q, hQ, ?_, hlim⟩
  have h1 := tendsto_integral_of_n1 hQ (Eventually.of_forall fun p : ℕ × ℕ =>
    integrable_bav hφ (integrable_bav hψ hf p.2) p.1) hlim
  refine tendsto_nhds_unique h1 (tendsto_const_nhds.congr' ?_)
  filter_upwards [(eventually_gt_atTop (0 : ℕ)).prod_mk (eventually_gt_atTop (0 : ℕ))] with p hp
  rw [integral_bav hφ (integrable_bav hψ hf _) hp.1, integral_bav hψ hf hp.2]

end MathlibExt.KhesinClosed
