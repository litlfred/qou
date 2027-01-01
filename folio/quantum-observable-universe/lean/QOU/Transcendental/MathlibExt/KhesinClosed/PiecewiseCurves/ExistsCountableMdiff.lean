import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ContinuousOnOfPiecewise

/-!
# Piecewise `C¹` curves as finitely many edges: `exists_countable_mdiff`

One step towards `exists_crossing_disc`; see `PiecewiseCurves.lean`.

Archimedean step: T1 exists_countable_mdiff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A piecewise `C¹` curve is differentiable off a countable set. -/
lemma exists_countable_mdiff {b : ℝ → M} (hb : PiecewiseC1 I b 1) :
    ∃ C : Set ℝ, C.Countable ∧ ∀ s ∈ Icc (0 : ℝ) 1 \ C, MDifferentiableAt 𝓘(ℝ, ℝ) I b s := by
  obtain ⟨F, hF, hF1, hF2⟩ := exists_interval_cover hb
    (P := fun u v => ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc u v))
    fun t _ => ⟨1, one_pos, fun u v _ _ _ _ _ h => h⟩
  refine ⟨Prod.fst '' F ∪ Prod.snd '' F, ((hF.image _).union (hF.image _)).countable,
    fun s ⟨hs, hsC⟩ => ?_⟩
  obtain ⟨p, hp, h⟩ := hF2 s hs
  rw [mem_union, not_or] at hsC
  have h1 : p.1 < s := lt_of_le_of_ne h.1 fun h => hsC.1 ⟨p, hp, h⟩
  have h2 : s < p.2 := lt_of_le_of_ne h.2 fun h => hsC.2 ⟨p, hp, h.symm⟩
  exact ((hF1 p hp).2.2.2.contMDiffAt (Icc_mem_nhds h1 h2)).mdifferentiableAt one_ne_zero

end MathlibExt.KhesinClosed
