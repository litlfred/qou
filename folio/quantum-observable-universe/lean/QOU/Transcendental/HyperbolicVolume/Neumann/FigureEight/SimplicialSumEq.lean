/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.FigureEightHolonomy
import QOU.Core.FigureEightSigns
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.ExistsSurgery
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.EventuallyLogEq
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.EventuallyHasDerivAt

/-!
# The dilogarithm sum of the figure-eight knot is `π²/6 + S(u) - πiu - uv/4`

Archimedean step: T3 `eventually_simplicialSum_eq`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Filter Topology QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Core.FigureEightComplement QOU.Core.RileyIdealTriangulations
open MathlibExt.MurakamiYokota (chernSimonsS chernSimonsCS longitudeC shapeOne shapeTwo phiC
  eventually_log_eq eventually_shapes sum_dilog)

/-- The holonomy of the meridian of the figure-eight knot, from the shapes of the two tetrahedra. -/
noncomputable def meridian (z : Fin 2 → ℂ) : ℂ := cuspL.eval (linkCochain (logParam z))

/-- The holonomy of the longitude of the figure-eight knot. -/
noncomputable def longitude (z : Fin 2 → ℂ) : ℂ :=
  cuspM.eval (linkCochain (logParam z)) + meridian z

/-- **The dilogarithm sum of the figure-eight knot.** For each deformation of the hyperbolic
structure with the holonomy `u` of the meridian near `0`, the holonomy `v` of the longitude is the
function `longitudeC u`, and the sum of the dilogarithms of the two tetrahedra is
`π²/6 + S(u) - πiu - uv/4`. -/
theorem eventually_simplicialSum_eq : ∀ᶠ u : ℂ in 𝓝 0, ∀ z ∈ deformations figGluing,
    meridian z = u → z = ![shapeOne u, shapeTwo u] ∧ longitude z = longitudeC u ∧
      simplicialSum (fun i => (figP i : ℂ)) (fun i => (figQ i : ℂ)) z =
        Real.pi ^ 2 / 6 + chernSimonsCS u := by
  filter_upwards [eventually_log_eq] with u hbranch z hz hu
  obtain ⟨him, hedge⟩ := hz
  obtain ⟨h1, h2, h3⟩ := deformation_params (Real.pi * I : ℂ) (fun i => log (z i))
    (fun i => log (1 - z i)) (hedge (0, 0, 1) (by decide)) hu
  have hz0 : ∀ i, z i ≠ 0 := fun i h => by have := him i; rw [h] at this; simp at this
  have hz1 : ∀ i, 1 - z i ≠ 0 := fun i h => by
    have := him i
    rw [← sub_eq_zero.1 h] at this
    simp at this
  have ha : log (z 0) = -u - phiC u := by
    refine hbranch (z 0) (z 1) (him 0) ?_ ?_
    · rw [← h2, Complex.exp_add, exp_log (hz1 0), exp_log (hz0 1)]
    · rw [← Complex.exp_nat_mul, show ((2 : ℕ) : ℂ) * -u = log (1 - z 1) + log (z 0) by
        rw [h1]; push_cast; ring, Complex.exp_add, exp_log (hz1 1), exp_log (hz0 0)]
  have hd : log (1 - z 1) = phiC u - u := by rw [h1, ha]; ring
  have hs := sum_dilog (him 0) (him 1) ha hd h2
  have hv : longitude z = 2 * phiC u + 2 * (log (1 - z 0) - log (z 1)) + 2 * Real.pi * I := by
    rw [longitude, hu]
    refine h3.trans ?_
    rw [ha]
    ring
  have z0 : z 0 = shapeOne u := by rw [shapeOne, ← ha, exp_log (hz0 0)]
  have z1 : z 1 = shapeTwo u := by rw [shapeTwo, ← hd, exp_log (hz1 1), sub_sub_cancel]
  have hv' : longitude z = longitudeC u := by rw [hv, longitudeC, z0, z1]
  refine ⟨?_, hv', ?_⟩
  · funext i
    fin_cases i
    · exact z0
    · exact z1
  rw [chernSimonsCS, ← hv', hv, chernSimonsS, simplicialSum, Fin.sum_univ_two, rogers, rogers]
  simp only [figP, figQ, Matrix.cons_val]
  push_cast
  linear_combination hs

end QOU.HyperbolicVolume.Neumann
