import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.LogRatioGe

/-!
# `WhiteheadTailDecay`, step 4 of 17: `functional2_v_decay`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 functional2_v_decay
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- **`v`-decay brick (vdV Lemma 2b, inner direction).**  For fixed `u ∈ [0, 2π]`,
`g(u, v) + (sin(u/2)/π)·(v − v*)² ≤ g(u, v*)` with `v* = π − u/2`. -/
theorem functional2_v_decay {u v : ℝ} (hu0 : 0 ≤ u) (hu : u ≤ 2 * π) (hv0 : 0 ≤ v)
    (huv : u + v ≤ 2 * π) :
    whiteheadFunctional2 u v + Real.sin (u / 2) / π * (v - (π - u / 2)) ^ 2
      ≤ whiteheadFunctional2 u (π - u / 2) := by
  have hpi := Real.pi_pos
  set c := Real.sin (u / 2) / π with hc
  set vs := π - u / 2 with hvs
  set φ : ℝ → ℝ := fun w => whiteheadFunctional2 u w + c * (w - vs) ^ 2 with hφ
  set φ' : ℝ → ℝ := fun w =>
    2 * (Real.log (2 * Real.sin ((u + w) / 2)) - Real.log (2 * Real.sin (w / 2)))
      + c * (2 * (w - vs)) with hφ'
  have hcont : Continuous φ := by
    simp only [hφ, whiteheadFunctional2]
    have := QOU.Knot.continuous_clausen
    fun_prop
  have hderiv : ∀ w ∈ Set.Ioo 0 (2 * π - u), HasDerivAt φ (φ' w) w := by
    intro w hw
    obtain ⟨hw0, hw1⟩ := hw
    have h1 := QOU.Knot.hasDerivAt_clausen (θ := w) hw0 (by linarith)
    have h2 := (QOU.Knot.hasDerivAt_clausen (θ := u + w) (by linarith) (by linarith)).comp w
      ((hasDerivAt_id w).const_add u)
    have h3 : HasDerivAt (fun w : ℝ => c * (w - vs) ^ 2) (c * (2 * (w - vs))) w := by
      have := ((hasDerivAt_id w).sub_const vs).pow 2
      simpa using this.const_mul c
    have hsum := ((h1.const_mul 2).const_add (clausen u)).sub (h2.const_mul 2) |>.add h3
    convert hsum using 1
    · funext x; simp only [hφ, whiteheadFunctional2, Pi.add_apply, Pi.sub_apply,
          Function.comp_apply]
    · (try simp only [hφ']); ring
  have hφ'_def : ∀ w, φ' w = 2 * (Real.log (2 * Real.sin (w / 2 + u / 2))
      - Real.log (2 * Real.sin (w / 2))) + c * (2 * (w - vs)) := by
    intro w; simp only [hφ']; ring_nf
  have hvs0 : 0 ≤ vs := by simp only [hvs]; linarith
  have hvs1 : vs ≤ 2 * π - u := by simp only [hvs]; linarith
  rcases le_total v vs with hle | hge
  · -- monotone on [0, vs]
    have hmono : MonotoneOn φ (Set.Icc 0 vs) := by
      refine monotoneOn_of_deriv_nonneg (convex_Icc 0 vs) hcont.continuousOn ?_ ?_
      · rw [interior_Icc]; intro w hw
        exact (hderiv w ⟨hw.1, by linarith [hw.2]⟩).differentiableAt.differentiableWithinAt
      · rw [interior_Icc]; intro w hw
        rw [(hderiv w ⟨hw.1, by linarith [hw.2]⟩).deriv, hφ'_def]
        have hl := log_ratio_ge (a := w / 2) (s := u / 2) (by linarith) (by linarith)
          (by linarith [hw.1]) (by simp only [hvs] at hw; linarith [hw.2])
        have : c * (2 * (w - vs)) = -(2 / π * Real.sin (u / 2) * (π / 2 - u / 2 / 2 - w / 2)) * 2 := by
          simp only [hc, hvs]; field_simp; try ring
        rw [this]
        linarith
    have := hmono ⟨hv0, hle⟩ ⟨hvs0, le_refl vs⟩ hle
    simpa [hφ] using this
  · have hanti : AntitoneOn φ (Set.Icc vs (2 * π - u)) := by
      refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) hcont.continuousOn ?_ ?_
      · rw [interior_Icc]; intro w hw
        exact (hderiv w ⟨by linarith [hw.1], hw.2⟩).differentiableAt.differentiableWithinAt
      · rw [interior_Icc]; intro w hw
        rw [(hderiv w ⟨by linarith [hw.1], hw.2⟩).deriv, hφ'_def]
        have hl := log_ratio_le (a := w / 2) (s := u / 2) (by linarith) (by linarith)
          (by simp only [hvs] at hw; linarith [hw.1]) (by linarith [hw.2])
        have : c * (2 * (w - vs)) = (2 / π * Real.sin (u / 2) * (w / 2 - (π / 2 - u / 2 / 2))) * 2 := by
          simp only [hc, hvs]; field_simp; try ring
        rw [this]
        linarith
    have := hanti ⟨le_refl vs, hvs1⟩ ⟨hge, by linarith⟩ hge
    simpa [hφ] using this

end QOU.Knot.WhiteheadInner
