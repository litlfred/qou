import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.TendstoScLowerSlack

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 10 of 12: `borromean_term_sc_squeeze`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T3 borromean_term_sc_squeeze
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-! ## §4. Short Volume-Conjecture Corollaries for $4_1$ and $\mathcal{B}_3$ via `scLinearComb_squeeze` -/

/-- **Single-Line Multi-Window Squeeze for $\mathcal{B}_3$ (`[(+8, l), (-2, N - 1), (-2, 2l + 1 - N)]`):**
Applies the **exact same** `scLinearComb_squeeze` theorem to `borromeanWeights N l`, replacing
`12 * masterErr N` with `8 * scUpperSlack N + 4 * scLowerSlack N` above and
`8 * scLowerSlack N + 4 * scUpperSlack N` below! -/
theorem borromean_term_sc_squeeze {N l : ℕ} (hN : 6 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hl : l ≤ N - 1) :
    -(8 * scLowerSlack N + 4 * scUpperSlack N) ≤
        (π / N) * Real.log (borromeanTerm N l) -
          scPrimitiveComb scPrimitive (π / N) (borromeanWeights N l) ∧
      (π / N) * Real.log (borromeanTerm N l) -
          scPrimitiveComb scPrimitive (π / N) (borromeanWeights N l) ≤
        8 * scUpperSlack N + 4 * scLowerSlack N := by
  have hsq := scLinearComb_squeeze scPrimitive scHalfLogChord (π / N)
    (scLowerSlack N) (scUpperSlack N) (borromeanWeights N l) fun p hp => by
      simp only [borromeanWeights, List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl
      · exact sc_prefixSum_bounds_all_k hN hl
      · exact sc_prefixSum_bounds_all_k hN le_rfl
      · exact sc_prefixSum_bounds_all_k hN (by omega)
  rw [scDiscreteComb_borromean, scAsymLowerErr_borromean, scAsymUpperErr_borromean] at hsq
  have hlog : (π / N) * Real.log (borromeanTerm N l) =
      8 * ((π / N) * prefixGridSum scHalfLogChord (π / N) l) -
        2 * ((π / N) * prefixGridSum scHalfLogChord (π / N) (N - 1)) -
        2 * ((π / N) * prefixGridSum scHalfLogChord (π / N) (2 * l + 1 - N)) := by
    rw [log_borromeanTerm (by omega) hsurv (by omega) hl]
    unfold prefixGridSum scHalfLogChord
    ring
  rw [hlog]
  exact hsq

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
