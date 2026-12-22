/-
  Robbins' `1/(12n)` refinement of Stirling — bean `qou-mlgp` (A), gap 2.

  THE GAP, IN MATHLIB'S OWN WORDS.  `Mathlib/Analysis/SpecialFunctions/Stirling.lean`
  proves `Stirling.le_log_factorial_stirling`,

      n·log n − n + ½log n + ½log(2π)  ≤  log n!

  and its docstring says: *"Sharper bounds due to Robbins are available, but are
  not yet formalised. These would add lower order terms (beginning with
  `(12 * n)⁻¹`) to the left hand side."*  This file supplies the matching UPPER
  bound with exactly that term:

      log n!  ≤  n·log n − n + ½log n + ½log(2π) + 1/(12n).

  WHY THIS CORPUS WANTS IT.  `QOU/Knot/KashaevEndpointSplit.lean` reduces the
  `j = 0` endpoint of `qou-mlgp` (A) to Stirling by the exact split
  `∑_{j≤k} log(2 sin(jπ/N)) = k·log(2π/N) + log(k!) + ∑_{j≤k} logSinc(jπ/N)`.
  Reassembling, the `+1/(12k)` of Stirling cancels identically against the
  `−(h/12)·(1/θ)` coming from `logSinc′ = cot x − 1/x`, and what survives is
  exactly the measured `−(π/12N)·cot θ`.  The two halves are individually
  `O(1/N)` and only cancel together, so the refinement genuinely needs this
  term — Mathlib's `√π ≤ stirlingSeq n` bounds the same quantity only by `0`,
  which leaves an `O(1/N)` hole precisely where the answer lives.

  WHY IT COMES OUT EXACTLY.  Mathlib already proves the series
  (`log_stirlingSeq_diff_hasSum`)

      log σ(n) − log σ(n+1) = ∑_{k≥0} (1/(2k+3))·x^{k+1},   x = 1/(2n+1)²

  where `σ = stirlingSeq`.  Its existing consequence
  `log_stirlingSeq_diff_le_geo_sum` bounds every coefficient by `1`.  But the
  series starts at `k = 0` with coefficient `1/3`, so every coefficient is `≤ 1/3`,
  and

      ⅓·x/(1−x) = ⅓·1/((2n+1)²−1) = 1/(12n(n+1)) = 1/(12n) − 1/(12(n+1))

  with NO slack whatsoever — the telescoping bound Robbins needs is an equality,
  not an estimate.  Summing from `n` to `∞` against
  `tendsto_stirlingSeq_sqrt_pi` gives `log σ(n) − log √π ≤ 1/(12n)`.

  NOT A DUPLICATE of `QOU/Mathlib/StirlingUpperBound.lean` (bean `el8w`), which
  proves the CRUDE `n! ≤ e·√n·(n/e)ⁿ` by monotonicity from `stirlingSeq 1`.
  That is enough for the Watson-uniqueness optimisation it was built for and is
  left in place; this file is the sharp version, with the right constant
  `√(2π)` and the `e^{1/(12n)}` factor.

  BOTH SIDES ARE HERE.  The matching lower refinement
  `1/(12n+1) ≤ log σ(n) − log √π` is proved below too, and needs no series
  estimate at all: the terms are nonnegative, so the sum dominates its FIRST
  term `⅓·x`, and that alone already beats the telescoping gap — the margin is
  exactly `24m+1`, tight at `m = 0` where the two sides differ by `1`.
  Mathlib's `sqrt_pi_le_stirlingSeq` gives only the weaker `0 ≤ ·`.

  Together the two bounds pin `log n!` to within
  `1/(12n) − 1/(12n+1) = 1/(12n(12n+1)) = O(1/n²)`, which is what `qou-mlgp` (A)
  needs: the `−(π/12N)cot θ` refinement requires the `1/(12k)` term to `o(1/N)`
  accuracy, and either bound alone would leave an `O(1/N)` hole.

  -- Ref: [leitner2026] QOU/Knot/KashaevEndpointSplit.lean   (what consumes this)
  -- Ref: [leitner2026] QOU/Mathlib/StirlingUpperBound.lean  (the crude cousin)
  -- Ref: [leitner2026] computations/probes/kashaev_endpoint_split_probe.py

Archimedean step: T2 log_factorial_le_stirling_robbins (Robbins bound for log n!).
-/
import QOU.Transcendental.MathlibExt.StirlingRobbins.LeLogFactorialStirlingRobbins
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!

This file is split into a chain under `StirlingRobbins/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
