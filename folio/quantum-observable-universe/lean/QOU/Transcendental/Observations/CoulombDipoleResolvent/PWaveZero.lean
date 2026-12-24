import QOU.Transcendental.Observations.CoulombDipoleResolvent.SupersolutionUnique
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPState

/-!
# The Coulomb dipole resolvent: `pWave_zero`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 pWave_zero
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **No decaying solution in the P wave** at the coupling `4p/r` above the 2p energy: a solution of the homogeneous equation that vanishes at `0` and at `∞` is zero, for every `κ > p`. The potential is negative on an interval when `κ² < 2p²`; the 2p state, raised by a constant, is the comparison function. -/
theorem pWave_zero {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) {u u' : ℝ → ℝ}
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x)
    (h2 : ∀ x, 0 < x → HasDerivAt u' ((2 / x ^ 2 - 4 * p / x + κ ^ 2) * u x) x)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (hi : Tendsto u atTop (𝓝 0)) :
    ∀ r, 0 < r → u r = 0 := by
  have hδ : 0 < κ ^ 2 - p ^ 2 := by nlinarith
  -- the comparison function `r² e^{−pr} + ε`
  set ε := (κ ^ 2 - p ^ 2) * exp (-4) / (32 * p ^ 4) with hε
  have hε0 : 0 < ε := by positivity
  have hfr : ∀ x : ℝ, 0 < x → HasDerivAt (fun r => r ^ 2 * exp (-(p * r)))
      (deriv (fun r => r ^ 2 * exp (-(p * r))) x) x := fun x hx => by
    obtain ⟨_, _, h, _, _⟩ := twoP_ode p κ hx
    exact (h x).differentiableAt.hasDerivAt
  have hfr2 : ∀ x : ℝ, 0 < x → HasDerivAt (deriv (fun r => r ^ 2 * exp (-(p * r))))
      ((2 / x ^ 2 - 4 * p / x + p ^ 2) * (x ^ 2 * exp (-(p * x)))) x := fun x hx => by
    obtain ⟨f', f'', h, h', e⟩ := twoP_ode p κ hx
    have hev : deriv (fun r => r ^ 2 * exp (-(p * r))) = f' := funext fun y => (h y).deriv
    rw [hev]
    exact h'.congr_deriv (by linarith)
  have := unique_of_supersolution (V := fun x => 2 / x ^ 2 - 4 * p / x + κ ^ 2)
    (u := u) (u' := u')
    (g := fun x => x ^ 2 * exp (-(p * x)) + ε) (c := ε) hε0
    (fun x _ => by have : 0 ≤ x ^ 2 * exp (-(p * x)) := by positivity
                   linarith)
    (fun x hx => ?_) (fun x hx => (hfr x hx).add_const ε) hfr2
    h1 h2 h0 hi
  · exact this
  · -- `V g − g″ = (κ² − p²) r² e^{−pr} + ε V > 0`
    have hf : 0 < x ^ 2 * exp (-(p * x)) := by positivity
    set V := 2 / x ^ 2 - 4 * p / x + κ ^ 2 with hV
    have goal : 0 < (κ ^ 2 - p ^ 2) * (x ^ 2 * exp (-(p * x))) + ε * V := by
      rcases le_or_gt 0 V with hV0 | hV0
      · have := mul_nonneg hε0.le hV0
        have := mul_pos hδ hf
        linarith
      · have e1 : V * x ^ 2 = 2 - 4 * (p * x) + κ ^ 2 * x ^ 2 := by rw [hV]; field_simp
        have hneg : 2 - 4 * (p * x) + κ ^ 2 * x ^ 2 < 0 := by
          rw [← e1]; exact mul_neg_of_neg_of_pos hV0 (by positivity)
        have hpx : 0 < p * x := mul_pos hp hx
        have hk : (p * x) ^ 2 ≤ κ ^ 2 * x ^ 2 := by
          rw [mul_pow]; exact mul_le_mul_of_nonneg_right (by nlinarith) (by positivity)
        have b1 : 1 / 2 < p * x := by nlinarith
        have b2 : p * x < 4 := by nlinarith
        have hVl : -p ^ 2 < V := by
          have : V = 2 * (1 / x - p) ^ 2 + (κ ^ 2 - 2 * p ^ 2) := by rw [hV]; field_simp; ring
          rw [this]; nlinarith [sq_nonneg (1 / x - p)]
        have hee : exp (-4) ≤ exp (-(p * x)) := exp_le_exp.2 (by linarith)
        have hx2 : 1 / (4 * p ^ 2) ≤ x ^ 2 := by
          rw [div_le_iff₀ (by positivity)]; nlinarith
        have hfl : 1 / (4 * p ^ 2) * exp (-4) ≤ x ^ 2 * exp (-(p * x)) :=
          mul_le_mul hx2 hee (exp_pos _).le (by positivity)
        have a1 := mul_le_mul_of_nonneg_left hfl hδ.le
        have a2 := mul_lt_mul_of_pos_left hVl hε0
        have a3 : ε * -p ^ 2 = -((κ ^ 2 - p ^ 2) * (1 / (4 * p ^ 2) * exp (-4))) / 8 := by
          rw [hε]; field_simp; norm_num
        have a4 : 0 < (κ ^ 2 - p ^ 2) * (1 / (4 * p ^ 2) * exp (-4)) := by positivity
        linarith
    show (2 / x ^ 2 - 4 * p / x + p ^ 2) * (x ^ 2 * exp (-(p * x)))
      < V * (x ^ 2 * exp (-(p * x)) + ε)
    have : V * (x ^ 2 * exp (-(p * x)) + ε)
        - (2 / x ^ 2 - 4 * p / x + p ^ 2) * (x ^ 2 * exp (-(p * x)))
        = (κ ^ 2 - p ^ 2) * (x ^ 2 * exp (-(p * x))) + ε * V := by rw [hV]; ring
    linarith

end QOU.Observations.CoulombDipoleResolvent
