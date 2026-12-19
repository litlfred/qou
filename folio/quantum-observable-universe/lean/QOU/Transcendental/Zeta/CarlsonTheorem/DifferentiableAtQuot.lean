import QOU.Transcendental.Zeta.CarlsonTheorem.DifferentiableS
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 3 of 15: `differentiableAt_quot`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 differentiableAt_quot
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem differentiableAt_quot {f : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U)
    (hf : DifferentiableOn ℂ f U) (h0 : ∀ k : ℤ, (k : ℂ) ∈ U → f k = 0) {w : ℂ} (hw : w ∈ U) :
    DifferentiableAt ℂ (quot f) w := by
  by_cases hs : S w = 0
  · obtain ⟨k, rfl⟩ := S_eq_zero_iff.1 hs
    have hk : f k = 0 := h0 k hw
    have hd1 : DifferentiableAt ℂ (dslope f (k : ℂ)) k :=
      ((differentiableOn_dslope (hU.mem_nhds hw)).2 hf).differentiableAt (hU.mem_nhds hw)
    have hd2 : DifferentiableAt ℂ (dslope S (k : ℂ)) k :=
      ((differentiableOn_dslope univ_mem).2 differentiable_S.differentiableOn).differentiableAt
        univ_mem
    have hg2k : dslope S (k : ℂ) k = cos (↑Real.pi * k) * (↑Real.pi * 1) := by
      rw [dslope_same, (hasDerivAt_S _).deriv]
    have hcos : cos (↑Real.pi * (k : ℂ)) ≠ 0 := by
      intro hc
      have := sin_sq_add_cos_sq (↑Real.pi * (k : ℂ))
      rw [show sin (↑Real.pi * (k : ℂ)) = S k from rfl, hs, hc] at this
      norm_num at this
    have hne : dslope S (k : ℂ) k ≠ 0 := by
      rw [hg2k]; exact mul_ne_zero hcos (by simp [Real.pi_ne_zero])
    have heq : quot f =ᶠ[𝓝 (k : ℂ)] fun z => dslope f k z / dslope S k z := by
      filter_upwards [eventually_S_ne k] with z hz
      by_cases hzk : z = k
      · subst hzk
        simp only [quot, hs, if_true, dslope_same, (hasDerivAt_S _).deriv]
      · have hsz := hz hzk
        have hsub : z - k ≠ 0 := sub_ne_zero.2 hzk
        simp only [quot, hsz, if_false, dslope_of_ne _ hzk, slope_def_field, hk, hs, sub_zero]
        field_simp
    exact (hd1.div hd2 hne).congr_of_eventuallyEq heq
  · have hfw : DifferentiableAt ℂ f w := hf.differentiableAt (hU.mem_nhds hw)
    have heq : quot f =ᶠ[𝓝 w] fun z => f z / S z := by
      filter_upwards [(differentiable_S w).continuousAt.eventually_ne hs] with z hz
      simp [quot, hz]
    exact (hfw.div (differentiable_S w) hs).congr_of_eventuallyEq heq

end QOU.Transcendental.Zeta.CarlsonTheorem
