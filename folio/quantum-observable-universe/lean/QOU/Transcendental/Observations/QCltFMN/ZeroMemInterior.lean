import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe

/-!
# `QCltFMN`, step 1 of 12: `zero_mem_interior`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `zero_mem_interior`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- A law with a finite moment generating function near `0` has `0` in the interior of its
exponential domain. -/
theorem zero_mem_interior (h : HasMGFNearZero μ) : (0 : ℝ) ∈ interior (integrableExpSet id μ) := by
  obtain ⟨t, ht, hi⟩ := h
  exact mem_interior.2 ⟨Ioo (-t) t, fun x hx => hi x hx, isOpen_Ioo, by constructor <;> linarith⟩

end QOU.Observations.QCltFMN
