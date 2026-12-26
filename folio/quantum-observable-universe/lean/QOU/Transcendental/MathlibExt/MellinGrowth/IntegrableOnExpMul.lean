import Mathlib.Analysis.MellinTransform
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# Integrability against a small exponential

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 integrableOn_exp_mul
-/

set_option autoImplicit false

namespace MellinGrowth

open MeasureTheory Set Filter Topology

/-- If the Mellin integral of `f` converges at `0` and `f = O(exp(-p t))`, the integral of `‖f(t)‖ exp(c t) / t` converges for every `c < p`. -/
theorem integrableOn_exp_mul {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {f : ℝ → E}
    {p c : ℝ} (hcp : c < p) (hf : MellinConvergent f 0)
    (ho : f =O[atTop] fun t => Real.exp (-p * t)) :
    IntegrableOn (fun t : ℝ => Real.exp (c * t) * (t⁻¹ * ‖f t‖)) (Ioi 0) := by
  have h1 : IntegrableOn (fun t : ℝ => t⁻¹ * ‖f t‖) (Ioi 0) := by
    refine (IntegrableOn.congr_fun hf.norm (fun t ht => ?_) measurableSet_Ioi)
    have ht : 0 < t := ht
    simp only [norm_smul, Complex.norm_cpow_eq_rpow_re_of_pos ht]
    simp [Real.rpow_neg_one]
  have hl : LocallyIntegrableOn (fun t : ℝ => Real.exp (c * t) * (t⁻¹ * ‖f t‖)) (Ioi 0) :=
    h1.locallyIntegrableOn.continuousOn_mul (by fun_prop) isOpen_Ioi.isLocallyClosed
  have hO : (fun t : ℝ => Real.exp (c * t) * (t⁻¹ * ‖f t‖)) =O[atTop]
      fun t => Real.exp (-(p - c) * t) := by
    obtain ⟨C, hC⟩ := ho.bound
    refine Asymptotics.IsBigO.of_bound C ?_
    filter_upwards [hC, eventually_ge_atTop 1] with t h ht
    have hi : t⁻¹ ≤ 1 := inv_le_one_of_one_le₀ ht
    have hi0 : 0 ≤ t⁻¹ := by positivity
    rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (Real.exp_pos _).le]
    rw [Real.norm_of_nonneg (Real.exp_pos _).le] at h
    calc Real.exp (c * t) * (t⁻¹ * ‖f t‖) ≤ Real.exp (c * t) * (1 * (C * Real.exp (-p * t))) := by
          gcongr
      _ = C * (Real.exp (c * t) * Real.exp (-p * t)) := by ring
      _ = _ := by rw [← Real.exp_add]; ring_nf
  have h3 : IntegrableOn (fun t : ℝ => Real.exp (c * t) * (t⁻¹ * ‖f t‖)) (Ici 1) :=
    (hl.mono_set (Ici_subset_Ioi.mpr one_pos)).integrableOn_of_isBigO_atTop hO
      ⟨Ioi 1, Ioi_mem_atTop 1, exp_neg_integrableOn_Ioi 1 (sub_pos.mpr hcp)⟩
  have h4 : IntegrableOn (fun t : ℝ => Real.exp (c * t) * (t⁻¹ * ‖f t‖)) (Ioc 0 1) := by
    refine Integrable.mono' ((h1.mono_set Ioc_subset_Ioi_self).const_mul (Real.exp |c|))
      ((hl.mono_set Ioc_subset_Ioi_self).aestronglyMeasurable) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
    have h0 : 0 < t := ht.1
    rw [Real.norm_of_nonneg (by positivity)]
    gcongr
    calc c * t ≤ |c| * t := by gcongr; exact le_abs_self c
      _ ≤ |c| * 1 := by gcongr; exact ht.2
      _ = |c| := mul_one _
  exact (h4.union h3).mono_set fun t ht => (le_total t 1).imp (fun h => ⟨ht, h⟩) id

end MellinGrowth
