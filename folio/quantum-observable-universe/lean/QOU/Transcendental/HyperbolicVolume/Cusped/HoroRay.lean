import QOU.Transcendental.HyperbolicVolume.Cusped.CoshDist

/-!
# Horofunctions change at unit speed along geodesics to the ideal point

From `y` move along the geodesic to or away from the ideal point of `u`: the unit vectors on it are
`e^t y + c u`.

Archimedean step: T3 exists_horo_add
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Raising and lowering a horofunction at unit speed.** -/
theorem exists_horo_add {u : ℝ × ℂ × ℝ} (hu : Causal u) (h0 : u ≠ 0) (hn : Q u = 0) (y : H3) (t : ℝ) :
    ∃ y', dist y y' ≤ |t| ∧ horo u y' = horo u y + t := by
  have hp : 0 < Bf u (hypVec y) := Bf_pos hu h0 (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
  set b := Bf u (hypVec y) with hb
  have he : Real.exp t * Real.exp (-t) = 1 := by rw [← Real.exp_add]; simp
  let l : ℝ := (Real.exp (-t) - Real.exp t) / (2 * b)
  have hl : l * b = (Real.exp (-t) - Real.exp t) / 2 := by simp only [l]; field_simp
  let w := Real.exp t • hypVec y + l • u
  have hQ : Q w = 1 := by
    rw [Q_add, Q_smul, Q_smul, Q_hyp, hn, Bf_smul, Bf_comm, ← hb]
    linear_combination 2 * Real.exp t * hl + he
  have hB : Bf (hypVec y) w = Real.cosh t := by
    rw [Bf_lin, Bf_self, Q_hyp, Bf_comm, ← hb, hl, Real.cosh_eq]; ring
  have hc : Causal w := causal_of_Bf_pos (hQ ▸ zero_le_one) (causal_hyp y) (by
    rw [Bf_comm, hB]; exact Real.cosh_pos t)
  have hQ0 : 0 < Q w := hQ ▸ one_pos
  have hy' : hypVec (rayPt w hc hQ0) = w := by rw [hypVec_rayPt, hQ]; simp
  refine ⟨rayPt w hc hQ0, ?_, ?_⟩
  · have h1 := Bf_hypVec y (rayPt w hc hQ0)
    rw [hy', hB] at h1
    have := Real.cosh_le_cosh.1 h1.ge
    rwa [abs_of_nonneg dist_nonneg] at this
  · rw [horo, horo, hy', Bf_lin, Bf_self, hn, ← hb, mul_zero, add_zero,
      show 2 * (Real.exp t * b) = Real.exp t * (2 * b) by ring,
      Real.log_mul (Real.exp_pos t).ne' (by positivity), Real.log_exp, add_comm]

end QOU.HyperbolicVolume
