import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves.LintegralAddThree

/-!
# The absolute Gauss integral of two short, almost straight curves: `NearPair.exists_lintegral_le`

One step towards `lintegral_two_curves`; see `TwoCurves.lean`.

Archimedean step: T3 NearPair.exists_lintegral_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

/-- The absolute Gauss integral of two curves near a closest pair of points. -/
theorem NearPair.exists_lintegral_le {c K : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (S T : Set ℝ) (u u' u'' v v' v'' : ℝ → E3),
      NearPair c K (shortTime c K) S T u u' u'' v v' v'' →
        ∫⁻ σ in S, ∫⁻ τ in T, ‖gauss (u σ) (v τ) (u' σ) (v' τ)‖ₑ ≤ C := by
  obtain ⟨C, hC, h⟩ := lintegral_major_le (2 * K) 1
  set A : ℝ := 3 * (384 * K ^ 5) * (10 * slope c K) ^ 3 with hA
  have m1 := slope_spec hc hc1 hK
  have hA0 : 0 ≤ A := by have := m1.1; positivity
  refine ⟨ENNReal.ofReal A * (C + C + C), by finiteness, fun S T u u' u'' v v' v'' hn => ?_⟩
  have hδ : shortTime c K ≤ 1 / 2 := m1.2.2.2.2.1.trans (by norm_num)
  have hS : S ⊆ Icc (-(1 / 2)) (1 / 2) := fun s hs => abs_le.1 ((hn.smallS s hs).trans hδ)
  have hT : T ⊆ Icc (-(1 / 2)) (1 / 2) := fun s hs => abs_le.1 ((hn.smallT s hs).trans hδ)
  have hSm : MeasurableSet S := hn.convS.ordConnected.measurableSet
  have hTm : MeasurableSet T := hn.convT.ordConnected.measurableSet
  set d := ‖u 0 - v 0‖
  set κ := ‖u' 0 - v' 0‖ with hκ
  have hκ0 : 0 ≤ κ := norm_nonneg _
  have hκK : κ ≤ 2 * K := by
    refine (norm_sub_le _ _).trans ?_
    linarith [hn.bu 0 hn.zeroS, hn.bv 0 hn.zeroT]
  let F : ℝ → ℝ × ℝ → ℝ≥0∞ := fun κ p => ENNReal.ofReal (major d κ p.1 p.2)
  have hF : ∀ κ, Measurable (F κ) := fun κ => (measurable_major d κ).ennreal_ofReal
  have pt : ∀ σ ∈ S, ∀ τ ∈ T, ‖gauss (u σ) (v τ) (u' σ) (v' τ)‖ₑ ≤
      ENNReal.ofReal A * (F κ (τ, σ - τ) + F κ (σ, τ - σ) + F 1 (σ, τ)) := fun σ hσ τ hτ => by
    rw [← ofReal_norm_eq_enorm, Real.norm_eq_abs]
    rcases le_total (σ * τ) 0 with h0 | h0
    · refine (ENNReal.ofReal_le_ofReal (hn.gauss_other hc hc1 hK hσ hτ h0)).trans ?_
      rw [ENNReal.ofReal_mul hA0]; gcongr; exact le_add_self
    by_cases h1 : τ ^ 2 ≤ σ * τ
    · refine (ENNReal.ofReal_le_ofReal (hn.gauss_same hc hc1 hK hσ hτ h1)).trans ?_
      rw [ENNReal.ofReal_mul hA0]; gcongr; rw [add_assoc]; exact le_self_add
    · have h2 : σ ^ 2 ≤ τ * σ := by
        by_contra h3
        rw [not_le] at h1 h3
        nlinarith [mul_pos (sub_pos.2 h1) (sub_pos.2 h3), mul_nonneg h0 (sq_nonneg (σ - τ))]
      have h3 := hn.swap.gauss_same hc hc1 hK hτ hσ h2
      rw [gauss_symm, norm_sub_rev (v 0), norm_sub_rev (v' 0)] at h3
      refine (ENNReal.ofReal_le_ofReal h3).trans ?_
      rw [ENNReal.ofReal_mul hA0]; gcongr
      exact le_add_self.trans le_self_add
  have hd : 0 < d := hn.pos
  have n1 : Measurable fun p : ℝ × ℝ => F κ (p.2, p.1 - p.2) := (hF κ).comp (by fun_prop)
  have n2 : Measurable fun p : ℝ × ℝ => F κ (p.1, p.2 - p.1) := (hF κ).comp (by fun_prop)
  have i1 : ∫⁻ σ in S, ∫⁻ τ in T, F κ (τ, σ - τ) ≤ C := by
    rw [lintegral_lintegral_swap (f := fun σ τ => F κ (τ, σ - τ)) n1.aemeasurable]
    exact (lintegral_shift_le (hF κ) hS hT).trans (h d κ hd hκ0 hκK)
  have i2 : ∫⁻ σ in S, ∫⁻ τ in T, F κ (σ, τ - σ) ≤ C :=
    (lintegral_shift_le (hF κ) hT hS).trans (h d κ hd hκ0 hκK)
  have i3 : ∫⁻ σ in S, ∫⁻ τ in T, F 1 (σ, τ) ≤ C := by
    refine le_trans ?_ (h d 1 hd zero_le_one (by linarith))
    have hI : Icc (-(1 / 2) : ℝ) (1 / 2) ⊆ Icc (-1) 1 :=
      Icc_subset_Icc (by norm_num) (by norm_num)
    exact lintegral_mono' (Measure.restrict_mono (hS.trans hI) le_rfl) fun σ =>
      lintegral_mono' (Measure.restrict_mono (hT.trans hI) le_rfl) le_rfl
  calc _ ≤ ∫⁻ σ in S, ∫⁻ τ in T, ENNReal.ofReal A *
        (F κ (τ, σ - τ) + F κ (σ, τ - σ) + F 1 (σ, τ)) :=
        setLIntegral_mono' hSm fun σ hσ => setLIntegral_mono' hTm fun τ hτ => pt σ hσ τ hτ
    _ = _ := lintegral_add_three (ENNReal.ofReal A) S T n1 n2 (hF 1)
    _ ≤ _ := by gcongr

end MathlibExt.KhesinClosed
