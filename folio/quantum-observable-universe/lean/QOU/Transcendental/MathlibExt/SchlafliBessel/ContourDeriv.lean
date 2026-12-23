/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralLine

/-!
# `contour_deriv`

Part of the proof of Johansson's Lemma 3.9: the contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `contour_deriv`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- The contour integral of a derivative that vanishes at the far end. -/
theorem contour_deriv {G G' : ℂ → ℂ} (hG : ∀ w, HasDerivAt G (G' w) w) (hc : Continuous G')
    (hi : IntegrableOn (fun x : ℝ => G' (x + Real.pi * I)) (Ioi 0))
    (ht : Tendsto (fun x : ℝ => G (x + Real.pi * I)) atTop (𝓝 0)) :
    contour G' = -G 0 := by
  have h1 : ∫ θ in (0 : ℝ)..Real.pi, G' (θ * I) * I = G (Real.pi * I) - G 0 := by
    simpa using integral_line hG hc 0 I 0 Real.pi
  have h2 : ∫ x in Ioi (0 : ℝ), G' (x + Real.pi * I) = 0 - G (Real.pi * I) := by
    have hd : ∀ x ∈ Ici (0 : ℝ),
        HasDerivAt (fun x : ℝ => G (x + Real.pi * I)) (G' (x + Real.pi * I)) x := fun x _ => by
      simpa [add_comm] using hasDerivAt_line hG (Real.pi * I) 1 x
    rw [integral_Ioi_of_hasDerivAt_of_tendsto' hd hi ht]
    simp
  rw [contour, h1, h2]
  ring

end MathlibExt.BesselAiry
