import QOU.Transcendental.HyperbolicVolume.Cusped.CoshDist

/-!
# Horofunctions change by at most the distance

For unit vectors `y`, `y'` at distance `d > 0` the vector `e^d y' - y` is null and future, so it pairs with a
null vector `u` to a number that is not negative: `⟨u, y⟩ ≤ e^d ⟨u, y'⟩`.

Archimedean step: T3 horo_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Horofunctions change by at most the distance.** -/
theorem horo_le {u : ℝ × ℂ × ℝ} (hu : Causal u) (h0 : u ≠ 0) (y y' : H3) :
    horo u y ≤ horo u y' + dist y y' := by
  rcases eq_or_ne y y' with rfl | hne
  · simp
  have hd : 0 < dist y y' := dist_pos.2 hne
  set d := dist y y' with hdd
  have hp : ∀ y : H3, 0 < Bf u (hypVec y) := fun y =>
    Bf_pos hu h0 (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
  have hE := Real.exp_pos d
  have he : Real.exp d * Real.exp (-d) = 1 := by rw [← Real.exp_add]; simp
  let w := Real.exp d • hypVec y' + (-1 : ℝ) • hypVec y
  have hQ : Q w = 0 := by
    rw [Q_add, Q_smul, Q_smul, Q_hyp, Q_hyp, Bf_smul, Bf_comm, Bf_hypVec, ← hdd, Real.cosh_eq]
    linear_combination -he
  have hB : 0 < Bf w (hypVec y') := by
    rw [Bf_comm, Bf_lin, Bf_self, Q_hyp, Bf_comm, Bf_hypVec, ← hdd, Real.cosh_eq]
    have : Real.exp (-d) < Real.exp d := Real.exp_lt_exp.2 (by linarith)
    linarith
  have h1 := Bf_nonneg hu (causal_of_Bf_pos hQ.ge (causal_hyp y') hB)
  rw [Bf_lin] at h1
  rw [horo, horo, add_comm, ← Real.log_exp d, ← Real.log_mul hE.ne' (by have := hp y'; positivity)]
  exact Real.log_le_log (by have := hp y; positivity) (by linarith)

end QOU.HyperbolicVolume
