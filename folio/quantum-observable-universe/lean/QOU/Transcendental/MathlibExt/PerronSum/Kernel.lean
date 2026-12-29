import QOU.Transcendental.MathlibExt.PerronSum.IntegrableInv
import Mathlib.Analysis.MellinInversion

/-!
# The Perron kernel of order one

The Mellin transform of `max(1 - u, 0)` is `1/(s (s + 1))`, and it is absolutely integrable on
vertical lines, so Mellin inversion applies.

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 kernel
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- The Perron kernel of order one. -/
theorem kernel {c u : ℝ} (hc : 0 < c) (hu : 0 < u) :
    (1 / (2 * Real.pi) : ℝ) • ∫ t : ℝ, (u : ℂ) ^ (-((c : ℂ) + t * I)) *
      (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹ = ((max (1 - u) 0 : ℝ) : ℂ) := by
  set g : ℝ → ℂ := fun u => indicator (Ioc 0 1) (fun _ => 1 : ℝ → ℂ) u
    - indicator (Ioc 0 1) (fun t => (t : ℂ) ^ (1 : ℂ) : ℝ → ℂ) u
  have hg : ∀ v : ℝ, 0 < v → g v = ((max (1 - v) 0 : ℝ) : ℂ) := fun v hv => by
    rcases le_or_gt v 1 with h | h
    · simp [g, hv, h]
    · simp [g, h.not_ge, max_eq_right (by linarith : 1 - v ≤ 0)]
  have hm : ∀ s : ℂ, 0 < s.re → HasMellin g s (s * (s + 1))⁻¹ := fun s hs => by
    have h := (hasMellin_one_Ioc hs).1
    have h' := hasMellin_cpow_Ioc 1 (s := s) (by simp; linarith)
    have := hasMellin_sub h h'.1
    rw [(hasMellin_one_Ioc hs).2, h'.2] at this
    convert this using 1
    have := ne_zero_of_re hs (le_refl s.re)
    field_simp [this.1, this.2]; ring
  have hinv := mellinInv_mellin_eq c g hu (hm c (by simpa)).1 ?_ ?_
  · rw [← hg u hu, ← hinv, mellinInv]
    congr 1
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only [smul_eq_mul]
    rw [(hm (c + t * I) (by simpa)).2]
  · refine (integrable_inv hc).congr (Eventually.of_forall fun t => ?_)
    exact (hm (c + t * I) (by simpa)).2.symm
  · have : ContinuousAt (fun v : ℝ => ((max (1 - v) 0 : ℝ) : ℂ)) u := by fun_prop
    exact this.congr (Filter.eventually_of_mem (Ioi_mem_nhds hu) fun v hv => (hg v hv).symm)

end PerronSum
