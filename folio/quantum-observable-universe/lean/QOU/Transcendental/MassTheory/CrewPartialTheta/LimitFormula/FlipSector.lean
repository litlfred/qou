import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitFormula.TendstoRayReal

/-!
# Resurgence of partial theta series: the limit formula at a rational point: `flip_sector`

A step of `LimitFormula`.

Archimedean step: T2 flip_sector
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The map `w ↦ -1/(4N²w)` maps a sector at a real point into a sector at the image. -/
theorem flip_sector (hN : 0 < N) {r : ℝ} (hr : r ≠ 0) {δ : ℝ} (hδ : 0 < δ) :
    Tendsto (fun u : ℂ => flipPoint N (r + u) - flipPoint N r) (𝓝[sector δ] 0)
      (𝓝[sector (δ / 2)] 0) := by
  have hrc : (r : ℂ) ≠ 0 := by exact_mod_cast hr
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hrn : 0 < ‖(r : ℂ)‖ := norm_pos_iff.2 hrc
  have h1 : Tendsto (fun u : ℂ => (r : ℂ) + u) (𝓝 0) (𝓝 (r : ℂ)) := by
    have : Continuous fun u : ℂ => (r : ℂ) + u := by fun_prop
    simpa using this.tendsto 0
  have hne : ∀ᶠ u : ℂ in 𝓝 0, (r : ℂ) + u ≠ 0 := h1.eventually (isOpen_ne.mem_nhds hrc)
  have hle : ∀ᶠ u : ℂ in 𝓝 0, ‖(r : ℂ) + u‖ ≤ 2 * ‖(r : ℂ)‖ :=
    (h1.norm).eventually (ge_mem_nhds (by linarith))
  refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
  · have h2 : ContinuousAt (flipPoint N) r := by
      unfold flipPoint
      exact continuousAt_const.div (by fun_prop) (by simp [hNc, hrc])
    have h3 := (h2.tendsto.comp h1).sub_const (flipPoint N r)
    rw [sub_self] at h3
    exact h3.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hne, nhdsWithin_le_nhds hle] with u hu
        h2 h3
    have hu0 : 0 < ‖u‖ := norm_pos_iff.2 hu.1
    have h5 : 0 < ‖(r : ℂ) + u‖ := norm_pos_iff.2 h2
    have him : (flipPoint N (r + u) - flipPoint N r).im = u.im / (4 * N ^ 2 * ‖(r : ℂ) + u‖ ^ 2) :=
        by
      rw [sub_im, flipPoint, dual_im hN, flipPoint, dual_im hN, add_im, ofReal_im]; simp
    have hno : ‖flipPoint N (r + u) - flipPoint N r‖ =
        ‖u‖ / (4 * N ^ 2 * ‖(r : ℂ)‖ * ‖(r : ℂ) + u‖) := by
      have : flipPoint N (r + u) - flipPoint N r = u / (4 * N ^ 2 * r * (r + u)) := by
        rw [flipPoint, flipPoint]; field_simp; ring
      rw [this]; simp
    refine ⟨norm_pos_iff.1 (by rw [hno]; positivity), ?_⟩
    rw [him, hno, div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]
    have h6 := hu.2
    have h7 : ‖(r : ℂ) + u‖ * (δ * ‖u‖) ≤ 2 * ‖(r : ℂ)‖ * u.im := by
      refine mul_le_mul h3 h6 (by positivity) (by positivity)
    have h8 : 0 ≤ 4 * (N : ℝ) ^ 2 * ‖(r : ℂ) + u‖ := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h7 h8]

end MathlibExt.PartialTheta
