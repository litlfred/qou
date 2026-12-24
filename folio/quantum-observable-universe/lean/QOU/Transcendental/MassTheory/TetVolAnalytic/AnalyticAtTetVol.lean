import QOU.Transcendental.MassTheory.TetVolAnalytic.TetSimplexThirdMemIoo

/-!
# `TetVolAnalytic`, step 6 of 7: `analyticAt_tetVol`

Split from `QOU.Transcendental.MassTheory.TetVolAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TetVolAnalytic.lean`.

Archimedean step: T1 analyticAt_tetVol
-/

namespace QOU.Archimedean
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Real Set

/-- **The Λ-sum volume chart is real-analytic at every interior angle pair.**
Each summand is `Λ` composed with an analytic coordinate map, and each of the
three angles stays inside `(0, π)` where `Λ` is analytic. -/
theorem analyticAt_tetVol {p : ℝ × ℝ} (hp : p ∈ tetSimplex) :
    AnalyticAt ℝ tetVol p := by
  have h1 : AnalyticAt ℝ (fun r : ℝ × ℝ => Lob r.1) p := by
    have hf : AnalyticAt ℝ (fun r : ℝ × ℝ => r.1) p := analyticAt_fst
    have := AnalyticAt.comp (g := Lob) (f := fun r : ℝ × ℝ => r.1) (x := p)
      (analyticAt_Lob (tetSimplex_fst_mem_Ioo hp).1 (tetSimplex_fst_mem_Ioo hp).2) hf
    simpa [Function.comp] using this
  have h2 : AnalyticAt ℝ (fun r : ℝ × ℝ => Lob r.2) p := by
    have hf : AnalyticAt ℝ (fun r : ℝ × ℝ => r.2) p := analyticAt_snd
    have := AnalyticAt.comp (g := Lob) (f := fun r : ℝ × ℝ => r.2) (x := p)
      (analyticAt_Lob (tetSimplex_snd_mem_Ioo hp).1 (tetSimplex_snd_mem_Ioo hp).2) hf
    simpa [Function.comp] using this
  have h3 : AnalyticAt ℝ (fun r : ℝ × ℝ => Lob (Real.pi - r.1 - r.2)) p := by
    have hf : AnalyticAt ℝ (fun r : ℝ × ℝ => Real.pi - r.1 - r.2) p :=
      (analyticAt_const.sub analyticAt_fst).sub analyticAt_snd
    have := AnalyticAt.comp (g := Lob)
      (f := fun r : ℝ × ℝ => Real.pi - r.1 - r.2) (x := p)
      (analyticAt_Lob (tetSimplex_third_mem_Ioo hp).1 (tetSimplex_third_mem_Ioo hp).2) hf
    simpa [Function.comp] using this
  simpa [tetVol] using (h1.add h2).add h3

end QOU.Archimedean
