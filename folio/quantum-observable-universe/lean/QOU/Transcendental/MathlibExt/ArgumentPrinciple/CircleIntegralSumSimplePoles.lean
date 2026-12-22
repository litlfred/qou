import QOU.Transcendental.MathlibExt.ArgumentPrinciple.CircleIntegrableSumSimplePoles
import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 7 of 9: `circleIntegral_sum_simple_poles`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 circleIntegral_sum_simple_poles
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **Sum-swap for a Finset of interior simple poles (sorry-free).** The contour integral
of `Σ_{u∈T} a u·(z-u)⁻¹` over `C(c,R)` is `Σ_{u∈T} a u·2πi`, by
`circleIntegral.integral_sub_inv_of_mem_ball` (the off-centre Cauchy pole integral) applied
term by term. This is the sum side of the argument principle's contour integral. -/
lemma circleIntegral_sum_simple_poles {c : ℂ} {R : ℝ} (hR : 0 ≤ R) (T : Finset ℂ)
    (a : ℂ → ℂ) (hT : ∀ u ∈ T, u ∈ Metric.ball c R) :
    (∮ z in C(c, R), ∑ u ∈ T, a u * (z - u)⁻¹)
      = ∑ u ∈ T, a u * (2 * (Real.pi : ℂ) * Complex.I) := by
  have hci : ∀ (T' : Finset ℂ), (∀ u ∈ T', u ∈ Metric.ball c R) →
      CircleIntegrable (fun z => ∑ u ∈ T', a u * (z - u)⁻¹) c R :=
    fun T' hT' => circleIntegrable_sum_simple_poles hR T' a hT'
  induction T using Finset.cons_induction with
  | empty =>
      simp only [Finset.sum_empty]
      simp only [circleIntegral, smul_zero, intervalIntegral.integral_zero]
  | cons x s hx ih =>
      have hxb : x ∈ Metric.ball c R := hT x (Finset.mem_cons_self x s)
      have hsb : ∀ u ∈ s, u ∈ Metric.ball c R := fun u hu => hT u (Finset.mem_cons_of_mem hu)
      have hInt1 : CircleIntegrable (fun z => a x * (z - x)⁻¹) c R := by
        have := hci {x} (by simpa using hxb)
        simpa using this
      have hInt2 : CircleIntegrable (fun z => ∑ u ∈ s, a u * (z - u)⁻¹) c R := hci s hsb
      have hfun : (fun z => ∑ u ∈ s.cons x hx, a u * (z - u)⁻¹)
          = (fun z => a x * (z - x)⁻¹ + ∑ u ∈ s, a u * (z - u)⁻¹) := by
        funext z; rw [Finset.sum_cons]
      rw [hfun, circleIntegral.integral_add hInt1 hInt2]
      rw [circleIntegral.integral_const_mul, circleIntegral.integral_sub_inv_of_mem_ball hxb]
      rw [ih hsb]
      rw [Finset.sum_cons]

end ArgumentPrinciple
