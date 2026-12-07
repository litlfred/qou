import QOU.Transcendental.MassTheory.MultiplicityNotExtensive.CardGeExpOfLinearLeLogCard

/-!
# `MultiplicityNotExtensive`, step 2 of 3: `hardyRamanujan_gives_sqrt_law`

Split from `QOU.Transcendental.MassTheory.MultiplicityNotExtensive` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MultiplicityNotExtensive.lean`.

Archimedean step: T3 hardyRamanujan_gives_sqrt_law
-/

namespace QOU.Mass.MultiplicityNotExtensive

open QOU.Mass.MultiplicityCountingBound

/-- **Hardy–Ramanujan gives the `√` law.** If the number of summands `m` of the
`A`-nucleon trace sum obeys `log m ≤ c·√A` — which the partition count `p(3A)`
does, with `c = π√2`, by Hardy–Ramanujan — then the multiplicity surplus obeys
the same bound, and hence (`sqrt_lt_linear_of_sq_lt`) is strictly below any
positive linear rate beyond an explicit threshold. -/
theorem hardyRamanujan_gives_sqrt_law {T M m c A : ℝ}
    (hT : 0 < T) (hM : 0 < M) (hm : 0 < m) (h : T ≤ m * M)
    (hHR : Real.log m ≤ c * Real.sqrt A) :
    multiplicitySurplus T M ≤ c * Real.sqrt A := by
  have hcard : multiplicitySurplus T M ≤ Real.log m := by
    have hlog : Real.log T ≤ Real.log (m * M) := Real.log_le_log hT h
    rw [Real.log_mul (ne_of_gt hm) (ne_of_gt hM)] at hlog
    unfold multiplicitySurplus
    linarith
  exact le_trans hcard hHR

end QOU.Mass.MultiplicityNotExtensive
