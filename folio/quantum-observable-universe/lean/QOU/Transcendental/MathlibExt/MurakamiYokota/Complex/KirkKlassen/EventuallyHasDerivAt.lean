/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.SumDilog
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.EventuallyShapes
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.HasDerivAtDilog
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.HasDerivAtClosedForm

/-!
# The derivative of the Chern–Simons function of the figure-eight knot

Archimedean step: T3 `eventually_hasDerivAt`
-/

set_option autoImplicit false

open Complex Filter Topology QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- The holonomy `v` of the longitude, for the holonomy `u` of the meridian. -/
noncomputable def longitudeC (u : ℂ) : ℂ :=
  2 * phiC u + 2 * (log (1 - shapeOne u) - log (shapeTwo u)) + 2 * Real.pi * I

/-- The function `CS_u = S(u) - πiu - uv/4` of Murakami and Yokota. -/
noncomputable def chernSimonsCS (u : ℂ) : ℂ :=
  chernSimonsS u - Real.pi * I * u - u * longitudeC u / 4

/-- For `u` near `0`: `S'(u) = πi + v/2`, and `CS_u` has the derivative `(v - u v')/4`. -/
theorem eventually_hasDerivAt : ∀ᶠ u : ℂ in 𝓝 0,
    DifferentiableAt ℂ longitudeC u ∧
    HasDerivAt chernSimonsS (Real.pi * I + longitudeC u / 2) u ∧
    HasDerivAt chernSimonsCS ((longitudeC u - u * deriv longitudeC u) / 4) u := by
  filter_upwards [eventually_shapes.eventually_nhds] with u hu
  obtain ⟨h0, h1, h2, h3, h4, h5⟩ := hu.self_of_nhds
  have hφ := h0.differentiableAt.hasDerivAt
  set p := deriv phiC u
  have hz : HasDerivAt shapeOne (exp (-u - phiC u) * (-1 - p)) u :=
    ((hasDerivAt_neg u).sub hφ).cexp
  have hb : HasDerivAt (fun t => log (1 - shapeOne t)) _ u :=
    (hz.const_sub 1).clog (Or.inr (by simpa using h1.ne'))
  set b := fun t => log (1 - shapeOne t) with hbdef
  set q := -(exp (-u - phiC u) * (-1 - p)) / (1 - shapeOne u)
  have hL : longitudeC =ᶠ[𝓝 u] fun t => 2 * phiC t + 2 * (2 * b t + t) + 2 * Real.pi * I := by
    filter_upwards [hu] with t ht
    rw [longitudeC]
    linear_combination -2 * ht.2.2.2.2.2
  have hL' : HasDerivAt longitudeC (2 * p + 2 * (2 * q + 1)) u :=
    HasDerivAt.congr_of_eventuallyEq
      (((hφ.const_mul 2).add (((hb.const_mul 2).add (hasDerivAt_id u)).const_mul 2)).add_const _) hL
  have hc : HasDerivAt (fun t => -t - b t) (-1 - q) u := (hasDerivAt_neg u).sub hb
  have e1 : ∀ t, shapeOne t = exp (-t - phiC t) := fun _ => rfl
  have hw : ∀ᶠ t in 𝓝 u, shapeTwo t = exp (-t - b t) := by
    filter_upwards [hu] with t ht
    have : shapeTwo t ≠ 0 := fun h => by have := ht.2.2.1; rw [h] at this; simp at this
    rw [← exp_log this]
    congr 1
    linear_combination ht.2.2.2.2.2
  have ha : HasDerivAt (fun t => -t - phiC t) (-1 - p) u := (hasDerivAt_neg u).sub hφ
  have d1 := hasDerivAt_dilog ha h1.ne'
  have d2 := hasDerivAt_dilog hc (by
    have := h2.ne'
    rw [hw.self_of_nhds] at this
    exact this)
  have e2 : log (1 - exp (-u - b u)) = phiC u - u := by rw [← hw.self_of_nhds]; exact h4
  have e3 : log (1 - exp (-u - phiC u)) = b u := rfl
  have hS : HasDerivAt chernSimonsS (Real.pi * I + longitudeC u / 2) u := by
    have hs : chernSimonsS =ᶠ[𝓝 u] fun t => 1 / 2 * ((-t - phiC t) * b t) +
        cLiTwoExt (exp (-t - phiC t)) + 1 / 2 * ((-t - b t) * (phiC t - t)) +
        cLiTwoExt (exp (-t - b t)) + Real.pi * I * t / 2 - Real.pi ^ 2 / 6 + Real.pi * I * t +
        t * (2 * phiC t + 2 * (2 * b t + t) + 2 * Real.pi * I) / 4 := by
      filter_upwards [hu, hw, hL] with t ht hwt hLt
      have := sum_dilog ht.2.1 ht.2.2.1 ht.2.2.2.1 ht.2.2.2.2.1 ht.2.2.2.2.2
      have hc' : log (shapeTwo t) = -t - b t := by linear_combination ht.2.2.2.2.2
      rw [ht.2.2.2.1, ht.2.2.2.2.1, hc'] at this
      rw [← e1, ← hwt, chernSimonsS]
      linear_combination -this
    have hd := hasDerivAt_closedForm hφ hb d1 d2
    refine (HasDerivAt.congr_of_eventuallyEq hd hs).congr_deriv ?_
    have hLu := hL.self_of_nhds
    beta_reduce at hLu
    rw [e2, e3, hLu]
    ring
  refine ⟨hL'.differentiableAt, hS, ?_⟩
  rw [hL'.deriv]
  refine ((hS.sub ((hasDerivAt_id u).const_mul (Real.pi * I))).sub
    (((hasDerivAt_id u).mul hL').div_const 4)).congr_deriv ?_
  simp only [id]
  ring

end MathlibExt.MurakamiYokota
