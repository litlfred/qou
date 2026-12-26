import QOU.Transcendental.Observations.CoulombDipoleResolvent.SWaveZero
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPSLadder
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPSOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledLimits

/-!
# The Coulomb dipole resolvent: `resPS_unique`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resPS_unique
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **Uniqueness in the S channel**, at every photon energy except the one of the 1s level: the solution with `u` and `u′ − u/r` vanishing at `0`, and `u` and `u′` vanishing at `∞`, is `resPS`. -/
theorem resPS_unique {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) (h1s : κ ≠ 2 * p) {u u' u'' : ℝ → ℝ}
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x) (h2 : ∀ x, 0 < x → HasDerivAt u' (u'' x) x)
    (hT : ∀ r, 0 < r → -u'' r - 4 * p / r * u r + κ ^ 2 * u r = gradS p r)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (h0' : Tendsto (fun r => u' r - u r / r) (𝓝[>] 0) (𝓝 0))
    (hi : Tendsto u atTop (𝓝 0)) (hi' : Tendsto u' atTop (𝓝 0)) :
    ∀ r, 0 < r → u r = resPS p κ r := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hex := fun r (hr : 0 < r) => resPS_ode hp hκ h1s hr
  have hD1 : ∀ x, 0 < x → HasDerivAt (resPS p κ) (deriv (resPS p κ) x) x := by
    intro x hx
    obtain ⟨_, _, h, _, _⟩ := hex x hx
    exact (h x hx).differentiableAt.hasDerivAt
  have hD2 : ∀ x, 0 < x → HasDerivAt (deriv (resPS p κ))
      (-(4 * p / x) * resPS p κ x + κ ^ 2 * resPS p κ x - gradS p x) x := by
    intro x hx
    obtain ⟨χ', χ'', h, h', e⟩ := hex x hx
    have hev : deriv (resPS p κ) =ᶠ[𝓝 x] χ' := by
      filter_upwards [Ioi_mem_nhds hx] with y hy using (h y hy).deriv
    refine (h'.congr_of_eventuallyEq hev).congr_deriv ?_
    linarith
  have hlim : ∀ l : Filter ℝ, l = 𝓝[>] 0 ∨ l = atTop →
      Tendsto (fun r => deriv (resPS p κ) r + (2 * p - 1 / r) * resPS p κ r) l (𝓝 0) := by
    intro l hl
    have hpos : ∀ᶠ r in l, (0:ℝ) < r := by
      rcases hl with rfl | rfl
      · exact self_mem_nhdsWithin
      · exact eventually_gt_atTop 0
    have hE : ∀ n : ℕ, Tendsto (fun r : ℝ => r ^ (n + 1) * exp (-(p * r))) l (𝓝 0) := by
      intro n
      rcases hl with rfl | rfl
      · have : ContinuousAt (fun r : ℝ => r ^ (n + 1) * exp (-(p * r))) 0 := by fun_prop
        simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0:ℝ)))
      · refine (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero ((n + 1 : ℕ) : ℝ) p hp).congr fun r => ?_
        rw [neg_mul, rpow_natCast]
    have ha := (resC_limits hp hκ0 hβ hl).1
    have := ((((hE 0).const_mul (2 * p)).sub ((hE 1).const_mul (p ^ 2))).const_mul
      (1 / (κ ^ 2 - p ^ 2))).add ((((hE 0).add (ha.const_mul (4 * p ^ 2 - κ ^ 2))).sub
      ((hE 0).const_mul (3 * p / (κ ^ 2 - p ^ 2) * p))).const_mul (2 * p / (4 * p ^ 2 - κ ^ 2)))
    refine Tendsto.congr' ?_ (by simpa using this)
    filter_upwards [hpos] with r hr
    rw [resPS_ladder hp hκ hr]
    ring
  have hu0 : Tendsto (fun r => u' r + (2 * p - 1 / r) * u r) (𝓝[>] 0) (𝓝 0) := by
    refine Tendsto.congr (fun r => ?_) (by simpa using h0'.add (h0.const_mul (2 * p)))
    ring
  have hui : Tendsto (fun r => u' r + (2 * p - 1 / r) * u r) atTop (𝓝 0) := by
    have hinv : Tendsto (fun r : ℝ => 1 / r) atTop (𝓝 0) := by simpa using tendsto_inv_atTop_zero (𝕜 := ℝ)
    refine Tendsto.congr (fun r => ?_)
      (by simpa using hi'.add ((hi.const_mul (2 * p)).sub (hinv.mul hi)))
    ring
  intro r hr
  have := sWave_zero hp hκ h1s (u := fun x => u x - resPS p κ x)
    (u' := fun x => u' x - deriv (resPS p κ) x)
    (fun x hx => (h1 x hx).sub (hD1 x hx))
    (fun x hx => ((h2 x hx).sub (hD2 x hx)).congr_deriv (by have := hT x hx; linear_combination -this))
    (by have := hu0.sub (hlim _ (Or.inl rfl))
        rw [sub_zero] at this
        exact this.congr fun r => by ring)
    (by have := hui.sub (hlim _ (Or.inr rfl))
        rw [sub_zero] at this
        exact this.congr fun r => by ring) r hr
  linarith

end QOU.Observations.CoulombDipoleResolvent
