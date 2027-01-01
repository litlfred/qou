import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ModularRay.HasSumGeomKer

/-!
# The series of ray integrals is modular resurgent: `IsContinuedDirichletSeries.zero`

A step of `ModularRay`.

Archimedean step: T2 IsContinuedDirichletSeries.zero
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

theorem IsContinuedDirichletSeries.zero : IsContinuedDirichletSeries fun _ => 0 :=
  ⟨fun _ => 0, fun _ _ => MeromorphicAt.const 0 _, 0, fun s _ => by
    have h : LSeries.term (fun _ : ℕ => (0 : ℂ)) s = fun _ => 0 := by
      funext n; simp [LSeries.term_def]
    rw [LSeriesHasSum, h]; exact hasSum_zero⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
