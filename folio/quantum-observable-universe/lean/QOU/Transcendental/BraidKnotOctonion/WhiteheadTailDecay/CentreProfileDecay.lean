import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.CentreProfileEq

/-!
# `WhiteheadTailDecay`, step 10 of 17: `centre_profile_decay`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 centre_profile_decay
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- **`u`-decay brick (vdV Lemma 2b, outer direction).**  On `[0, 2π]` the centre-line
profile satisfies `h(u) + (u − π)²/(4π) ≤ h(π) = 4·clausen(π/2)`. -/
theorem centre_profile_decay {u : ℝ} (hu0 : 0 ≤ u) (hu : u ≤ 2 * π) :
    whiteheadFunctional2 u (π - u / 2) + (u - π) ^ 2 / (4 * π) ≤ 4 * clausen (π / 2) := by
  have hpi := Real.pi_pos
  set ψ : ℝ → ℝ := fun w => clausen w + 2 * clausen (π - w / 2) - 2 * clausen (π + w / 2)
    + (w - π) ^ 2 / (4 * π) with hψ
  set ψ' : ℝ → ℝ := fun w => (Real.log (Real.cos (w / 4)) - Real.log (Real.sin (w / 4)))
    + (w - π) / (2 * π) with hψ'
  have hcont : Continuous ψ := by
    simp only [hψ]
    have := QOU.Knot.continuous_clausen
    fun_prop
  have hderiv : ∀ w ∈ Set.Ioo 0 (2 * π), HasDerivAt ψ (ψ' w) w := by
    intro w hw
    obtain ⟨hw0, hw1⟩ := hw
    have h1 := QOU.Knot.hasDerivAt_clausen (θ := w) hw0 hw1
    have h2 := (QOU.Knot.hasDerivAt_clausen (θ := π - w / 2) (by linarith) (by linarith)).comp w
      (((hasDerivAt_id w).div_const 2).const_sub π)
    have h3 := (QOU.Knot.hasDerivAt_clausen (θ := π + w / 2) (by linarith) (by linarith)).comp w
      (((hasDerivAt_id w).div_const 2).const_add π)
    have h4 : HasDerivAt (fun w : ℝ => (w - π) ^ 2 / (4 * π)) ((w - π) / (2 * π)) w := by
      have := (((hasDerivAt_id w).sub_const π).pow 2).div_const (4 * π)
      convert this using 1
      all_goals first | (funext s; simp) | (simp only [id]; field_simp; ring)
    have hsum := ((h1.add (h2.const_mul 2)).sub (h3.const_mul 2)).add h4
    convert hsum using 1
    all_goals try (funext s; simp only [hψ, Pi.add_apply, Pi.sub_apply, Function.comp_apply, id]; done)
    · -- the derivative value
      simp only [hψ']
      have hc : 0 < Real.cos (w / 4) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
      have hs : 0 < Real.sin (w / 4) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
      have e1 : Real.sin ((π - w / 2) / 2) = Real.cos (w / 4) := by
        rw [show (π - w / 2) / 2 = π / 2 - w / 4 by ring, Real.sin_pi_div_two_sub]
      have e2 : Real.sin ((π + w / 2) / 2) = Real.cos (w / 4) := by
        rw [show (π + w / 2) / 2 = w / 4 + π / 2 by ring, Real.sin_add_pi_div_two]
      have e3 : Real.sin (w / 2) = 2 * Real.sin (w / 4) * Real.cos (w / 4) := by
        rw [show w / 2 = 2 * (w / 4) by ring, Real.sin_two_mul]
      rw [e1, e2, e3]
      rw [Real.log_mul (by norm_num) hc.ne',
        show 2 * (2 * Real.sin (w / 4) * Real.cos (w / 4))
          = 4 * (Real.sin (w / 4) * Real.cos (w / 4)) by ring,
        Real.log_mul (by norm_num) (by positivity), Real.log_mul hs.ne' hc.ne',
        show (4 : ℝ) = 2 * 2 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
      ring
  have hψπ : ψ π = 4 * clausen (π / 2) := by
    have h := whiteheadFunctional2_saddle
    have h' := centre_profile_eq π
    rw [show π - π / 2 = π / 2 by ring] at h'
    rw [h'] at h
    simp only [hψ, sub_self]
    rw [show (0 : ℝ) ^ 2 / (4 * π) = 0 by simp, show π - π / 2 = π / 2 by ring]
    linarith
  have hgoal : ψ u ≤ ψ π := by
    rcases le_total u π with hle | hge
    · have hmono : MonotoneOn ψ (Set.Icc 0 π) := by
        refine monotoneOn_of_deriv_nonneg (convex_Icc 0 π) hcont.continuousOn ?_ ?_
        · rw [interior_Icc]; intro w hw
          exact (hderiv w ⟨hw.1, by linarith [hw.2]⟩).differentiableAt.differentiableWithinAt
        · rw [interior_Icc]; intro w hw
          rw [(hderiv w ⟨hw.1, by linarith [hw.2]⟩).deriv]
          have := log_cot_ge (t := w / 4) (by linarith [hw.1]) (by linarith [hw.2])
          simp only [hψ']
          have e : 2 / π * (π / 4 - w / 4) = -((w - π) / (2 * π)) := by field_simp; ring
          linarith
      exact hmono ⟨hu0, hle⟩ ⟨by linarith, le_refl π⟩ hle
    · have hanti : AntitoneOn ψ (Set.Icc π (2 * π)) := by
        refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) hcont.continuousOn ?_ ?_
        · rw [interior_Icc]; intro w hw
          exact (hderiv w ⟨by linarith [hw.1], hw.2⟩).differentiableAt.differentiableWithinAt
        · rw [interior_Icc]; intro w hw
          rw [(hderiv w ⟨by linarith [hw.1], hw.2⟩).deriv]
          have := log_cot_le (t := w / 4) (by linarith [hw.1]) (by linarith [hw.2])
          simp only [hψ']
          have e : 2 / π * (w / 4 - π / 4) = (w - π) / (2 * π) := by field_simp; ring
          linarith
      exact hanti ⟨le_refl π, by linarith⟩ ⟨hge, hu⟩ hge
  rw [centre_profile_eq]
  rw [← hψπ]
  simpa [hψ] using hgoal

end QOU.Knot.WhiteheadInner
