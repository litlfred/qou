import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartChartPoint
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.IsLittleOOfDerivMul
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsLocalForm
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.LocalFormRep

/-!
# `LiWangRegulatorPeriods`, step 43 of 51: `section_along_path`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 section_along_path
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- The logarithmic derivative of a flat section along a path. -/
theorem section_along_path [T2Space M] [IsManifold 𝓘(ℂ) ∞ M] {S : Set M} (hS : S.Finite)
    {N : ℕ} {l m : M → ℂ} {Φ : M → ℂ → ℂ} (hl : ∀ y ∉ S, DifferentiableAt ℂ (inChart y l) (chartPoint y))
    (hm : ∀ y ∉ S, DifferentiableAt ℂ (inChart y m) (chartPoint y)) (l0 : ∀ y ∉ S, l y ≠ 0) (m0 : ∀ y ∉ S,
        m y ≠ 0)
    (h : FlatOff S N l m Φ) {γ : ℝ → M} (hγ : Continuous γ) (hγS : ∀ t, γ t ∉ S) {ψ A : ℝ → ℂ} {s : Set ℝ}
        (hψ : Continuous ψ)
    (eψ : ∀ t ∈ s, exp (ψ t) = m (γ t)) {t : ℝ} (ht : t ∈ s)
    (dL : HasDerivWithinAt (fun t => l (γ t)) (l (γ t) * A t) s t) :
    HasDerivWithinAt (fun t => Φ (γ t) (ψ t)) (Φ (γ t) (ψ t) * (N * (ψ t * A t) / (2 * Real.pi * I))) s t := by
  set p := γ t with hp
  have hpS : p ∉ S := hγS t
  obtain ⟨r, q, P, C, d⟩ := exists_localForm hS subset_rfl hl hm l0 m0 h hpS
  let w : ℝ → ℂ := fun x => chartAt ℂ p (γ x)
  have hw : ContinuousAt w t := ContinuousAt.comp (g := chartAt ℂ p)
    ((chartAt ℂ p).continuousAt (mem_chart_source ℂ p)) hγ.continuousAt
  have hwt : w t = chartPoint p := rfl
  have b0 := mem_ball_self (x := chartPoint p) d.pos
  have n1 : ∀ᶠ x in 𝓝 t, w x ∈ ball (chartPoint p) r := hw.eventually_mem (ball_mem_nhds _ d.pos)
  have n2 : ∀ᶠ x in 𝓝 t, (chartAt ℂ p).symm (w x) = γ x := by
    filter_upwards [hγ.continuousAt.eventually_mem ((chartAt ℂ p).open_source.mem_nhds
        (mem_chart_source ℂ p))] with x hx
    exact (chartAt ℂ p).left_inv hx
  -- the primitive along the path
  have hlp := (hl p hpS).hasDerivAt
  have l0p : inChart p l (chartPoint p) ≠ 0 := by rw [inChart_chartPoint]; exact l0 p hpS
  have an : AnalyticAt ℂ (inChart p l) (chartPoint p) := d.dl.analyticAt (ball_mem_nhds _ d.pos)
  set a := q (chartPoint p) / inChart p l (chartPoint p) with ha
  have o1 := isLittleO_of_deriv_mul (g := inChart p l) (H := fun x => P x - a * inChart p l x) (θ :=
      fun x => q x / inChart p l x - a) an
    (by
      filter_upwards [ball_mem_nhds _ d.pos] with x hx
      refine ((d.dP x hx).sub (((d.dl.differentiableAt
          (isOpen_ball.mem_nhds hx)).hasDerivAt).const_mul a)).congr_deriv ?_
      ring)
    (((d.dq _ b0).div an.continuousAt l0p).sub continuousAt_const) (sub_self _)
  have el : ∀ᶠ x in 𝓝 t, inChart p l (w x) = l (γ x) :=
      by filter_upwards [n2] with x hx; simp only [inChart]; rw [hx]
  have dl' : HasDerivWithinAt (fun x => inChart p l (w x)) (l p * A t) s t :=
    dL.congr_of_eventuallyEq (nhdsWithin_le_nhds el) el.self_of_nhds
  have dH : HasDerivWithinAt (fun x => P (w x) - a * inChart p l (w x)) 0 s t := by
    rw [hasDerivWithinAt_iff_isLittleO]
    simp only [smul_zero, sub_zero]
    have o2 := o1.comp_tendsto (hwt ▸ hw.tendsto : Tendsto w (𝓝 t) (𝓝 (chartPoint p)))
    exact (o2.mono nhdsWithin_le_nhds).trans_isBigO dl'.differentiableWithinAt.isBigO_sub
  have dP : HasDerivWithinAt (fun x => P (w x)) (q (chartPoint p) * A t) s t := by
    refine ((dH.add (dl'.const_mul a)).congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun x =>
        ?_) ?_
    · rw [ha, inChart_chartPoint]; have := l0 p hpS; field_simp; ring
    · simp
    · simp
  -- the branch
  set k := turns (ψ t - q (chartPoint p)) with hk
  have hk' : ∀ᶠ x in 𝓝[s] t, turns (ψ x - q (w x)) = k := by
    have cq : ContinuousAt (fun x => q (w x)) t := ContinuousAt.comp (g := q) (hwt ▸ d.dq _ b0) hw
    have hc : ContinuousWithinAt (fun x => ψ x - q (w x)) s t := (hψ.continuousAt.sub cq).continuousWithinAt
    have h1 : ∀ᶠ x in 𝓝[s] t, exp (ψ x - q (w x)) = 1 := by
      filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds n1, nhdsWithin_le_nhds n2] with x h1 h2 h3
      rw [exp_sub, eψ x h1, d.eq _ h2, inChart, h3, div_self (m0 _ (hγS x))]
    have h2 : ∀ᶠ x in 𝓝[s] t, ‖(ψ x - q (w x)) - (ψ t - q (chartPoint p))‖ < 1 := by
      have := hc.tendsto.eventually (ball_mem_nhds _ one_pos)
      filter_upwards [this] with x hx; simpa [dist_eq_norm, hwt] using hx
    have h3 : exp (ψ t - q (chartPoint p)) = 1 := by have := h1.self_of_nhdsWithin ht; rwa [hwt] at this
    filter_upwards [h1, h2] with x h4 h5
    rw [turns_spec h4, turns_spec h3, ← sub_mul, norm_mul, ← Int.cast_sub, norm_intCast] at h5
    have h6 : 1 < ‖(2 * Real.pi * I : ℂ)‖ := by
      simp only [norm_mul, norm_I, mul_one, norm_real, Complex.norm_ofNat, Real.norm_of_nonneg Real.pi_pos.le]
      linarith [Real.two_le_pi]
    by_contra h7
    have h8 : (1 : ℝ) ≤ |((turns (ψ x - q (w x)) - k : ℤ) : ℝ)| := by
      exact_mod_cast Int.one_le_abs (sub_ne_zero.2 h7)
    nlinarith
  have he : (fun x => Φ (γ x) (ψ x)) =ᶠ[𝓝[s] t] fun x =>
      C * exp (N * P (w x) / (2 * Real.pi * I)) * inChart p l (w x) ^ (N * k) := by
    filter_upwards [hk', self_mem_nhdsWithin, nhdsWithin_le_nhds n1, nhdsWithin_le_nhds n2] with x h1 h2 h3 h4
    have := d.rep h m0 h3 (Or.inr hpS) (u := ψ x) (by rw [eψ x h2, inChart, h4])
    rw [h1, h4] at this; exact this
  have dz : HasDerivWithinAt (fun x => inChart p l (w x) ^ (N * k)) (l p ^ (N * k) * ((N * k : ℤ) * A t))
      s t := by
    have := (hasDerivAt_zpow (N * k) (inChart p l (w t)) (Or.inl l0p)).comp_hasDerivWithinAt t dl'
    refine this.congr_deriv ?_
    rw [hwt, inChart_chartPoint, zpow_sub_one₀ (l0 p hpS)]; have := l0 p hpS; field_simp
  have d1 := (((dP.const_mul (N : ℂ)).div_const (2 * Real.pi * I)).cexp.const_mul C).mul dz
  refine (d1.congr_of_eventuallyEq he (he.self_of_nhdsWithin ht)).congr_deriv ?_
  have e := he.self_of_nhdsWithin ht
  simp only at e
  rw [← hp, hwt, inChart_chartPoint] at e
  rw [e, hwt, inChart_chartPoint]
  have hu := turns_log (m0 p hpS) (eψ t ht)
      (by rw [d.eq _ b0, inChart_chartPoint] : exp (q (chartPoint p)) = m p)
  rw [← hk] at hu
  have hq2 : ψ t = q (chartPoint p) + k * (2 * Real.pi * I) := by linear_combination hu
  rw [hq2]
  have hc := two_pi_I_ne
  push_cast
  generalize (2 * Real.pi * I : ℂ) = c at hc ⊢
  have hc' := mul_inv_cancel₀ hc
  simp only [div_eq_mul_inv]
  linear_combination -(C * exp (N * P (chartPoint p) * c⁻¹) * l p ^ (N * k) * N * k * A t) * hc'

end QOU.MassTheory.LiWangRegulatorPeriods
