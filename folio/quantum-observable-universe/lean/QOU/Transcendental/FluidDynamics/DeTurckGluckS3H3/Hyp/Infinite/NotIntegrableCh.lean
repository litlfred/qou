import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `not_integrable_ch`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `not_integrable_ch`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- **`1/cosh² d` is not integrable at infinity.** -/
lemma not_integrable_ch {f : H3 → ℝ} (hf : Integrable f vol) (hf0 : ∀ y, 0 ≤ f y) {κ : ℝ} (hκ : 0 < κ)
    (h : ∀ y, 8 ≤ ch y → κ / ch y ^ 2 ≤ f y) : False := by
  set G : ℝ → ENNReal := (Ici 8).indicator fun r => ENNReal.ofReal (κ / cosh r ^ 2) with hG
  have hm : Measurable G := Measurable.indicator (by fun_prop) measurableSet_Ici
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have h8 : ∀ {r : ℝ}, 8 ≤ r → 8 ≤ cosh r := fun hr => (hr.trans (self_le_sinh_iff.2 (by linarith))).trans (sinh_lt_cosh _).le
  set I := ∫⁻ x, ENNReal.ofReal (f x) ∂vol with hI
  have hIf : I < ⊤ := by
    have := hf.2
    rwa [HasFiniteIntegral, lintegral_congr fun r => (ofReal_norm (f r)).symm, lintegral_congr fun r => by rw [Real.norm_of_nonneg (hf0 r)]] at this
  have hb : ∀ n : ℕ, ENNReal.ofReal (2 * π * κ) * n ≤ I := fun n => by
    have hR : (0 : ℝ) < 8 + n := by positivity
    calc ENNReal.ofReal (2 * π * κ) * n = ∫⁻ _ in Ioo (8 : ℝ) (8 + n), ENNReal.ofReal (2 * π * κ) := by
          rw [setLIntegral_const, Real.volume_Ioo, add_sub_cancel_left, ENNReal.ofReal_natCast]
      _ ≤ ∫⁻ r in Ioo (8 : ℝ) (8 + n), ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * G r := by
          refine setLIntegral_mono' measurableSet_Ioo fun r hr => ?_
          rw [hG, indicator_of_mem (show r ∈ Ici (8 : ℝ) from hr.1.le), ← ENNReal.ofReal_mul (by unfold DeTurckGluck.sphereArea; positivity)]
          refine ENNReal.ofReal_le_ofReal ?_
          have h1 := h8 hr.1.le
          have h2 := cosh_sq r
          rw [DeTurckGluck.sphereArea, mul_div_assoc', le_div_iff₀ (by positivity)]
          have h3 : cosh r ^ 2 ≤ 2 * sinh r ^ 2 := by nlinarith
          calc _ ≤ 2 * π * κ * (2 * sinh r ^ 2) := by gcongr
            _ = _ := by ring
      _ ≤ ∫⁻ r in Ioo (0 : ℝ) (8 + n), ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * G r :=
          lintegral_mono_set (Ioo_subset_Ioo_left (by norm_num))
      _ = ∫⁻ x in Metric.ball (1 : H3) (8 + n), G (dist x 1) ∂vol := by
          have e := lintegral_withDensity_eq_lintegral_mul (volume.restrict (Ioo 0 ((8 : ℝ) + n)))
            (f := fun r => ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r)) (by unfold DeTurckGluck.sphereArea; fun_prop) hm
          rw [← DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) hR
              (fun r h0 _ => vol_ball 1 h0), lintegral_map hm hd] at e
          exact e.symm
      _ ≤ ∫⁻ x in Metric.ball (1 : H3) (8 + n), ENNReal.ofReal (f x) ∂vol := by
          refine lintegral_mono fun x => ?_
          by_cases hx : dist x 1 ∈ Ici (8 : ℝ)
          · rw [hG, indicator_of_mem hx, ← ch]
            exact ENNReal.ofReal_le_ofReal (h x (by rw [ch]; exact h8 hx))
          · rw [hG, indicator_of_notMem hx]; exact zero_le
      _ ≤ I := setLIntegral_le_lintegral _ _
  have hp : ENNReal.ofReal (2 * π * κ) ≠ 0 := (ENNReal.ofReal_pos.2 (by positivity)).ne'
  obtain ⟨n, hn⟩ := ENNReal.exists_nat_mul_gt hp hIf.ne
  exact absurd (hb n) (not_le.2 (by rwa [mul_comm]))

end QOU.FluidDynamics.H3
