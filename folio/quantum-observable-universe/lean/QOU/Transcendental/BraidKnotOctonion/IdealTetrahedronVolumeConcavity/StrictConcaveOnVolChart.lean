import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity.Deriv2VolSegNeg

/-!
# `IdealTetrahedronVolumeConcavity`, step 8 of 11: `strictConcaveOn_volChart`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 strictConcaveOn_volChart
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- **T3 — the Lobachevsky volume sum is strictly concave on the open angle
simplex.**

Proved by restricting to an arbitrary segment and applying Mathlib's
`strictConcaveOn_of_deriv2_neg` to the restriction, whose second derivative is
the `hessian_neg_definite` quadratic form. -/
theorem strictConcaveOn_volChart : StrictConcaveOn ℝ angleSimplex volChart := by
  refine ⟨angleSimplex_convex, ?_⟩
  rintro p hp r hr hpr α β hα hβ hαβ
  set u := r.1 - p.1 with hu
  set v := r.2 - p.2 with hv
  -- the segment parameters that stay in the simplex
  have hseg : ∀ s : ℝ, (0 ≤ s → s ≤ 1 → s ∈ segSet p.1 p.2 u v) := by
    intro s hs0 hs1
    have hcv := angleSimplex_convex hp hr (a := 1 - s) (b := s)
      (by linarith) hs0 (by ring)
    obtain ⟨c1, c2, c3⟩ := hcv
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at c1 c2 c3
    refine ⟨by rw [hu]; nlinarith, by rw [hv]; nlinarith, by rw [hu, hv]; nlinarith⟩
  have hne : u ≠ 0 ∨ v ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    exact hpr (Prod.ext (by rw [hu] at hcon; linarith [hcon.1])
      (by rw [hv] at hcon; linarith [hcon.2]))
  -- strict concavity of the restriction on `[0,1]`
  have hconc : StrictConcaveOn ℝ (Icc (0 : ℝ) 1) (volSeg p.1 p.2 u v) := by
    refine strictConcaveOn_of_deriv2_neg (convex_Icc 0 1) ?_ ?_
    · intro s hs
      exact ((hasDerivAt_volSeg (hseg s hs.1 hs.2)).continuousAt).continuousWithinAt
    · intro s hs
      rw [interior_Icc] at hs
      have := deriv2_volSeg_neg (hseg s (le_of_lt hs.1) (le_of_lt hs.2)) hne
      simpa [Function.iterate_succ, Function.comp] using this
  -- evaluate the segment inequality at the endpoints
  have h0 : volSeg p.1 p.2 u v 0 = volChart p := by
    simp [volSeg, volChart]
  have h1 : volSeg p.1 p.2 u v 1 = volChart r := by
    simp only [volSeg, volChart, one_mul, hu, hv]
    ring_nf
  have hmix : volSeg p.1 p.2 u v β = volChart (α • p + β • r) := by
    simp only [volSeg, volChart, hu, hv, Prod.fst_add, Prod.snd_add,
      Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    have hα' : α = 1 - β := by linarith
    rw [hα']; ring_nf
  have key := hconc.2
    (show (0 : ℝ) ∈ Icc (0 : ℝ) 1 by rw [mem_Icc]; norm_num)
    (show (1 : ℝ) ∈ Icc (0 : ℝ) 1 by rw [mem_Icc]; norm_num)
    (by norm_num) hα hβ hαβ
  simp only [smul_eq_mul, mul_zero, mul_one, zero_add] at key
  rw [h0, h1, hmix] at key
  simpa using key

end IdealTetrahedronConcavity
