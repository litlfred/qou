import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.N1BavSubLe

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `tendsto_bav_of_memLp`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 tendsto_bav_of_memLp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}
variable [IsFiniteMeasure μ]

/-- For `f` in `L²` the averages converge in `L¹`. -/
theorem tendsto_bav_of_memLp (hφ : MeasurePreserving φ μ μ) (hF : MemLp f 2 μ) :
    ∃ P : Ω → ℝ, Integrable P μ ∧
      Tendsto (fun n : ℕ => n1 μ fun x => bav φ n f x - P x) atTop (𝓝 0) := by
  let K := Lp.compMeasurePreservingₗᵢ ℝ (E := ℝ) (p := 2) φ hφ
  have hK : ‖K.toContinuousLinearMap‖ ≤ 1 := K.norm_toContinuousLinearMap_le
  have hlim := K.toContinuousLinearMap.tendsto_birkhoffAverage_orthogonalProjection hK (hF.toLp f)
  set P : Lp ℝ 2 μ := ((K.toContinuousLinearMap.eqLocus (1 : Lp ℝ 2 μ →L[ℝ] Lp ℝ 2 μ)).orthogonalProjectionOnto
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
    | zero => simpa [Pi.zero_def] using Lp.coeFn_zero ℝ 2 μ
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
    rw [eLpNorm_one_eq_lintegral_enorm
      ((Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _))]
    refine lintegral_congr_ae ?_
    filter_upwards [hav n] with x hx
    rw [Pi.sub_apply, hx]
  have hc := ENNReal.Tendsto.mul_const (b := μ univ ^ (1 / (1 : ℝ≥0∞).toReal -
    1 / (2 : ℝ≥0∞).toReal)) hlim (Or.inr (ENNReal.rpow_ne_top_of_nonneg (by norm_num)
      (measure_ne_top _ _)))
  rw [zero_mul] at hc
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hc (fun _ => zero_le) hbd

end MathlibExt.KhesinClosed
