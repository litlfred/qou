/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.EventuallyHasDerivAt
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.ChernSimonsSZero
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.IsFlatSection

/-!
# The Chern–Simons section of the figure-eight knot

Archimedean step: T3 `kirkKlassen_section`
-/

set_option autoImplicit false

open Complex Filter Topology QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- **`S(u)` gives the Chern–Simons section of the figure-eight knot.** Over the path of the
representations with holonomy `u` of the meridian and `v` of the longitude, there is near `u = 0`
exactly one section which satisfies the variation formula of Kirk and Klassen and has the value
`exp (2 Vol(4₁)/π)` at the complete hyperbolic structure. It is
`[u/4πi, v/4πi; exp (2/(πi) CS_u)]` with `CS_u = S(u) - πiu - uv/4`. -/
theorem kirkKlassen_section (z : ℂ → ℂ) :
    ((∀ᶠ u in 𝓝 0, IsFlatSection (fun t => t / (4 * Real.pi * I))
        (fun t => longitudeC t / (4 * Real.pi * I)) z u) ∧
      z 0 = exp ((2 * QOU.Knot.FigureEightVolume.VOL_4_1 / Real.pi : ℝ))) ↔
    z =ᶠ[𝓝 0] fun u => exp (2 / (Real.pi * I) * chernSimonsCS u) := by
  have hp : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  have hI := I_ne_zero
  have key : ∀ u : ℂ, DifferentiableAt ℂ longitudeC u → 8 * Real.pi * I *
      (longitudeC u / (4 * Real.pi * I) * deriv (fun t : ℂ => t / (4 * Real.pi * I)) u -
        u / (4 * Real.pi * I) * deriv (fun t => longitudeC t / (4 * Real.pi * I)) u) =
      2 / (Real.pi * I) * ((longitudeC u - u * deriv longitudeC u) / 4) := fun u hu => by
    rw [((hasDerivAt_id' u).div_const _).deriv, (hu.hasDerivAt.div_const _).deriv]
    field_simp
    ring
  have h0 : exp (2 / (Real.pi * I) * chernSimonsCS 0) =
      exp ((2 * QOU.Knot.FigureEightVolume.VOL_4_1 / Real.pi : ℝ)) := by
    rw [chernSimonsCS, chernSimonsS_zero]
    congr 1
    push_cast
    field_simp
    ring
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff_ball.1 (h1.and eventually_hasDerivAt)
    set F := fun u => z u * exp (-(2 / (Real.pi * I) * chernSimonsCS u)) with hF
    have hd : ∀ u ∈ Metric.ball (0 : ℂ) ε, HasDerivAt F 0 u := fun u hu => by
      obtain ⟨⟨-, -, a⟩, a1, -, a3⟩ := hb u hu
      refine (a.mul (a3.const_mul (2 / (Real.pi * I))).neg.cexp).congr_deriv ?_
      rw [key u a1]
      ring
    filter_upwards [Metric.ball_mem_nhds 0 hε] with u hu
    have hc := (convex_ball (0 : ℂ) ε).is_const_of_fderivWithin_eq_zero (𝕜 := ℂ) (f := F)
      (fun x hx => (hd x hx).differentiableAt.differentiableWithinAt)
      (fun x hx => by
        rw [fderivWithin_of_isOpen Metric.isOpen_ball hx]
        ext
        simp [(hd x hx).deriv]) hu (Metric.mem_ball_self hε)
    have hc0 : F 0 = 1 := by
      rw [hF]; beta_reduce
      rw [h2, ← h0, ← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
    rw [hc0, hF] at hc
    beta_reduce at hc
    rw [Complex.exp_neg, ← div_eq_mul_inv, div_eq_one_iff_eq (Complex.exp_ne_zero _)] at hc
    exact hc
  · intro h
    refine ⟨?_, h.self_of_nhds.trans h0⟩
    filter_upwards [h.eventually_nhds, eventually_hasDerivAt] with u hu hs
    obtain ⟨a1, -, a3⟩ := hs
    refine ⟨differentiableAt_id.div_const _, a1.div_const _, ?_⟩
    refine (HasDerivAt.congr_of_eventuallyEq (a3.const_mul (2 / (Real.pi * I))).cexp
      hu).congr_deriv ?_
    rw [key u a1, hu.self_of_nhds]
    ring

end MathlibExt.MurakamiYokota
