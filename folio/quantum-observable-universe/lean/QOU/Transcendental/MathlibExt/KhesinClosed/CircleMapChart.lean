import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap

/-!
# The winding number in the chart is Gauss's linking integral

The angle of the circle map of `η` changes along a curve in the chart by `2π` times the integral of
Gauss's density (`isVar_of_local`, `phase_along`). So for a loop in the chart the winding number is
Gauss's linking integral (`windingNo_eq_gaussInt`).

Archimedean step: T2 Gauss's linking integral as a winding number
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

section

variable {a L : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve L γ) (hη : ClosedCurve a η)
  (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, γ s ≠ η t)

include hγ hη hd

/-- The angle of the circle map along a curve in `ℝ³`. -/
lemma phase_along {s : ℝ} (hs : s ∈ Icc 0 L) : ∀ᶠ t in 𝓝[Icc 0 L] s,
    phase a η (γ t) = phase a η (γ s) * Circle.exp (∫ u in s..t, 2 * π * lineDens a γ η u) := by
  obtain ⟨N, hN, hV⟩ := hη.exists_dir' (hd s hs)
  filter_upwards [cpot_along hγ hη hd hN hs hV] with t ht
  rw [phase_eq hη hN ht.1, phase_eq hη hN hV, ← Circle.exp_add,
    intervalIntegral.integral_const_mul]
  congr 1
  linarith [ht.2]

lemma isVar_phase : IsVar (fun s => phase a η (γ s)) 0 L (2 * π * gaussInt L a γ η) := by
  obtain ⟨h1, h2⟩ := lineDens_data hγ hη hd
  rw [h2, ← intervalIntegral.integral_const_mul]
  exact isVar_of_local hγ.nonneg (h1.const_mul _) fun s hs => phase_along hγ hη hd hs

/-- **In the chart the winding number is Gauss's linking integral.** -/
theorem windingNo_eq_gaussInt {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M E3}
    (hk : k.target = univ) {b : ℝ → M} (hb : ∀ s ∈ Icc 0 L, b s = k.symm (γ s)) :
    windingNo k a η b L = gaussInt L a γ η := by
  have h1 : IsVar (fun s => circleMap k a η (b s)) 0 L (2 * π * gaussInt L a γ η) := by
    refine (isVar_phase hγ hη hd).congr fun s hs => ?_
    have h2 : γ s ∈ k.target := by rw [hk]; exact mem_univ _
    rw [hb s hs, circleMap_of_mem (k.map_target h2), k.right_inv h2]
  have := two_pi_pos.ne'
  rw [windingNo, h1.turn_eq hγ.nonneg, mul_div_cancel_left₀ _ this]

end

end MathlibExt.KhesinClosed
