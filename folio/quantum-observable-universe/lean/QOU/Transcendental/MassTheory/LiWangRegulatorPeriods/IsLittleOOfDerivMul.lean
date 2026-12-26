import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `LiWangRegulatorPeriods`, step 28 of 51: `isLittleO_of_deriv_mul`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 isLittleO_of_deriv_mul
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric

/-- `H' = θ g'` with `θ(w) = 0` gives `H - H(w) = o(g - g(w))`. -/
theorem isLittleO_of_deriv_mul {g H θ : ℂ → ℂ} {w : ℂ} (hg : AnalyticAt ℂ g w)
    (hH : ∀ᶠ x in 𝓝 w, HasDerivAt H (θ x * deriv g x) x) (hθ : ContinuousAt θ w) (h0 : θ w = 0) :
    (fun x => H x - H w) =o[𝓝 w] fun x => g x - g w := by
  have hG : AnalyticAt ℂ (fun x => g x - g w) w := hg.sub analyticAt_const
  rcases hG.eventually_eq_zero_or_eventually_ne_zero with hz | hz
  · -- `g` is constant near `w`
    have h1 : ∀ᶠ x in 𝓝 w, HasDerivAt H 0 x := by
      filter_upwards [hH, hz.eventually_nhds] with x h1 h2
      have : deriv g x = 0 := by
        have h3 : g =ᶠ[𝓝 x] fun _ => g w := by filter_upwards [h2] with y hy; exact sub_eq_zero.1 hy
        rw [h3.deriv_eq, deriv_const]
      rwa [this, mul_zero] at h1
    obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff_ball.1 h1
    have h2 : ∀ᶠ x in 𝓝 w, H x - H w = 0 := by
      filter_upwards [ball_mem_nhds w hr] with x hx
      have := (convex_ball w r).norm_image_sub_le_of_norm_hasDerivWithin_le (C := 0)
        (fun y hy => (hb y hy).hasDerivWithinAt) (fun y _ => by simp) (mem_ball_self hr) hx
      simpa using this
    refine Asymptotics.IsLittleO.congr' (Asymptotics.isLittleO_zero _ _) ?_ EventuallyEq.rfl
    filter_upwards [h2] with x hx; exact hx.symm
  · obtain ⟨n, u, hu, hu0, he⟩ := hG.exists_eventuallyEq_pow_smul_nonzero_iff.2 (fun h => by
      obtain ⟨x, h1, h2⟩ := ((h.filter_mono nhdsWithin_le_nhds).and hz).exists; exact h2 h1)
    have hn : n ≠ 0 := by
      rintro rfl
      have := he.self_of_nhds
      simp at this; exact hu0 this.symm
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    -- the derivative of `g` is `O((x-w)^k)`
    have hd : ∀ᶠ x in 𝓝 w, deriv g x = (x - w) ^ k * ((k + 1) * u x + (x - w) * deriv u x) := by
      filter_upwards [he.eventually_nhds, hu.eventually_analyticAt] with x h1 h2
      have h3 : g =ᶠ[𝓝 x] fun y => (y - w) ^ (k + 1) * u y + g w := by
        filter_upwards [h1] with y hy; rw [← smul_eq_mul, ← hy, sub_add_cancel]
      rw [h3.deriv_eq]
      have := ((((hasDerivAt_id x).sub_const w).pow (k + 1)).mul h2.differentiableAt.hasDerivAt).add_const (g w)
      refine this.deriv.trans ?_
      simp only [id, Nat.add_sub_cancel]; push_cast; simp [Pi.pow_apply]; ring
    have hc : ContinuousAt (fun x => ((k + 1 : ℂ) * u x + (x - w) * deriv u x)) w :=
      (continuousAt_const.mul hu.continuousAt).add
          ((continuousAt_id.sub continuousAt_const).mul hu.deriv.continuousAt)
    set K := ‖((k + 1 : ℂ) * u w + (w - w) * deriv u w)‖ + 1 with hK
    have hK0 : 0 < K := by positivity
    have hu1 : 0 < ‖u w‖ := norm_pos_iff.2 hu0
    rw [Asymptotics.isLittleO_iff]
    intro ε hε
    set δ := ε * (‖u w‖ / 2) / K with hδ
    have hδ0 : 0 < δ := by positivity
    have e1 : ∀ᶠ x in 𝓝 w, ‖θ x‖ < δ := hθ.norm.eventually_lt continuousAt_const
        (by rw [h0, norm_zero]; exact hδ0)
    have e2 : ∀ᶠ x in 𝓝 w, ‖(k + 1 : ℂ) * u x + (x - w) * deriv u x‖ < K :=
      hc.norm.eventually_lt continuousAt_const (by rw [hK]; linarith)
    have e3 : ∀ᶠ x in 𝓝 w, ‖u w‖ / 2 < ‖u x‖ :=
      continuousAt_const.eventually_lt hu.continuousAt.norm (by linarith)
    obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff_ball.1 (hH.and (hd.and (e1.and e2)))
    filter_upwards [ball_mem_nhds w hr, he, e3] with x hx h1 h3
    have hs : closedBall w ‖x - w‖ ⊆ ball w r := closedBall_subset_ball (by simpa [dist_eq_norm] using hx)
    have b := (convex_closedBall w ‖x - w‖).norm_image_sub_le_of_norm_hasDerivWithin_le (C := δ *
        (‖x - w‖ ^ k * K))
      (fun y hy => ((hb y (hs hy)).1).hasDerivWithinAt) (fun y hy => ?_) (mem_closedBall_self (norm_nonneg _))
      (by simp [dist_eq_norm] : x ∈ closedBall w ‖x - w‖)
    · rw [h1, smul_eq_mul, norm_mul, norm_pow]
      calc _ ≤ δ * (‖x - w‖ ^ k * K) * ‖x - w‖ := b
        _ = ε * (‖x - w‖ ^ (k + 1) * (‖u w‖ / 2)) := by rw [hδ]; field_simp; ring
        _ ≤ _ := by gcongr
    · obtain ⟨-, h4, h5, h6⟩ := hb y (hs hy)
      have hy' : ‖y - w‖ ≤ ‖x - w‖ := by simpa [dist_eq_norm] using hy
      rw [norm_mul, h4, norm_mul, norm_pow]
      gcongr

end QOU.MassTheory.LiWangRegulatorPeriods
