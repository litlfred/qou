import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.AvoidsPath

/-!
# The sum of the square, for a general kernel: `Avoids.laplace_phi`

A step of `Transform`.

Archimedean step: T2 Avoids.laplace_phi
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- **The first transform** of the `q`-Borel transform `φ`. -/
theorem Avoids.laplace_phi (H : L.Avoids) (hp : 0 < L.ℓ.re) {w : ℂ} (hw : w ∈ L.D)
    (hx : ‖Complex.exp w‖ ^ 2 < ‖Complex.exp L.ℓ‖) :
    Integrable (fun s => L.K (L.ω s - w) * phi (Complex.exp L.ℓ ^ 2) (Complex.exp (L.ω s))) μ ∧
      ∫ s, L.K (L.ω s - w) * phi (Complex.exp L.ℓ ^ 2) (Complex.exp (L.ω s)) ∂μ = L.mid w := by
  obtain ⟨-, h2, h3⟩ := H.laplace_borel hw hx
  obtain ⟨ρ, hρ, h⟩ := H.path
  have hq : 1 < ‖Complex.exp L.ℓ ^ 2‖ := by
    rw [norm_pow]; exact one_lt_pow₀ (by rw [Complex.norm_exp]; exact Real.one_lt_exp_iff.2 hp)
        two_ne_zero
  have hs : ∀ s, Summable fun n => borelTerm L.ℓ (L.ω s) n := fun s => by
    simp only [borelTerm_eq]
    exact Summable.of_norm_bounded ((summable_gauss hq (norm_nonneg _)).mul_left _)
      fun n => norm_phiTerm_le hq hρ n (h s n).1 (h s n).2
  have hm : ∀ n, Measurable fun s => L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n := fun n => by
    refine (L.K_meas.comp (L.ω_meas.sub_const w)).mul ?_
    have : Measurable fun u => borelTerm L.ℓ u n := by unfold borelTerm cay; fun_prop
    exact this.comp L.ω_meas
  have hint : ∀ n, Integrable (fun s => L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n) μ := fun n => by
    simp only [K_mul_borelTerm]
    exact ((integral_shift (fun u => L.K (u - w) * cay u) (2 * n)).2
        (integrable_K_mul hw H.bdd_cay)).const_mul _
  have e : ∀ s, L.K (L.ω s - w) * phi (Complex.exp L.ℓ ^ 2) (Complex.exp (L.ω s)) =
      ∑' n, L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n := fun s => by
    rw [tsum_mul_left, phi]; simp only [borelTerm_eq]
  constructor
  · simp only [e]
    refine ⟨aestronglyMeasurable_of_tendsto_ae atTop (f := fun N s => ∑ n ∈ range N,
      L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n)
      (fun N => (Finset.measurable_sum _ fun n _ => hm n).aestronglyMeasurable)
      (.of_forall fun s => ((hs s).mul_left _).hasSum.tendsto_sum_nat), ?_⟩
    refine (lintegral_mono fun s => enorm_tsum_le_tsum_enorm).trans_lt ?_
    rw [lintegral_tsum fun n => (hm n).enorm.aemeasurable]
    simp only [← ofReal_norm_eq_enorm]
    rw [tsum_congr fun n => (ofReal_integral_eq_lintegral_ofReal (hint n).norm
      (.of_forall fun s => norm_nonneg _)).symm]
    exact h2.tsum_ofReal_lt_top
  · rw [← h3, laplace]
    refine integral_congr_ae (.of_forall fun s => ?_)
    simp only [phi, borelTerm_eq]

end LaplaceKernel

end MathlibExt.TwoLevel
