import QOU.Transcendental.Observations.CoulombDipoleResolvent.PositivePotential
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPDOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledLimits

/-!
# The Coulomb dipole resolvent: `resPD_unique`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resPD_unique
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **Uniqueness in the D channel**, at every photon energy `κ² − p² > 0`. -/
theorem resPD_unique {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) {u u' u'' : ℝ → ℝ}
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x) (h2 : ∀ x, 0 < x → HasDerivAt u' (u'' x) x)
    (hT : ∀ r, 0 < r → -u'' r + 6 / r ^ 2 * u r - 4 * p / r * u r + κ ^ 2 * u r = gradD p r)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (hi : Tendsto u atTop (𝓝 0)) :
    ∀ r, 0 < r → u r = resPD p κ r := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hlim : ∀ l : Filter ℝ, l = 𝓝[>] 0 ∨ l = atTop → Tendsto (resPD p κ) l (𝓝 0) := by
    intro l hl
    obtain ⟨a, b, c⟩ := resC_limits hp hκ0 hβ hl
    have hE : Tendsto (fun r : ℝ => r ^ 2 * exp (-(p * r))) l (𝓝 0) := by
      rcases hl with rfl | rfl
      · have : ContinuousAt (fun r : ℝ => r ^ 2 * exp (-(p * r))) 0 := by fun_prop
        simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0:ℝ)))
      · refine (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 2 p hp).congr fun r => ?_
        rw [neg_mul, rpow_two]
    have := ((hE.const_mul (-p)).add (((c.neg.add (b.const_mul 2)).sub (a.const_mul p)).const_mul
      (4 * p))).const_mul (1 / (κ ^ 2 - p ^ 2))
    refine Tendsto.congr (fun r => ?_) (by simpa using this)
    simp only [resPD, gradD, liftD]; ring
  have hex := fun r (hr : 0 < r) => resPD_ode hp hκ hr
  have hD1 : ∀ x, 0 < x → HasDerivAt (resPD p κ) (deriv (resPD p κ) x) x := by
    intro x hx
    obtain ⟨_, _, h, _, _⟩ := hex x hx
    exact (h x hx).differentiableAt.hasDerivAt
  have hD2 : ∀ x, 0 < x → HasDerivAt (deriv (resPD p κ))
      (6 / x ^ 2 * resPD p κ x - 4 * p / x * resPD p κ x + κ ^ 2 * resPD p κ x - gradD p x) x := by
    intro x hx
    obtain ⟨χ', χ'', h, h', e⟩ := hex x hx
    have hev : deriv (resPD p κ) =ᶠ[𝓝 x] χ' := by
      filter_upwards [Ioi_mem_nhds hx] with y hy using (h y hy).deriv
    refine (h'.congr_of_eventuallyEq hev).congr_deriv ?_
    linarith
  have hV : ∀ x : ℝ, 0 < x → 0 < 6 / x ^ 2 - 4 * p / x + κ ^ 2 := by
    intro x hx
    have : 6 / x ^ 2 - 4 * p / x + κ ^ 2 = 6 * (1 / x - p / 3) ^ 2 + (κ ^ 2 - 2 * p ^ 2 / 3) := by
      field_simp; ring
    rw [this]; nlinarith [sq_nonneg (1 / x - p / 3)]
  intro r hr
  have := unique_of_pos (u := fun x => u x - resPD p κ x)
    (u' := fun x => u' x - deriv (resPD p κ) x) hV
    (fun x hx => (h1 x hx).sub (hD1 x hx))
    (fun x hx => ((h2 x hx).sub (hD2 x hx)).congr_deriv (by have := hT x hx; linear_combination -this))
    (by simpa using h0.sub (hlim _ (Or.inl rfl))) (by simpa using hi.sub (hlim _ (Or.inr rfl))) r hr
  linarith

end QOU.Observations.CoulombDipoleResolvent
