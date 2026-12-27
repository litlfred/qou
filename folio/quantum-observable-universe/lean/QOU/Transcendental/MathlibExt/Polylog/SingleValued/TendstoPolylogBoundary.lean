import QOU.Transcendental.MathlibExt.Polylog.Sign

/-!
# `SingleValued`, `tendsto_polylog_boundary`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 tendsto_polylog_boundary
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- The value of the polylogarithm at a point `u ≠ 1` of the unit circle: `u / (1 - u)`, `-log (1 - u)`, and the series from weight two on. -/
noncomputable def boundaryPolylog : ℕ → ℂ → ℂ
  | 0, u => u / (1 - u)
  | 1, u => -Complex.log (1 - u)
  | m + 2, u => polylog (m + 2) u

theorem norm_exp_mul_of_norm_one {u : ℂ} (hu : ‖u‖ = 1) (t : ℝ) : ‖Complex.exp t * u‖ = Real.exp t := by
  rw [norm_mul, hu, mul_one, Complex.norm_exp_ofReal]

theorem one_sub_mem_slitPlane {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) : 1 - u ∈ slitPlane := by
  rw [mem_slitPlane_iff, sub_re, one_re, sub_im, one_im, zero_sub, neg_ne_zero]
  by_contra h
  push_neg at h
  have h2 : u.re ≤ 1 := hu ▸ re_le_norm u
  exact h1 (Complex.ext (by rw [one_re]; linarith [h.1]) (by rw [one_im, h.2]))

/-- `Li_m` is continuous along the radius at every point `u ≠ 1` of the unit circle. -/
theorem tendsto_polylog_boundary (m : ℕ) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) :
    Tendsto (fun t : ℝ => polylog m (Complex.exp t * u)) (𝓝[<] 0) (𝓝 (boundaryPolylog m u)) := by
  have hc : Tendsto (fun t : ℝ => Complex.exp t * u) (𝓝[<] 0) (𝓝 u) := by
    have : Continuous fun t : ℝ => Complex.exp t * u := by fun_prop
    have h := this.tendsto 0
    simp only [ofReal_zero, Complex.exp_zero, one_mul] at h
    exact h.mono_left nhdsWithin_le_nhds
  have hn : ∀ᶠ t : ℝ in 𝓝[<] 0, ‖Complex.exp t * u‖ < 1 := by
    filter_upwards [self_mem_nhdsWithin] with t (ht : t < 0)
    rw [norm_exp_mul_of_norm_one hu]; exact (by simpa using ht)
  have hne : (1 : ℂ) - u ≠ 0 := sub_ne_zero.2 h1.symm
  match m with
  | 0 =>
    refine Tendsto.congr' (hn.mono fun t ht => (polylog_zero ht).symm) ?_
    exact hc.div (tendsto_const_nhds.sub hc) hne
  | 1 =>
    refine Tendsto.congr' (hn.mono fun t ht => (polylog_one ht).symm) ?_
    exact ((continuousAt_clog (one_sub_mem_slitPlane hu h1)).tendsto.comp (tendsto_const_nhds.sub hc)).neg
  | m + 2 =>
    have h := (continuousOn_polylog_closedBall (s := m + 2) (by omega)) u (by simp [hu])
    exact h.tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨hc, hn.mono fun t ht => by simpa using ht.le⟩)

end Polylog
