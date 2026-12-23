import QOU.Transcendental.HyperbolicVolume.Smearing.CompactAction
import QOU.Transcendental.HyperbolicVolume.Smearing.ContinuousAction
import QOU.Transcendental.HyperbolicVolume.Smearing.SL2Unimodular
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.HyperbolicVolume.Generators
import QOU.Transcendental.MathlibExt.CuspSmearing.Covolume

/-!
# Sets of finite volume in `H³` seen from `SL₂(ℂ)`

The elements of `SL₂(ℂ)` that move the point `(0, 1)` into a set of finite volume have finite Haar measure.

Archimedean step: T3 measure_smulH_mem_ne_top
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex Set MeasureTheory Topology QOU.FluidDynamics

/-- The point `(0, 1)` of the upper half space. -/
def basePt : H3 := ⟨0, 1, one_pos⟩

/-- **The elements that move `(0, 1)` into a set of finite volume have finite measure.** -/
theorem measure_smulH_mem_ne_top (μ : MeasureTheory.Measure SL2) [μ.IsHaarMeasure] [μ.IsMulRightInvariant]
    {F : Set H3} (hF : MeasurableSet F) (hfF : H3.vol F ≠ ⊤) : μ {g : SL2 | g • basePt ∈ F} ≠ ⊤ := by
  haveI : IsLocallyFiniteMeasure H3.vol := ⟨fun y => ⟨Metric.ball y 1, Metric.ball_mem_nhds y one_pos, by
    rw [H3.vol_ball y one_pos]; exact ENNReal.ofReal_lt_top⟩⟩
  have hc : Continuous fun x : SL2 × H3 => x.1 • x.2 :=
    continuous_prod_of_continuous_lipschitzWith' (fun x : SL2 × H3 => x.1 • x.2) 1
      (fun g => (isometry_smul H3 g).lipschitz) fun y => continuous_smulH_left y
  refine MathlibExt.CuspChains.measure_smul_mem_ne_top μ H3.vol hc.measurable (fun g E _ => ?_)
    (fun y => ?_) (B := Metric.ball basePt 1) Metric.isOpen_ball.measurableSet ?_ ?_ hF hfF
  · have e : (g • · : H3 → H3) ⁻¹' E = smulH g⁻¹ '' E := by
      ext y
      constructor
      · intro hy
        exact ⟨_, hy, inv_smul_smul g y⟩
      · rintro ⟨x, hx, rfl⟩
        show g • g⁻¹ • x ∈ E
        rwa [smul_inv_smul]
    rw [e, vol_image_smulH]
  · have hs : 0 < Real.sqrt y.t := Real.sqrt_pos.2 y.pos
    have hs' : ((Real.sqrt y.t : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hs.ne'
    refine ⟨Tm y.z * Dm _ hs', ?_⟩
    rw [mul_smul]
    show smulH (Tm y.z) (smulH (Dm _ hs') basePt) = y
    rw [smulH_Dm, smulH_Tm]
    refine H3.ext ?_ ?_
    · simp [transH, linH, basePt]
    · simp [transH, linH, basePt, Real.sq_sqrt y.pos.le]
  · rw [H3.vol_ball _ one_pos, Ne, ENNReal.ofReal_eq_zero, not_le]
    have h1 := Real.self_lt_sinh_iff.2 (one_pos (α := ℝ))
    have h2 := Real.one_le_cosh 1
    have : 0 < Real.sinh 1 * Real.cosh 1 - 1 := by nlinarith
    have := Real.pi_pos
    positivity
  · obtain ⟨K, hK, hsub⟩ := exists_compact_smulH basePt basePt 1
    refine measure_ne_top_of_subset (fun g hg => hsub ?_) hK.measure_lt_top.ne
    have hg : dist (g⁻¹ • basePt) basePt < 1 := hg
    show dist (g • basePt) basePt ≤ 1
    rw [← dist_smul g, smul_inv_smul, dist_comm] at hg
    exact hg.le

end QOU.HyperbolicVolume
