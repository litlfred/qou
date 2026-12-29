import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.QuasiAffine

/-!
# Paths that move every small set into one place: `speed_join`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 speed_join
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The speed of two paths, one after the other. -/
lemma speed_join {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {τ ρ : ℝ → M → M} {x : M} {C D : ℝ} (hC : 0 ≤ C)
    (hD : 0 ≤ D)
    (h0 : ρ 0 (τ 1 x) = τ 1 x) (h1 : PiecewiseC1 I (fun s => τ s x) 1)
    (h2 : PiecewiseC1 I (fun s => ρ s (τ 1 x)) 1)
    (h3 : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → ℓ (τ s x) (vel (fun s => τ s x) s) ≤ C)
    (h4 : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 →
      ℓ (ρ s (τ 1 x)) (vel (fun s => ρ s (τ 1 x)) s) ≤ D) :
    ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 →
      ℓ (joinPath τ ρ s x) (vel (fun s => joinPath τ ρ s x) s) ≤ 2 * (C + D) := by
  have f1 := MeasureTheory.QuasiMeasurePreserving.ae (quasi_affine 0) (h3.and (ae_mdifferentiableAt_of_piecewise h1))
  have f2 := MeasureTheory.QuasiMeasurePreserving.ae (quasi_affine (-1)) (h4.and (ae_mdifferentiableAt_of_piecewise h2))
  have f3 : ∀ᵐ s : ℝ, s ≠ 1 / 2 := by simp [ae_iff]
  filter_upwards [f1, f2, f3] with s g1 g2 g3 hs
  rcases lt_or_gt_of_ne g3 with h | h
  · have hs' : 2 * s + 0 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.1], by linarith⟩
    have e : (fun s => joinPath τ ρ s x) =ᶠ[𝓝 s] fun s => τ (2 * s + 0) x := by
      filter_upwards [Iio_mem_nhds h] with z hz
      rw [joinPath_left _ _ (le_of_lt hz), add_zero]
    refine (gauge_vel_congr ℓ e).trans_le ?_
    rw [vel_comp_affine (c := fun s => τ s x) (g1.2 hs'), hℓ.smul, abs_two]
    have := g1.1 hs'
    linarith
  · have hs' : 2 * s + (-1) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [hs.2]⟩
    have e : (fun s => joinPath τ ρ s x) =ᶠ[𝓝 s] fun s => ρ (2 * s + (-1)) (τ 1 x) := by
      filter_upwards [Ioi_mem_nhds h] with z hz
      rw [joinPath_right (le_of_lt hz) h0, sub_eq_add_neg]
    refine (gauge_vel_congr ℓ e).trans_le ?_
    rw [vel_comp_affine (c := fun s => ρ s (τ 1 x)) (g2.2 hs'), hℓ.smul, abs_two]
    have := g2.1 hs'
    linarith

end

end MathlibExt.KhesinClosed
