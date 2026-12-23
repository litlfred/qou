import QOU.Transcendental.Observations.CoulombDipoleResolvent.SupersolutionUnique
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.DecayBound

/-!
# The Coulomb dipole resolvent: `resTwo_unique`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resTwo_unique
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **Uniqueness for 2s**, at every photon energy `κ² − p² > 0`: a solution that vanishes at `0` and at `∞` is `resTwo`. The potential is negative on an interval when `κ² < 2p²`; the 2p state, raised by a constant, is the comparison function. -/
theorem resTwo_unique {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) {u u' u'' : ℝ → ℝ}
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x) (h2 : ∀ x, 0 < x → HasDerivAt u' (u'' x) x)
    (hT : ∀ r, 0 < r → -u'' r + 2 / r ^ 2 * u r - 4 * p / r * u r + κ ^ 2 * u r = dipTwo p r)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (hi : Tendsto u atTop (𝓝 0)) :
    ∀ r, 0 < r → u r = resTwo p κ r := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have ht : |tS p κ| < 1 := by
    have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
    exact abs_lt.2 h
  have hδ : 0 < κ ^ 2 - p ^ 2 := by nlinarith
  obtain ⟨C, m, hm, hb⟩ := chi_bound (ν := 2) (β := 2 * p / κ) hκ0 ht hβ
  -- decay of `r² e^{−cr}` at both ends
  have hE : ∀ c : ℝ, 0 < c → Tendsto (fun r : ℝ => r ^ 2 * exp (-(c * r))) (𝓝[>] 0) (𝓝 0) ∧
      Tendsto (fun r : ℝ => r ^ 2 * exp (-(c * r))) atTop (𝓝 0) := by
    intro c hc
    constructor
    · have : ContinuousAt (fun r : ℝ => r ^ 2 * exp (-(c * r))) 0 := by fun_prop
      simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0:ℝ)))
    · refine (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 2 c hc).congr fun r => ?_
      rw [neg_mul, rpow_two]
  have hχ : ∀ l : Filter ℝ, (∀ᶠ r in l, 0 < r) →
      Tendsto (fun r : ℝ => r ^ 2 * exp (-(m * r))) l (𝓝 0) →
      Tendsto (chi 2 (2 * p / κ) κ (tS p κ)) l (𝓝 0) := by
    intro l hl h
    refine squeeze_zero_norm' ?_ (by simpa using h.const_mul C)
    filter_upwards [hl] with r hr
    simpa only [rpow_two] using hb r hr
  have hres : ∀ l : Filter ℝ, (∀ᶠ r in l, 0 < r) →
      Tendsto (fun r : ℝ => r ^ 2 * exp (-(m * r))) l (𝓝 0) →
      Tendsto (fun r : ℝ => r ^ 2 * exp (-(p * r))) l (𝓝 0) → Tendsto (resTwo p κ) l (𝓝 0) := by
    intro l hl h h'
    have := (((hχ l hl h).const_mul ((1 - tS p κ) ^ 4 / (2 * κ))).const_mul 2).sub
      (h'.const_mul (p / (κ ^ 2 - p ^ 2)))
    simpa only [resTwo, resC, mul_zero, sub_zero] using this
  have c0 := hres _ self_mem_nhdsWithin (hE m hm).1 (hE p hp).1
  have ci := hres _ (eventually_gt_atTop 0) (hE m hm).2 (hE p hp).2
  have hex := fun r (hr : 0 < r) => resTwo_ode hp hκ hr
  have hD1 : ∀ x, 0 < x → HasDerivAt (resTwo p κ) (deriv (resTwo p κ) x) x := by
    intro x hx
    obtain ⟨_, _, h, _, _⟩ := hex x hx
    exact (h x hx).differentiableAt.hasDerivAt
  have hD2 : ∀ x, 0 < x → HasDerivAt (deriv (resTwo p κ))
      (2 / x ^ 2 * resTwo p κ x - 4 * p / x * resTwo p κ x + κ ^ 2 * resTwo p κ x - dipTwo p x) x := by
    intro x hx
    obtain ⟨χ', χ'', h, h', e⟩ := hex x hx
    have hev : deriv (resTwo p κ) =ᶠ[𝓝 x] χ' := by
      filter_upwards [Ioi_mem_nhds hx] with y hy using (h y hy).deriv
    refine (h'.congr_of_eventuallyEq hev).congr_deriv ?_
    linarith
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
    (u := fun x => u x - resTwo p κ x) (u' := fun x => u' x - deriv (resTwo p κ) x)
    (g := fun x => x ^ 2 * exp (-(p * x)) + ε) (c := ε) hε0
    (fun x _ => by have : 0 ≤ x ^ 2 * exp (-(p * x)) := by positivity
                   linarith)
    (fun x hx => ?_) (fun x hx => (hfr x hx).add_const ε) hfr2
    (fun x hx => (h1 x hx).sub (hD1 x hx))
    (fun x hx => ((h2 x hx).sub (hD2 x hx)).congr_deriv (by have := hT x hx; linear_combination -this))
    (by simpa using h0.sub c0) (by simpa using hi.sub ci)
  · intro r hr
    have := this r hr
    linarith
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
