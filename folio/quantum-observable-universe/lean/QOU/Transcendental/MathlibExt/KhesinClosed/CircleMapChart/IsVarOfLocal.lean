import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap

/-!
# The winding number in the chart is Gauss's linking integral: `isVar_of_local`

One step towards `windingNo_eq_gaussInt`; see `CircleMapChart.lean`.

Archimedean step: T2 isVar_of_local
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- If the angle changes locally by the integral of `g`, it does so on the whole interval. -/
lemma isVar_of_local {L : ℝ} (hL : 0 ≤ L) {f : ℝ → Circle} {g : ℝ → ℝ}
    (hg : IntervalIntegrable g volume 0 L)
    (hloc : ∀ s ∈ Icc 0 L, ∀ᶠ t in 𝓝[Icc 0 L] s, f t = f s * Circle.exp (∫ u in s..t, g u)) :
    IsVar f 0 L (∫ u in (0 : ℝ)..L, g u) := by
  obtain ⟨θ₀, hθ⟩ := exp_surj (f 0)
  refine ⟨fun t => θ₀ + ∫ u in (0 : ℝ)..t, g u, ?_, fun t ht => ?_, ?_⟩
  · refine continuousOn_const.add ?_
    have := intervalIntegral.continuousOn_primitive_interval (a := 0) (b := L) (μ := volume)
      (f := g) (by
        rw [uIcc_of_le hL, integrableOn_Icc_iff_integrableOn_Ioc]
        exact (intervalIntegrable_iff_integrableOn_Ioc_of_le hL).1 hg)
    rwa [uIcc_of_le hL] at this
  · have hsub : Icc 0 t ⊆ Icc 0 L := Icc_subset_Icc_right ht.2
    have h1 := exp_integral_of_local ht.1 (c := fun u => (f u : ℂ))
      (f := fun u => (g u : ℂ) * Complex.I)
      (IntervalIntegrable.mul_const (f := fun u => (g u : ℂ))
        ⟨(hg.mono_set (by rw [uIcc_of_le hL, uIcc_of_le ht.1]; exact hsub)).1.ofReal,
          (hg.mono_set (by rw [uIcc_of_le hL, uIcc_of_le ht.1]; exact hsub)).2.ofReal⟩ _)
      fun s hs => by
        filter_upwards [(hloc s (hsub hs)).filter_mono (nhdsWithin_mono _ hsub)] with r hr
        rw [hr, Circle.coe_mul, Circle.coe_exp, intervalIntegral.integral_mul_const,
          intervalIntegral.integral_ofReal]
    refine Circle.ext ?_
    beta_reduce at h1 ⊢
    rw [h1, intervalIntegral.integral_mul_const, intervalIntegral.integral_ofReal, Circle.exp_add,
      Circle.coe_mul, hθ, Circle.coe_exp]
  · simp

end MathlibExt.KhesinClosed
