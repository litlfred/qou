import QOU.Transcendental.MathlibExt.Tauberian.Wave
import QOU.Transcendental.MathlibExt.Tauberian.LineContinuity
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The regular part on the line Re s = 1

The integral of a function that is continuous on `Re s ≥ 1`, over the line `Re s = 1 + σ` and with a compactly supported weight,
is continuous at `σ = 0`.

Archimedean step: T3 `tendsto_regular`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {h : ℝ → ℂ}

/-- The regular part in the limit `σ → 0`. -/
theorem tendsto_regular {G : ℂ → ℂ} (hG : ContinuousOn G {s | 1 ≤ s.re}) (c : ℝ) (hc : Continuous h) (hsupp : HasCompactSupport h) (x : ℝ) :
    Tendsto (fun σ : ℝ => ∫ t, h t * wave t x * G (vline c σ t)) (𝓝[>] 0)
      (𝓝 (∫ t, h t * wave t x * G (vline c 0 t))) := by
  have norm_wave : ∀ t x, ‖wave t x‖ = 1 := fun _ _ => norm_exp_ofReal_mul_I _
  have continuous_wave_left : Continuous fun t => wave t x := by unfold wave; fun_prop
  have continuous_vline : Continuous fun p : ℝ × ℝ => vline c p.1 p.2 := by simp only [vline_eq]; fun_prop
  have hi : Integrable h := hc.integrable_of_hasCompactSupport hsupp
  obtain ⟨M, hM⟩ : ∃ M, ∀ σ ∈ Icc (0 : ℝ) 1, ∀ t ∈ tsupport h, ‖G (vline c σ t)‖ ≤ M := by
    have hcomp : IsCompact (Icc (0 : ℝ) 1 ×ˢ tsupport h) := isCompact_Icc.prod hsupp
    obtain ⟨M, hM⟩ := hcomp.exists_bound_of_continuousOn (f := fun p : ℝ × ℝ => G (vline c p.1 p.2))
      (hG.comp continuous_vline.continuousOn fun p hp => by
        show 1 ≤ (vline c p.1 p.2).re
        show 1 ≤ 1 + p.1
        linarith [hp.1.1])
    exact ⟨M, fun σ hσ t ht => hM (σ, t) ⟨hσ, ht⟩⟩
  refine tendsto_integral_filter_of_dominated_convergence (fun t => ‖h t‖ * M) ?_ ?_ (hi.norm.mul_const M) ?_
  · filter_upwards [self_mem_nhdsWithin] with σ hσ
    exact ((hc.mul (continuous_wave_left)).mul (continuous_on_vline hG (le_of_lt hσ))).aestronglyMeasurable
  · filter_upwards [Ioo_mem_nhdsGT (zero_lt_one (α := ℝ))] with σ hσ
    refine Eventually.of_forall fun t => ?_
    rw [norm_mul, norm_mul, norm_wave, mul_one]
    by_cases ht : t ∈ tsupport h
    · exact mul_le_mul_of_nonneg_left (hM σ ⟨hσ.1.le, hσ.2.le⟩ t ht) (norm_nonneg _)
    · rw [image_eq_zero_of_notMem_tsupport ht, norm_zero, zero_mul, zero_mul]
  · refine Eventually.of_forall fun t => Tendsto.const_mul _ ?_
    have h1 : ContinuousWithinAt (fun σ => G (vline c σ t)) (Ici 0) 0 :=
      (hG.comp (continuous_vline.comp (f := fun σ => (σ, t)) (by fun_prop)).continuousOn fun σ hσ => by
        show 1 ≤ (vline c σ t).re
        show 1 ≤ 1 + σ
        linarith [mem_Ici.1 hσ]) 0 (mem_Ici.2 le_rfl)
    exact h1.mono_left (nhdsWithin_mono _ Ioi_subset_Ici_self)

end Tauberian
