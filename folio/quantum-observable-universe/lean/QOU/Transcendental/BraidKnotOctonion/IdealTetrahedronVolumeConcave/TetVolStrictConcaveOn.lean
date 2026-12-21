import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.TetVolSymm
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.IsOpenLineGood
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.HasDerivAtLineVol
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.LineVolStrictConcaveOn
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 8 of 9: `tetVol_strictConcaveOn`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tetVol_strictConcaveOn
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set
open _root_.IdealTetrahedronConcavity

/-! ## Strict concavity of the volume on the simplex -/

/-- **The Lobachevsky ideal-tetrahedron volume is strictly concave on the open
angle simplex.**  This is the analytic content of `qou-krvm` hypothesis (iv) for
the single-tetrahedron case: the volume functional is strictly concave, hence has
a unique maximiser, on the angle-structure polytope.  Symmetry-invariance is
`tetVol_symm₁₂` (and its `S₃` companions). -/
theorem tetVol_strictConcaveOn : StrictConcaveOn ℝ tetSimplex tetVol := by
  refine ⟨convex_tetSimplex, ?_⟩
  intro x hx y hy hxy a b ha hb hab
  -- direction and base coordinates
  set v1 := y.1 - x.1 with hv1
  set v2 := y.2 - x.2 with hv2
  -- the segment stays in the simplex, hence in the good set, for s ∈ [0,1]
  have hseg : ∀ s ∈ Icc (0 : ℝ) 1, lineGood x.1 x.2 v1 v2 s := by
    intro s hs
    have hs0 : (0 : ℝ) ≤ s := hs.1
    have hs1 : s ≤ 1 := hs.2
    -- (1-s)•x + s•y ∈ tetSimplex by convexity
    have hmem : ((1 - s) • x + s • y) ∈ tetSimplex :=
      convex_tetSimplex hx hy (by linarith) hs0 (by ring)
    -- coordinates of the convex combination equal the affine line
    have e1 : ((1 - s) • x + s • y).1 = x.1 + s * v1 := by
      simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul, hv1]; ring
    have e2 : ((1 - s) • x + s • y).2 = x.2 + s * v2 := by
      simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul, hv2]; ring
    obtain ⟨hp1, hp2, hp3⟩ := hmem
    rw [e1] at hp1; rw [e2] at hp2; rw [e1, e2] at hp3
    -- assemble lineGood
    refine ⟨hp1, ?_, hp2, ?_, ?_, ?_⟩
    · linarith
    · linarith
    · linarith
    · have : (0 : ℝ) < x.1 + s * v1 := hp1
      linarith
  -- direction nonzero since x ≠ y
  have hvne : v1 ≠ 0 ∨ v2 ≠ 0 := by
    by_contra h
    push_neg at h
    obtain ⟨h1, h2⟩ := h
    apply hxy
    have hx1 : y.1 = x.1 := by rw [hv1] at h1; linarith
    have hx2 : y.2 = x.2 := by rw [hv2] at h2; linarith
    exact Prod.ext hx1.symm hx2.symm
  -- strict concavity of the 1-D restriction
  have hg := lineVol_strictConcaveOn hseg hvne
  -- apply it at the endpoints 0, 1
  have h01 : (0 : ℝ) ≠ 1 := by norm_num
  have key := hg.2 (Set.left_mem_Icc.mpr (by norm_num)) (Set.right_mem_Icc.mpr (by norm_num))
    h01 ha hb hab
  -- translate the 1-D inequality back to tetVol
  have g0 : lineVol x.1 x.2 v1 v2 0 = tetVol x := by
    have a1 : x.1 + (0 : ℝ) * v1 = x.1 := by ring
    have a2 : x.2 + (0 : ℝ) * v2 = x.2 := by ring
    simp only [lineVol, tetVol, a1, a2]
  have g1 : lineVol x.1 x.2 v1 v2 1 = tetVol y := by
    have a1 : x.1 + (1 : ℝ) * v1 = y.1 := by rw [hv1]; ring
    have a2 : x.2 + (1 : ℝ) * v2 = y.2 := by rw [hv2]; ring
    simp only [lineVol, tetVol, a1, a2]
  have gb : lineVol x.1 x.2 v1 v2 (a • (0 : ℝ) + b • (1 : ℝ))
      = tetVol (a • x + b • y) := by
    have hb' : a • (0 : ℝ) + b • (1 : ℝ) = b := by simp
    have ha' : a = 1 - b := by linarith
    rw [hb']
    have p1 : (a • x + b • y).1 = a * x.1 + b * y.1 := by simp [Prod.smul_fst]
    have p2 : (a • x + b • y).2 = a * x.2 + b * y.2 := by simp [Prod.smul_snd]
    have a1 : x.1 + b * v1 = (a • x + b • y).1 := by rw [p1, hv1, ha']; ring
    have a2 : x.2 + b * v2 = (a • x + b • y).2 := by rw [p2, hv2, ha']; ring
    simp only [lineVol, tetVol, a1, a2]
  rw [g0, g1, gb] at key
  simpa only [smul_eq_mul] using key

end QOU.Archimedean
