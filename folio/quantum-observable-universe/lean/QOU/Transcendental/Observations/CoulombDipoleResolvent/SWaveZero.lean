import QOU.Transcendental.Observations.CoulombDipoleResolvent.PWaveZero
import QOU.Transcendental.Observations.CoulombDipoleResolvent.LiftOde

/-!
# The Coulomb dipole resolvent: `sWave_zero`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 sWave_zero
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **No bound S state above the 2p energy except 1s**: a solution of the homogeneous S wave equation at `κ > p`, `κ ≠ 2p`, whose ladder image `u′ + (2p − 1/r) u` vanishes at `0` and at `∞`, is zero. -/
theorem sWave_zero {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) (h1s : κ ≠ 2 * p) {u u' : ℝ → ℝ}
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x)
    (h2 : ∀ x, 0 < x → HasDerivAt u' ((-(4 * p / x) + κ ^ 2) * u x) x)
    (h0 : Tendsto (fun r => u' r + (2 * p - 1 / r) * u r) (𝓝[>] 0) (𝓝 0))
    (hi : Tendsto (fun r => u' r + (2 * p - 1 / r) * u r) atTop (𝓝 0)) :
    ∀ r, 0 < r → u r = 0 := by
  have hinv : ∀ x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => 1 / x - 2 * p) (-1 / x ^ 2) x := fun x hx => by
    refine (((hasDerivAt_inv hx.ne').sub_const (2 * p)).congr_deriv
      (by field_simp)).congr_of_eventuallyEq ?_
    exact Eventually.of_forall fun y => by simp
  have hsq : ∀ x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => -1 / x ^ 2) (2 / x ^ 3) x := fun x hx => by
    refine ((((hasDerivAt_pow 2 x).inv (by positivity)).const_mul (-1)).congr_deriv ?_).congr_of_eventuallyEq ?_
    · field_simp; norm_num; ring
    · exact Eventually.of_forall fun y => by simp [div_eq_mul_inv]
  set w : ℝ → ℝ := fun x => -u' x + (1 / x - 2 * p) * u x with hw
  have hL := fun x (hx : 0 < x) => lift_ode (y := u) (y' := u') (φ := fun _ => 0) (φ' := 0)
    (c := κ ^ 2 - 4 * p ^ 2) hx h1
    (fun x hx => (h2 x hx).congr_deriv (by field_simp; ring)) hinv (hsq x hx) (hasDerivAt_const x 0)
  have hw1 : ∀ x, 0 < x → HasDerivAt w (deriv w x) x := by
    intro x hx
    obtain ⟨_, _, h, _, _⟩ := hL x hx
    exact (h x hx).differentiableAt.hasDerivAt
  have hw2 : ∀ x, 0 < x → HasDerivAt (deriv w) ((2 / x ^ 2 - 4 * p / x + κ ^ 2) * w x) x := by
    intro x hx
    obtain ⟨v', v'', h, h', e⟩ := hL x hx
    have hev : deriv w =ᶠ[𝓝 x] v' := by
      filter_upwards [Ioi_mem_nhds hx] with y hy using (h y hy).deriv
    refine (h'.congr_of_eventuallyEq hev).congr_deriv ?_
    have e4 : (1 / x - 2 * p) ^ 2 - -1 / x ^ 2 + (κ ^ 2 - 4 * p ^ 2) = 2 / x ^ 2 - 4 * p / x + κ ^ 2 := by
      field_simp; ring
    rw [e4] at e
    simp only [hw]
    linarith
  have hlim : ∀ l : Filter ℝ, Tendsto (fun r => u' r + (2 * p - 1 / r) * u r) l (𝓝 0) →
      Tendsto w l (𝓝 0) := fun l h => by
    refine Tendsto.congr (fun r => ?_) (by simpa using h.neg)
    simp only [hw]; ring
  have hz := pWave_zero hp hκ hw1 hw2 (hlim _ h0) (hlim _ hi)
  -- the ladder image vanishes, so `u` is a multiple of 1s, which has another energy
  intro r hr
  have hu' : u' =ᶠ[𝓝 r] fun x => (1 / x - 2 * p) * u x := by
    filter_upwards [Ioi_mem_nhds hr] with x hx
    have := hz x hx
    simp only [hw] at this
    linarith
  have hd := (((hinv r hr).mul (h1 r hr)).congr_of_eventuallyEq hu').unique (h2 r hr)
  have hr1 := hu'.eq_of_nhds
  rw [hr1] at hd
  have h3 : (4 * p ^ 2 - κ ^ 2) * u r = 0 := by
    have hr' := hr.ne'
    have : -1 / r ^ 2 * u r + (1 / r - 2 * p) * ((1 / r - 2 * p) * u r) - (-(4 * p / r) + κ ^ 2) * u r
        = (4 * p ^ 2 - κ ^ 2) * u r := by field_simp; ring
    rw [← this, hd]; ring
  refine (mul_eq_zero.1 h3).resolve_left fun h => ?_
  have : (2 * p - κ) * (2 * p + κ) = 0 := by linear_combination h
  rcases mul_eq_zero.1 this with h | h
  · exact h1s (by linarith)
  · linarith

end QOU.Observations.CoulombDipoleResolvent
