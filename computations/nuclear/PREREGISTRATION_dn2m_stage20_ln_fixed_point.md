# Preregistration: dn2m stage 20, the LN pairing tables at their fixed point

Written 2026-12-25, before any stage-20 number was computed. Bean qou-11j1 (part: the numerical LN premises).

## Question

Production arm_4 and c1bP both compute the Lipkin–Nogami pairing correction by a fixed number of damped steps:
10 outer steps on the discrete window, 8 on the uniform Strutinsky ladder, a ±10-doublet window, and damping ½.
These counts are not physics. The LN equations define a fixed point (Δ, λ₂, λ₁) for given levels, G and particle
number. The question is whether the tables are at that fixed point, and whether the scores change when they are.

Already known (stage 19 witness, before this preregistration): c1bP's last outer step still moved Δ by up to
0.0685 Δ̄ (`ln_final_gap_residual_over_dbar_max_per_set`). So the c1bP tables are not at the fixed point everywhere.

## Arms (no new constant, no selection)

- **P10** (reference): the code as on main. It must reproduce the stage-19 witness numbers exactly.
- **FP**: the same equations, the same damping ½, the same start, iterated until the change in Δ and λ₂ is below
  10⁻¹² Δ̄ (binary64, c1bP) or 10⁻⁴⁰ Δ̄ (95 digits, arm_4), with a hard cap of 20 000 steps. A table entry that
  hits the cap is reported as non-converged, with its last two iterates; it is not dropped or replaced.
- **Window scan (diagnostic only)**: FP with the window ±mw for mw = 8, 10, 12, 14, 16. G is renormalised in the
  same window, as now. The spread is reported as a systematic. mw = 10 stays; no window is chosen by its score.

Applied to both arms: arm_4's spherical table (inline in the probe) and c1bP's deformed-level table
(`deformed_oscillator_dn2.pairing_corrections`, rebuilt at N_max 26 for the Thomas set).

## Scores (same sets as stage 19, amendment A1)

B 2548 median, Q_α 1051 median, Q_β⁻ 1009 two-mass median, and the Q_β⁻ median on the 452 domain transitions.
c1bP is used only where both nuclei have Z, N ≥ 49.

## Outcomes, fixed now

- (a) Every |FP − P10| median change ≤ 0.01 points: the step counts are harmless and can be replaced by the
  convergence test in code with no change to any number of record. A chore PR, no card.
- (b) Some change > 0.01 points: both are reported. Replacing the step counts in production changes numbers of
  record, so it goes to Carl on a card. The FP numbers are the solution of the stated equations; P10 is not.
- (c) Entries that do not converge: reported with their count and location. If any exist, LN's fixed point is not
  unique or not attracting there; this is a finding about the premise, not something to tune away.

The window spread is reported in every outcome. If it exceeds the FP change, it is the larger systematic and says so.
