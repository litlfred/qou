# Results: tree bond versus cycle-closing bond (2026-12-15)

Run once, after `PREREGISTRATION.md` was committed (ff171a959). Exact sympy over Q(q, z);
output in `probe.out.txt`. Command: `python3 -I probe.py`.

## H1 (tree bond, any attachment): passes

All 72 cases (6 × 6 basis pairs x, v of H_3, both crossing signs) give
tr(x · v⁻¹ g_3^{±1} v) = z · tr(x) (resp. (z − (q − q⁻¹)) · tr(x)) identically. The
letters L_1, L_2, L_3 that bond fresh strand 4 to old strand 1, 2 or 3 each give factor z
on all six x. So on the trace reading, a bond that adds a fresh nucleon has the same
factor whatever nucleon it lands on and whatever that nucleon's degree.
Lean: `QOU.Nuclear.BondShareTreeVsCycle.tr_bond_fresh` (any Markov trace, any n).

## H2 (cycle-closing bond): factor is not z

On the path x = g_1 g_2 (bonds 1–2, 2–3):

| closing letter | ratio − z |
|---|---|
| g_1 or g_2 | −(z − q)(qz + 1)/(qz) |
| g_1⁻¹ g_2 g_1 (= g_2 g_1 g_2⁻¹) | −(z − q)(qz + 1)(qz − q² + 1)/(q² z²) |
| double bond g_1 on g_1 | −(z − q)(qz + 1)/(qz) |

Every defect carries the factor (z − q)(z + q⁻¹), which vanishes only at the two degenerate
traces. At the corpus value z = q³/(q² + 1) the defect is (q⁴ + q² + 1)/(q³(q² + 1)) for g_1
and (q⁴ + q² + 1)/(q⁷(q² + 1)) for the conjugated letter, nonzero for every q > 0.
Lean: `tr_close_cycle`, `tr_double_bond`, `close_cycle_defect_ne_zero_corpus`.

## What this does and does not say

On the trace reading, "degree independence" is a theorem on forests and false on cycles.
The scored row's share is a classical budget weight, not a trace factor, so nothing here
decides s = 1/2 versus s = 1/4; that is the port-budget clash (`PortBudgetClash.lean`).

## Amendment 1 results: cycles of length k = 3, 4, 5 (`probe_cycles.out.txt`)

- P-D holds: the double bond D_k has ratio − z = −(z − q)(qz + 1)/(qz) for k = 3, 4, 5.
- P-C holds: every C_k defect is nonzero and divisible by (z − q)(qz + 1). The exact pattern is

      ratio − z = −(z − q)(z + q⁻¹)/z · (z̄/z)^(k−2),  z̄ = z − (q − q⁻¹),

  since (qz − q² + 1)/(qz) = z̄/z.
- Exploratory: at the corpus value, z̄/z = q⁻⁴ exactly, so each extra edge of the cycle
  multiplies the relative defect by q⁻⁴ (at the test point q = 2: 21/64, 21/1024, 21/16384,
  21/262144 for D and k = 3, 4, 5). For q > 1 it shrinks geometrically; for q < 1 it grows;
  at q = 1 it is constant.

Lean, for every cycle length on any Markov trace of a braided tower:
`QOU.Nuclear.BondShareCycleLength.tr_close_cycle_length`
(tr(P·C) − z·tr(P) = z̄^t (1 + hz − z²) for a cycle of length t + 2) and
`corpus_zinv_ratio` (q⁴ z̄ = z at (q² + 1)z = q³).

Bearing on the conjecture: the FCC network's shortest cycles are triangles (k = 3), whose
defect is the largest, so the geometric decay with length does not rescue bulk degree
independence. It does say which bonds break it most: the bonds in the smallest cycles.
