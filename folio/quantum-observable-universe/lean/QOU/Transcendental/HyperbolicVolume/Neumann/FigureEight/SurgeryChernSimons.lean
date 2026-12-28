/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeExact
import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.SimplicialSumEq

/-!
# The function `S(u)` is the Chern–Simons invariant of the figure-eight knot

Archimedean step: T3 `figureEight_surgery_chernSimons`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Filter Topology QOU.Core.AngledGluing QOU.Core.NeumannGluing
open QOU.Core.FigureEightComplement QOU.Core.RileyIdealTriangulations
open MathlibExt.MurakamiYokota (chernSimonsCS longitudeC)

/-- **`S(u)` gives the volume and the Chern–Simons invariant of the surgeries on the figure-eight
knot.** Let `M` be a hyperbolic manifold obtained by Dehn surgery, with the holonomy `u` of the
meridian near `0`, the holonomy `v` of the longitude, and the complex length `λ` of the core. Then
`v = longitudeC u`, and `i (Vol + i CS) = S(u) - πiu - uv/4 - (πi/2) λ` modulo `π²`. -/
theorem figureEight_surgery_chernSimons : ∀ᶠ u : ℂ in 𝓝 0, ∀ M : Surgery figCusps,
    meridian M.tiling.shape = u → longitude M.tiling.shape = longitudeC u ∧
      ∀ x, IsChernSimons M.Γ x → ∃ k : ℤ, I * (M.vol + x * I) =
        chernSimonsCS u - Real.pi * I / 2 * M.lam () + k * Real.pi ^ 2 := by
  filter_upwards [eventually_simplicialSum_eq] with u h M hu
  obtain ⟨-, hlong, hS⟩ := h M.tiling.shape M.mem hu
  refine ⟨hlong, fun x hx => ?_⟩
  obtain ⟨k, hk⟩ := M.exists_eq_of_signs figOrder figSigns (isSolution_fig ℂ) figP_parity
    figQ_parity (c := 1) (e := 1) (by rw [figOrder_number]; rfl) (by rw [figSigns_number]; rfl) hx
  have hv := M.volume (isSolution_fig ℂ)
  set s := simplicialSum (fun i => (figP i : ℂ)) (fun i => (figQ i : ℂ)) M.tiling.shape
  have h0 : alphaZero (fun i => (figP i : ℂ)) (fun i => (figQ i : ℂ)) = 0 := by
    simp [alphaZero, Fin.sum_univ_two, figP, figQ]
  rw [h0, zero_add, Fintype.sum_unique, neg_mul, neg_re, I_mul_re, neg_neg] at hv
  rw [Fintype.sum_unique] at hk
  refine ⟨-1 - k, ?_⟩
  have key : s = I * (M.vol + x * I) + Real.pi * I / 2 * M.lam () + (7 / 6 + k) * Real.pi ^ 2 := by
    have e1 : (s.re : ℂ) = (7 / 6 + k) * Real.pi ^ 2 - Real.pi / 2 * (M.lam ()).im - x := by
      have : s.re = (7 / 6 + k) * Real.pi ^ 2 - Real.pi / 2 * (M.lam ()).im - x := by
        rw [hk]; push_cast; ring
      rw [this]; push_cast; ring
    have e2 : (s.im : ℂ) = M.vol + Real.pi / 2 * (M.lam ()).re := by rw [← hv]; push_cast; ring
    rw [← re_add_im s, e1, e2]
    conv_rhs => rw [← re_add_im (M.lam ())]
    linear_combination (-x - Real.pi / 2 * (M.lam ()).im : ℂ) * I_sq
  rw [hS] at key
  push_cast
  linear_combination -key

end QOU.HyperbolicVolume.Neumann
