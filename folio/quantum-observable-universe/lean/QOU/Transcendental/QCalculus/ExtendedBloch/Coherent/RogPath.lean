import QOU.Transcendental.QCalculus.ExtendedBloch.NeumannProposition25
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The Rogers dilogarithm along a path

Along a path `(z, a, b)` in the cover, the Rogers dilogarithm modulo `π²` changes by the integral of `½ (b da - a db)`.

Archimedean step: T3 rog_sub_eq_integral
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex Filter Topology Set MeasureTheory

/-- **The change of the Rogers dilogarithm along a path.** -/
theorem rog_sub_eq_integral {z a b a' b' : ℝ → ℂ} {U : Set ℝ} (hU : IsOpen U) (h01 : Icc (0 : ℝ) 1 ⊆ U) (hl : ∀ t ∈ U, IsLift (z t, a t, b t))
    (hz : ∀ t ∈ U, DifferentiableAt ℝ z t) (ha : ∀ t ∈ U, HasDerivAt a (a' t) t) (hb : ∀ t ∈ U, HasDerivAt b (b' t) t)
    (ha' : ContinuousOn a' U) (hb' : ContinuousOn b' U) :
    rog (z 1, a 1, b 1) - rog (z 0, a 0, b 0) = cls (∫ t in (0 : ℝ)..1, (b t * a' t - a t * b' t) / 2) := by
  let g : ℝ → ℂ := fun t => (b t * a' t - a t * b' t) / 2
  have hac : ContinuousOn a U := fun t ht => (ha t ht).continuousAt.continuousWithinAt
  have hbc : ContinuousOn b U := fun t ht => (hb t ht).continuousAt.continuousWithinAt
  have hg : ContinuousOn g U := ((hbc.mul ha').sub (hac.mul hb')).div_const _
  let K : ℝ → ℂ := fun t => ∫ s in (0 : ℝ)..t, g s
  have hgi : ∀ t ∈ Icc (0 : ℝ) 1, IntervalIntegrable g volume 0 t := fun t ht =>
    (hg.mono ((uIcc_of_le ht.1).trans_subset ((Icc_subset_Icc_right ht.2).trans h01))).intervalIntegrable
  let Φ : ℝ → CModPiSq := fun t => rog (z t, a t, b t) - cls (K t)
  -- `Φ` is locally constant
  have key : ∀ t₀ ∈ Icc (0 : ℝ) 1, ∀ᶠ t in 𝓝[Icc 0 1] t₀, Φ t = Φ t₀ := fun t₀ ht₀ => by
    obtain ⟨α, β, r, hα0, hβ0, hev⟩ := exists_local (hl t₀ (h01 ht₀))
    have hzc := (hz t₀ (h01 ht₀)).continuousAt
    have h1 : ∀ᶠ t in 𝓝 t₀, t ∈ U ∧ HasDerivAt α (z t)⁻¹ (z t) ∧ HasDerivAt β (1 - z t)⁻¹ (z t) ∧
        HasDerivAt r ((β (z t) * (z t)⁻¹ - α (z t) * (1 - z t)⁻¹) / 2) (z t) ∧ IsLift (z t, α (z t), β (z t)) ∧
        rog (z t, α (z t), β (z t)) = cls (r (z t)) :=
      Filter.Eventually.and (hU.mem_nhds (h01 ht₀)) (hzc.eventually hev)
    have hself := hev.self_of_nhds
    have h2 : ∀ᶠ t in 𝓝 t₀, ‖a t - α (z t)‖ < 2 ∧ ‖b t - β (z t)‖ < 2 := by
      have c1 : ContinuousAt (fun t => ‖a t - α (z t)‖) t₀ :=
        ((ha t₀ (h01 ht₀)).continuousAt.sub (hself.1.continuousAt.comp hzc)).norm
      have c2 : ContinuousAt (fun t => ‖b t - β (z t)‖) t₀ :=
        ((hb t₀ (h01 ht₀)).continuousAt.sub (hself.2.1.continuousAt.comp hzc)).norm
      refine (c1.eventually (gt_mem_nhds ?_)).and (c2.eventually (gt_mem_nhds ?_))
      · simp [hα0]
      · simp [hβ0]
    have h3 : ∀ᶠ t in 𝓝 t₀, a t = α (z t) ∧ b t = β (z t) := by
      filter_upwards [h1, h2] with t ht1 ht2
      obtain ⟨ht, -, -, -, hL, -⟩ := ht1
      obtain ⟨k1, k2⟩ := ht2
      exact ⟨eq_of_close ((hl t ht).exp_a.trans hL.exp_a.symm) k1, eq_of_close ((hl t ht).exp_b.trans hL.exp_b.symm) k2⟩
    obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff_ball.1 (h1.and h3.eventually_nhds)
    -- the difference of the two primitives
    let D : ℝ → ℂ := fun t => r (z t) - K t
    have hD : ∀ t ∈ Icc (0 : ℝ) 1 ∩ Metric.ball t₀ ε, HasDerivWithinAt D 0 (Icc (0 : ℝ) 1 ∩ Metric.ball t₀ ε) t := fun t ht => by
      obtain ⟨⟨htU, d1, d2, d3, -, -⟩, h4⟩ := hball t ht.2
      have hzt := (hz t htU).hasDerivAt
      have e1 : a' t = (z t)⁻¹ * deriv z t := (ha t htU).unique ((d1.comp t hzt).congr_of_eventuallyEq (h4.mono fun s hs => hs.1))
      have e2 : b' t = (1 - z t)⁻¹ * deriv z t := (hb t htU).unique ((d2.comp t hzt).congr_of_eventuallyEq (h4.mono fun s hs => hs.2))
      obtain ⟨e3, e4⟩ := h4.self_of_nhds
      have hK : HasDerivAt K (g t) t := intervalIntegral.integral_hasDerivAt_right (hgi t ht.1)
        (hg.stronglyMeasurableAtFilter hU t htU) (hg.continuousAt (hU.mem_nhds htU))
      refine (((d3.comp t hzt).sub hK).congr_deriv ?_).hasDerivWithinAt
      simp only [g]
      rw [e1, e2, e3, e4]
      ring
    have hconv : Convex ℝ (Icc (0 : ℝ) 1 ∩ Metric.ball t₀ ε) := (convex_Icc 0 1).inter (convex_ball t₀ ε)
    filter_upwards [inter_mem_nhdsWithin (Icc (0 : ℝ) 1) (Metric.ball_mem_nhds t₀ hε)] with t ht
    have h5 : D t = D t₀ := by
      have := hconv.norm_image_sub_le_of_norm_hasDerivWithin_le (C := 0) hD (fun s _ => by simp) ⟨ht₀, Metric.mem_ball_self hε⟩ ht
      simpa [sub_eq_zero] using this
    have h6 : ∀ s ∈ Metric.ball t₀ ε, Φ s = cls (D s) := fun s hs => by
      obtain ⟨⟨-, -, -, -, -, h7⟩, h8⟩ := hball s hs
      simp only [Φ, D, map_sub]
      rw [h8.self_of_nhds.1, h8.self_of_nhds.2, h7]
    rw [h6 t ht.2, h6 t₀ (Metric.mem_ball_self hε), h5]
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have hconst : IsLocallyConstant fun t : Icc (0 : ℝ) 1 => Φ t := (IsLocallyConstant.iff_eventually_eq _).2 fun t => by
    have := key t t.2
    rw [nhdsWithin_eq_map_subtype_coe t.2] at this
    exact this
  have h7 : Φ 1 = Φ 0 := hconst.apply_eq_of_preconnectedSpace ⟨1, by simp⟩ ⟨0, by simp⟩
  have h8 : K 0 = 0 := intervalIntegral.integral_same
  simp only [Φ, h8, map_zero, sub_zero] at h7
  rw [← h7]
  exact sub_sub_cancel _ _

end ExtendedBloch
