import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral
import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitSplit

/-!
# The mean linking number with a small loop: `coboundary_mean`

One step towards `cell_mean`; see `CellMean.lean`.

Archimedean step: T2 coboundary_mean
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- **The mean of `ℓ ∘ φ - ℓ` vanishes** if `φ` preserves the measure and `|ℓ|` has an integrable
bound. The function `ℓ` need not be measurable. -/
theorem coboundary_mean {Ω : Type*} [MeasurableSpace Ω] {ν : Measure Ω} {φ : Ω → Ω}
    (hφ : MeasurePreserving φ ν ν) {D ℓ : Ω → ℝ} (hD : AEStronglyMeasurable D ν) {F : Ω → ℝ≥0∞}
    (hF : Measurable F) (hFi : ∫⁻ x, F x ∂ν ≠ ⊤) (hℓ : ∀ᵐ x ∂ν, ENNReal.ofReal |ℓ x| ≤ F x)
    (h : ∀ᵐ x ∂ν, D x = ℓ (φ x) - ℓ x) : Integrable D ν ∧ ∫ x, D x ∂ν = 0 := by
  have hi := fun n : ℕ => hφ.iterate n
  have bd : ∀ x y : ℝ, ENNReal.ofReal |x - y| ≤ ENNReal.ofReal |x| + ENNReal.ofReal |y| :=
    fun x y => (ENNReal.ofReal_le_ofReal (abs_sub x y)).trans ENNReal.ofReal_add_le
  have hF' : ∀ n, ∫⁻ x, (F (φ^[n] x) + F x) ∂ν = 2 * ∫⁻ x, F x ∂ν := fun n => by
    rw [lintegral_add_right _ hF, (hi n).lintegral_comp hF, two_mul]
  have hK : 2 * ∫⁻ x, F x ∂ν ≠ ⊤ := ENNReal.mul_ne_top (by simp) hFi
  have hDi : Integrable D ν := by
    refine ⟨hD, (lintegral_mono_ae ?_).trans_lt ((hF' 1).trans_lt hK.lt_top)⟩
    filter_upwards [h, hℓ, hφ.quasiMeasurePreserving.ae hℓ] with x h1 h2 h3
    rw [Real.enorm_eq_ofReal_abs, h1]
    exact (bd _ _).trans (add_le_add h3 h2)
  refine ⟨hDi, ?_⟩
  have hDn : ∀ n, Integrable (fun x => D (φ^[n] x)) ν := fun n =>
    (hi n).integrable_comp_of_integrable hDi
  have key : ∀ n : ℕ, (n : ℝ) * |∫ x, D x ∂ν| ≤ (2 * ∫⁻ x, F x ∂ν).toReal := fun n => by
    have h1 : ∀ᵐ x ∂ν, ∑ i ∈ Finset.range n, D (φ^[i] x) = ℓ (φ^[n] x) - ℓ x := by
      have h2 : ∀ᵐ x ∂ν, ∀ i : ℕ, D (φ^[i] x) = ℓ (φ (φ^[i] x)) - ℓ (φ^[i] x) :=
        ae_all_iff.2 fun i => (hi i).quasiMeasurePreserving.ae h
      filter_upwards [h2] with x hx
      have h3 := Finset.sum_range_sub (fun i => ℓ (φ^[i] x)) n
      rw [Function.iterate_zero, id] at h3
      rw [← h3]
      exact Finset.sum_congr rfl fun i _ => by rw [hx i, Function.iterate_succ_apply']
    have h4 : ∫ x, ∑ i ∈ Finset.range n, D (φ^[i] x) ∂ν = n * ∫ x, D x ∂ν := by
      rw [integral_finset_sum _ fun i _ => hDn i, Finset.sum_congr rfl fun i _ =>
        (integral_map (hi i).measurable.aemeasurable (by rw [(hi i).map_eq]; exact hD)).symm]
      simp only [(hi _).map_eq, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    have h5 : ‖∫ x, ∑ i ∈ Finset.range n, D (φ^[i] x) ∂ν‖ₑ ≤ 2 * ∫⁻ x, F x ∂ν := by
      refine (enorm_integral_le_lintegral_enorm _).trans ((lintegral_mono_ae ?_).trans (hF' n).le)
      filter_upwards [h1, hℓ, (hi n).quasiMeasurePreserving.ae hℓ] with x c1 c2 c3
      rw [Real.enorm_eq_ofReal_abs, c1]
      exact (bd _ _).trans (add_le_add c3 c2)
    rw [h4, Real.enorm_eq_ofReal_abs, abs_mul, Nat.abs_cast] at h5
    exact (ENNReal.ofReal_le_iff_le_toReal hK).1 h5
  by_contra h0
  have h1 : 0 < |∫ x, D x ∂ν| := abs_pos.2 h0
  obtain ⟨n, hn⟩ := exists_nat_gt ((2 * ∫⁻ x, F x ∂ν).toReal / |∫ x, D x ∂ν|)
  rw [div_lt_iff₀ h1] at hn
  exact absurd (key n) (not_le.2 hn)

end

end MathlibExt.KhesinClosed
