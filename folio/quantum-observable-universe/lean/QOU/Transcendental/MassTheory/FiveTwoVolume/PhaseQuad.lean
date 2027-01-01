import QOU.Transcendental.MathlibExt.SecondOrder
import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseDeriv

/-!
# The second derivative of the phase at the critical point

Archimedean step: T3 tendsto_phase_quad
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Filter Topology

/-- `(Ψ (τ₀ + h) - Ψ τ₀)/h² → a` with `Re a < 0`, for real `h → 0`. Here `2a = -2πi (1 + 2X)/(1 - X)`, whose real part has the sign of `Im X`. -/
theorem tendsto_phase_quad {τ : ℂ} (hτ : 0 < τ.im) (hX : (cexp (2 * Real.pi * I * τ)).im < 0)
    (hs : Real.pi * I * (1 - 2 * τ) + 3 * log (1 - cexp (2 * Real.pi * I * τ)) = 0) :
    ∃ a : ℂ, a.re < 0 ∧ Tendsto (fun h : ℝ => (phase (τ + h) - phase τ) / (h : ℂ) ^ 2) (𝓝[≠] 0) (𝓝 a) := by
  set X := cexp (2 * Real.pi * I * τ) with hXd
  have h1 : 1 - X ≠ 0 := fun h => by
    have := congrArg im h; simp at this; rw [this] at hX; exact lt_irrefl _ hX
  have hsl : 1 - X ∈ slitPlane := Or.inr (by simp; exact hX.ne)
  have dQ : HasDerivAt (fun τ => cexp (2 * Real.pi * I * τ)) (X * (2 * Real.pi * I)) τ := by
    simpa using ((hasDerivAt_id τ).const_mul (2 * Real.pi * I)).cexp
  have d : HasDerivAt (fun τ => Real.pi * I * (1 - 2 * τ) + 3 * log (1 - cexp (2 * Real.pi * I * τ)))
      (Real.pi * I * -2 + 3 * (-(X * (2 * Real.pi * I)) / (1 - X))) τ := by
    have := ((((hasDerivAt_id τ).const_mul 2).const_sub 1).const_mul (Real.pi * I)).add (((dQ.const_sub 1).clog hsl).const_mul 3)
    convert this using 1
    · funext z; simp
    · simp; ring
  have hev : ∀ᶠ z in 𝓝 τ, HasDerivAt phase (Real.pi * I * (1 - 2 * z) + 3 * log (1 - cexp (2 * Real.pi * I * z))) z := by
    filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds hτ] with z hz using hasDerivAt_phase hz
  have h2 := MathlibExt.tendsto_second_order hev hs d
  refine ⟨_, ?_, h2.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)⟩
  · have hn : 0 < normSq (1 - X) := normSq_pos.2 h1
    have e : (Real.pi * I * -2 + 3 * (-(X * (2 * Real.pi * I)) / (1 - X))) / 2 = ((-Real.pi : ℝ) : ℂ) * (I * ((1 + 2 * X) / (1 - X))) := by
      push_cast; field_simp; ring
    rw [e, re_ofReal_mul, I_mul_re, div_im]
    have e2 : -((1 + 2 * X).im * (1 - X).re / normSq (1 - X) - (1 + 2 * X).re * (1 - X).im / normSq (1 - X)) = -(3 * X.im) / normSq (1 - X) := by
      rw [← sub_div, ← neg_div]; congr 1; simp; ring
    rw [e2]
    exact mul_neg_of_neg_of_pos (neg_lt_zero.2 Real.pi_pos) (div_pos (by linarith) hn)
  · have := (continuous_ofReal.tendsto 0).mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
    simpa using this
  · filter_upwards [self_mem_nhdsWithin] with h hh
    simpa using hh

end QOU.Mass.FiveTwoVolume
