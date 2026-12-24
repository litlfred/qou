import QOU.Transcendental.Confinement.StabilityIndexPhase
import QOU.Transcendental.Confinement.OperatorPositiveTrace
import QOU.Confinement.PiPositiveTrace

/-!
# The analytic stability index for a sum of operator blocks

`analyticOnNhd_of_nondegenerate` is stated for any finite-dimensional normed star algebra with a
positive faithful trace. The confinement program has one block for each Wedderburn component: the
operators on a finite-dimensional real inner product space `V l`, with the adjoint as star. The
sum of the block traces is a positive faithful trace on the product (`isPositiveTrace_opTrace`,
`isPositiveTrace_piTrace`), so the result applies there. A choice of orthonormal bases turns each
block into a real matrix algebra with the transpose and the matrix trace; nothing here depends on
that choice.

Archimedean step: T3 `analyticOnNhd_of_nondegenerate_blocks`

-- Ref: [leitner2026] bean qou-t3cf
-/

namespace QOU.Confinement

/-- **The stability index of the block confinement program is analytic** on an open set of
parameters with non-degenerate, strictly complementary optimal pairs. -/
theorem analyticOnNhd_of_nondegenerate_blocks {Λ ι : Type} [Fintype Λ] [Fintype ι]
    {V : Λ → Type} [∀ l, NormedAddCommGroup (V l)] [∀ l, InnerProductSpace ℝ (V l)]
    [∀ l, FiniteDimensional ℝ (V l)]
    {A : ι → ℝ → ∀ l, V l →L[ℝ] V l} {m : ι → ℝ → ℝ} {C : ℝ → ∀ l, V l →L[ℝ] V l}
    {U : Set ℝ} (hU : IsOpen U) (hAs : ∀ i q, star (A i q) = A i q) (hCs : ∀ q, star (C q) = C q)
    (hA : ∀ i, AnalyticOnNhd ℝ (A i) U) (hm : ∀ i, AnalyticOnNhd ℝ (m i) U)
    (hC : AnalyticOnNhd ℝ C U)
    (hn : ∀ q ∈ U, ∃ (a b : ∀ l, V l →L[ℝ] V l) (y : ι → ℝ),
      IsOptimalPair (piTrace fun _ => opTrace) (A · q) (m · q) (C q) a y b ∧
      IsNondegenerate (piTrace fun _ => opTrace) (A · q) a b)
    {v : ℝ → ℝ} (hv : ∀ q ∈ U, IsSDPValue (piTrace fun _ => opTrace) (A · q) (m · q) (C q) (v q)) :
    AnalyticOnNhd ℝ v U :=
  analyticOnNhd_of_nondegenerate (isPositiveTrace_piTrace fun _ => isPositiveTrace_opTrace)
    hU hAs hCs hA hm hC hn hv

end QOU.Confinement
