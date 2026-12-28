# Preregistration: is the reading-3 q-ILP cost discretely convex (L♮)?

Committed before `probe.py` runs. Thread: Wick-step pressure / inward lightning walk
(issue #21165, PR #21166, bean qou-qilp). Mathematics only; model units.

## Question
The inward ring walk is exact for the continuous action (probe `wick_ring_relaxation`).
Whether a *local* descent on the integer q-ILP ends at the optimum is governed by
discrete convexity (Murota, *Discrete Convex Analysis*, 2003, Thm 7.14: for an
L♮-convex function a point is a global minimiser iff no ±(0/1-vector) step improves it).
L♮-convexity is equivalent to discrete midpoint convexity:
f(p) + f(q) ≥ f(⌈(p+q)/2⌉) + f(⌊(p+q)/2⌋) for all p, q in the domain
(Murota 2003, Thm 7.7; Favati–Tardella 1990).

## Object
States, feasibility and cost exactly as `computations/probes/q_ilp/q_ilp_partition_probe.py`
(`build()`): s = (k0,k1,k2,m0,m1) ∈ {1..6}³ × {1..3}², cost = 2Σk + 4Σm, feasible = every
block character and Chebyshev row ≥ 0 at Q0 (exact fmpq / arb at prec 300). f = cost on
feasible states, +∞ elsewhere. 1944 states, 40 feasible, optimum 30 (recorded there).

## Checks (exact integers, no float)
- C1. The cost is linear, so midpoint convexity can only fail through the domain.
  Count pairs (p,q) of feasible states for which ⌈(p+q)/2⌉ or ⌊(p+q)/2⌋ is infeasible.
- C2. Local optimality test: list feasible states with no improving step s ± χ_S
  (S ⊆ coordinates, all signs equal), and compare with the true optima.
- C3. Same as C2 with single-coordinate ±1 steps only (the plain coordinate walk).

## Predictions
- P1. C1 finds at least one violating pair (the feasible set is not L♮-convex), because
  the power ladder V^{3m} already has a gap (audit 2026-12-15).
- P2. C2 finds a local optimum that is not global.
- P3. C3 finds strictly more such false local optima than C2.

## What each outcome means
- P1 false (no violations): the cost is L♮-convex on this set, and the steepest-descent
  walk is exact here (Murota Thm 7.14). Gap 1 closes on this set only.
- P1 true: convexity is not what makes the walk land on the optimum; the walk must be
  read as exact elimination (min-plus dynamic programming), not as local descent.

## Addendum A (2026-12-28, committed before `avenues.py` runs): why the neighbour walk fails

Owner: "explore avenues for failure: constraints, braid words, scales, ?". Same states, rows and
cost. Each constraint row of a state is one of 5 block characters (H₉ two-row blocks) or one of
3 Chebyshev rows (`cheb2(k_i)`, one per strand block). Exact as before.

- S. **Scale.** Walk with k-steps of size s ∈ {1, 2, 3} and m-steps of size 1 (single coordinate,
  and all-equal-sign subsets). Prediction S1: s = 3 has no false local minimum; s = 1, 2 do.
- C. **Constraints.** Feasible sets under (i) block rows only, (ii) Chebyshev rows only.
  Prediction C1: the Chebyshev rows alone already force every k_i ∈ 3ℤ (pure braid on each block,
  `RibbonFlipStokes.ruleQ_pure_iff`); the block rows alone do not.
- P. **Pure-braid lattice.** Prediction P1: on the sublattice k ∈ 3ℤ³ with unit m-steps, every
  local minimum is global, although the m-part is still not midpoint convex
  ((1,2),(2,1) → floor (1,1) infeasible).
- W. **Braid words.** Not tested here: another word changes the state space and the rows; recorded
  as open.

If S1 and P1 hold, the failure is a scale mismatch (unit steps against a period-3 lattice), not a
defect of the cost or the constraints, and the right move is the pure-braid step V^{±3}.
