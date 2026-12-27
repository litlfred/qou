import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.ContinuousLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobPiSub
import Mathlib.Analysis.Calculus.FDeriv.Extend
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc

/-!
# The slope of the volume at a flat ideal tetrahedron

A flat ideal tetrahedron has the angles `π`, `0`, `0`. If they change to `π - 2 t`, `(1 + s) t`, `(1 - s) t`, then the volume grows with the slope
`2 log 2 - (1 + s) log (1 + s) - (1 - s) log (1 - s)`. The slope is finite, because the singular terms `log t` cancel.

Archimedean step: T3 `hasDerivWithinAt_flat`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 6 (double degeneracy).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open _root_.BlochWignerLobachevsky Topology Filter Set

/-- The slope of the volume at a flat ideal tetrahedron. -/
noncomputable def flatSlope (s : ℝ) : ℝ := 2 * Real.log 2 - (1 + s) * Real.log (1 + s) - (1 - s) * Real.log (1 - s)

/-- **The volume at a flat tetrahedron** has the one-sided derivative `flatSlope s`. -/
theorem hasDerivWithinAt_flat {s : ℝ} (hs : |s| < 1) :
    HasDerivWithinAt (fun t : ℝ => Lob (Real.pi - 2 * t) + Lob ((1 + s) * t) + Lob ((1 - s) * t)) (flatSlope s) (Ici 0) 0 := by
  obtain ⟨h1, h2⟩ := abs_lt.1 hs
  have hπ := Real.pi_gt_three
  let l : ℝ → ℝ → ℝ := fun c t => Real.log (2 * Real.sin (c * t))
  have hd : ∀ t ∈ Ioo (0 : ℝ) 1, HasDerivAt (fun t : ℝ => Lob (Real.pi - 2 * t) + Lob ((1 + s) * t) + Lob ((1 - s) * t))
      (2 * l 2 t - (1 + s) * l (1 + s) t - (1 - s) * l (1 - s) t) t := by
    intro t ⟨t0, t1⟩
    have g : ∀ c : ℝ, 0 < c → c ≤ 2 → HasDerivAt (fun t : ℝ => Lob (c * t)) (-(c * l c t)) t := fun c c0 c2 => by
      have h := QOU.Archimedean.hasDerivAt_Lob (t := c * t) (by positivity) (by nlinarith)
      have h' := HasDerivAt.comp (h₂ := Lob) t h ((hasDerivAt_id t).const_mul c)
      exact h'.congr_deriv (by simp only [l]; ring)
    have e : (fun t : ℝ => Lob (Real.pi - 2 * t) + Lob ((1 + s) * t) + Lob ((1 - s) * t)) =
        fun t => -Lob (2 * t) + Lob ((1 + s) * t) + Lob ((1 - s) * t) := by
      funext t; rw [IdealTetrahedronConcavity.Lob_pi_sub]
    rw [e]
    exact (((g 2 (by norm_num) le_rfl).neg.add (g (1 + s) (by linarith) (by linarith))).add (g (1 - s) (by linarith) (by linarith))).congr_deriv (by ring)
  refine hasDerivWithinAt_Ici_of_tendsto_deriv (s := Ioo 0 1) (fun t ht => (hd t ht).differentiableAt.differentiableWithinAt) ?_
    (Ioo_mem_nhdsGT one_pos) ?_
  · have hc := IdealTetrahedronConcavity.continuous_Lob
    exact (by fun_prop : Continuous fun t : ℝ => Lob (Real.pi - 2 * t) + Lob ((1 + s) * t) + Lob ((1 - s) * t)).continuousWithinAt
  · -- the terms `log t` cancel
    have hl : ∀ c : ℝ, 0 < c → c ≤ 2 → ∀ t ∈ Ioo (0 : ℝ) 1, l c t = Real.log (2 * t) + Real.log c + Real.log (Real.sinc (c * t)) := by
      intro c c0 c2 t ⟨t0, t1⟩
      have h3 : 0 < c * t := by positivity
      have h4 : 0 < Real.sin (c * t) := Real.sin_pos_of_pos_of_lt_pi h3 (by nlinarith)
      have h5 : Real.sinc (c * t) = Real.sin (c * t) / (c * t) := Real.sinc_of_ne_zero h3.ne'
      have h6 : 0 < Real.sinc (c * t) := by rw [h5]; positivity
      rw [← Real.log_mul (by positivity) c0.ne', ← Real.log_mul (by positivity) h6.ne', h5]
      simp only [l]
      congr 1
      rw [show 2 * t * c = 2 * (c * t) by ring, mul_assoc, mul_div_cancel₀ _ h3.ne']
    have ht : ∀ c : ℝ, Tendsto (fun t => Real.log (Real.sinc (c * t))) (𝓝[>] 0) (𝓝 0) := fun c => by
      have h3 : ContinuousAt (fun t => Real.log (Real.sinc (c * t))) 0 := by
        refine ContinuousAt.log ((Real.continuous_sinc.comp (continuous_const.mul continuous_id)).continuousAt) ?_
        simp
      have := h3.tendsto
      simp only [mul_zero, Real.sinc_zero, Real.log_one] at this
      exact this.mono_left nhdsWithin_le_nhds
    have h7 := (((ht 2).const_mul 2).sub ((ht (1 + s)).const_mul (1 + s))).sub ((ht (1 - s)).const_mul (1 - s))
    have h8 := h7.const_add (flatSlope s)
    simp only [mul_zero, sub_zero, add_zero] at h8
    refine h8.congr' ?_
    filter_upwards [Ioo_mem_nhdsGT one_pos] with t ht
    rw [(hd t ht).deriv, hl 2 (by norm_num) le_rfl t ht, hl (1 + s) (by linarith) (by linarith) t ht, hl (1 - s) (by linarith) (by linarith) t ht, flatSlope]
    ring

end QOU.Core.LayeredGluing
