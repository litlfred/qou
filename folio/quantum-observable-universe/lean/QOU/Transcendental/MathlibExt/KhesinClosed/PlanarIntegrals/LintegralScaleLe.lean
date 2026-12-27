import QOU.Transcendental.MathlibExt.KhesinClosed.MeanOfSums
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Three planar integrals: `lintegral_scale_le`

One step towards `lintegral_major_le`; see `PlanarIntegrals.lean`.

Archimedean step: T3 lintegral_scale_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology ENNReal

/-- `∫ m κ / (m + κ |x|)² dx ≤ 2`. -/
theorem lintegral_scale_le {m κ : ℝ} (hm : 0 < m) (hκ : 0 ≤ κ) :
    ∫⁻ x : ℝ, ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2) ≤ 2 := by
  have hd : ∀ x ∈ Ici (0 : ℝ), HasDerivAt (fun x => -(m / (m + κ * x))) (m * κ / (m + κ * x) ^ 2)
      x :=
    fun x hx => by
      have h0 : m + κ * x ≠ 0 := by
        have : 0 ≤ κ * x := mul_nonneg hκ hx
        positivity
      have h1 : HasDerivAt (fun x => m + κ * x) κ x := by
        simpa using ((hasDerivAt_id x).const_mul κ).const_add m
      refine ((hasDerivAt_const x m).div h1 h0).neg.congr_deriv ?_
      field_simp; ring
  have hhalf : ∫⁻ x in Ioi (0 : ℝ), ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2) ≤ 1 := by
    rw [setLIntegral_congr_fun (g := fun x => ENNReal.ofReal (m * κ / (m + κ * x) ^ 2))
      measurableSet_Ioi fun x hx => by beta_reduce; rw [abs_of_pos hx]]
    have hb : ∀ b : ℝ, 0 ≤ b → ∫⁻ x in Ioc 0 b, ENNReal.ofReal (m * κ / (m + κ * x) ^ 2) ≤ 1 := by
      intro b hb
      have hc : ContinuousOn (fun x => m * κ / (m + κ * x) ^ 2) (uIcc 0 b) := by
        refine continuousOn_const.div (by fun_prop) fun x hx => ?_
        rw [uIcc_of_le hb] at hx
        have : 0 ≤ κ * x := mul_nonneg hκ hx.1
        positivity
      rw [← ofReal_integral_eq_lintegral_ofReal
        ((intervalIntegrable_iff_integrableOn_Ioc_of_le hb).1 hc.intervalIntegrable)
        (Eventually.of_forall fun x => by positivity), ← intervalIntegral.integral_of_le hb,
        intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => hd x (by
          rw [uIcc_of_le hb] at hx; exact hx.1)) hc.intervalIntegrable]
      refine ENNReal.ofReal_le_one.2 ?_
      have : 0 ≤ κ * b := mul_nonneg hκ hb
      have : 0 ≤ m / (m + κ * b) := by positivity
      simp only [mul_zero, add_zero, div_self hm.ne']
      linarith
    have hU : Ioi (0 : ℝ) = ⋃ n : ℕ, Ioc (0 : ℝ) n := by
      ext x; simp only [mem_Ioi, mem_iUnion, mem_Ioc]
      exact ⟨fun h => (exists_nat_ge x).imp fun n hn => ⟨h, hn⟩, fun ⟨_, h⟩ => h.1⟩
    rw [hU, setLIntegral_iUnion_of_directed _ (Monotone.directed_le fun i j h =>
      Ioc_subset_Ioc_right (by exact_mod_cast h))]
    exact iSup_le fun n => hb n n.cast_nonneg
  have hneg : ∫⁻ x in Iic (0 : ℝ), ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2) ≤ 1 := by
    rw [setLIntegral_congr Iio_ae_eq_Iic.symm]
    refine le_trans (le_of_eq ?_) hhalf
    have h1 := (Measure.measurePreserving_neg (volume : Measure ℝ)).setLIntegral_comp_preimage_emb
      (MeasurableEquiv.neg ℝ).measurableEmbedding
      (fun x => ENNReal.ofReal (m * κ / (m + κ * |x|) ^ 2)) (Ioi (0 : ℝ))
    simpa using h1
  rw [← lintegral_add_compl _ measurableSet_Ioi, compl_Ioi]
  exact (add_le_add hhalf hneg).trans (le_of_eq one_add_one_eq_two)

end MathlibExt.KhesinClosed
