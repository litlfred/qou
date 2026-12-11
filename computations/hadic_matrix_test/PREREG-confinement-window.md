# Pre-registration: does the reading-2 confinement test locate q₀? (written 2026-11-29, before computing)

Route R8 for owner priority 1 ("get q₀ out of the calibration"). Reading-2 test, three
particles, exact arithmetic, as in `hadic_ladder.py`. For each state s the test is a finite
set of conditions "S_{s,λ}(q) is positive definite" plus scalar alone conditions, all
polynomial in q. So the pass set P(q) is piecewise constant in q, and it can only change at
real algebraic numbers (roots of det S_{s,λ}(q) or of the alone polynomials).

Definitions (fixed now, no target value used):
- W(s) = the maximal interval around q₀ on which state s keeps its verdict at q₀.
- W = ∩ W(s) over the 27 states that pass at q₀: the window on which every q₀-pass stays a pass.
- q₋ and q₊ are W's endpoints. The thresholds of the k ≥ 1 minimizer (3,3,3;2,2) are
  reported separately.

Predictions:
- P8a. q₀ is strictly inside W. q₀ passes with a positive exact margin on every block,
  so q₀ is not itself a threshold, and the test cannot by itself pin q₀ exactly.
- P8b (no prior; recorded so the result cannot be re-read after the fact). If W is wide
  (relative width ≳ 1e-3), the confinement test carries no information about q₀ at the
  precision of the calibration: a scope-(a) negative for this route. If W is narrow
  (≲ 1e-6), q₀ is nearly pinned by confinement, and the nearest endpoint becomes a
  calibration-free candidate. That candidate is still only a candidate until a rule says
  which endpoint, and why, without reference to CODATA.

Method: exact positive-definiteness by Sylvester leading minors over ℤ at rational q,
then bisection to relative width 1e-12. Comparison value: Q_50_DIGIT_STR (proton pin),
used only to place the window.

## Result (2026-11-29, recorded after the run)

Exact dyadic evaluation (PBITS 48), bisection to t0/2^40, all 27 states that pass at q0.
Output: `confinement_window.json`.

- **P8a holds.** q0 is strictly inside W.
- **Lower side.** No state fails on the scan down to t = 0.1·t0 (q ≈ 1.011). The lower edge of W was not located; it lies below q ≈ 1.011.
- **Upper side.** Every state has an upper threshold. The binding one is (6,6,6;2,2) at t ≈ 0.18640 (q ≈ 1.18640), which is t0·(1 + 0.695). The loosest is (0,0,0;2,2) at t ≈ 0.35435. The thresholds fall monotonically as the k_i grow.
- **P8b verdict: wide window, scope-(a) negative.** On its own, the reading-2 matrix test at these 27 states does not pin q0. It allows roughly q in (< 1.011, 1.186), a relative width of order 1. This says nothing about other ingredients in combination (see the AGENTS.md refutation-scope rule).
- Not checked here: whether states that fail at q0 begin to pass inside W, or whether the minimizer changes inside W.
- No experimental value was used. The comparison point q0 is the 50-digit pin, used only as the centre of the scan.
