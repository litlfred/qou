import QOU.Transcendental.Confinement.StabilityIndexAnalytic

/-!
# The stability index is analytic on a phase

`QOU.Transcendental.Confinement.StabilityIndexAnalytic` gives analyticity near one non-degenerate
optimum. On an open set of parameters where every optimum is non-degenerate, the value function is
therefore analytic, because the optimal value is unique.

Archimedean step: T3 `analyticOnNhd_of_nondegenerate`
-/

open Filter Topology

namespace QOU.Confinement

/-- **The stability index is analytic on a phase** on which every parameter has a strictly
complementary, primal and dual non-degenerate optimal pair. -/
theorem analyticOnNhd_of_nondegenerate {E ι : Type*} [NormedRing E] [NormedAlgebra ℝ E]
    [FiniteDimensional ℝ E] [StarRing E] [StarModule ℝ E] [Fintype ι]
    {τ : E → ℝ} (H : IsPositiveTrace ℝ τ) {A : ι → ℝ → E} {m : ι → ℝ → ℝ} {C : ℝ → E} {U : Set ℝ}
    (hU : IsOpen U) (hAs : ∀ i q, star (A i q) = A i q) (hCs : ∀ q, star (C q) = C q)
    (hA : ∀ i, AnalyticOnNhd ℝ (A i) U) (hm : ∀ i, AnalyticOnNhd ℝ (m i) U)
    (hC : AnalyticOnNhd ℝ C U)
    (hn : ∀ q ∈ U, ∃ (a b : E) (y : ι → ℝ), IsOptimalPair τ (A · q) (m · q) (C q) a y b ∧
      IsNondegenerate τ (A · q) a b)
    {v : ℝ → ℝ} (hv : ∀ q ∈ U, IsSDPValue τ (A · q) (m · q) (C q) (v q)) :
    AnalyticOnNhd ℝ v U := by
  intro q hq
  obtain ⟨a, b, y, ho, hn⟩ := hn q hq
  obtain ⟨w, hw, hev⟩ := exists_analyticAt_isSDPValue H hAs hCs (fun i => hA i q hq)
    (fun i => hm i q hq) (hC q hq) ho hn
  refine hw.congr ?_
  filter_upwards [hev, hU.mem_nhds hq] with t ht htU
  exact ht.1.unique (hv t htU).1

end QOU.Confinement
