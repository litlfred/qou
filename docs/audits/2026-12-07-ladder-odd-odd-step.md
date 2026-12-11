# The Pauli ladder's odd-odd step: supported for A >= 10, too flat a scaling, and N = Z still under-staggered

**Date:** 2026-12-07 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/ladder_odd_odd_step/PREREGISTRATION.md) (own commit 0af69a7e440, before any statistic) · **Probe:** `ladder_odd_odd_step_probe.py` → `out.txt`, `ladder-odd-odd-step.witness.json` (mpmath 30 dps) · Scope (a); nothing wired; no Lean; AME2020 is the comparison side only. Owner card 2026-12-07 01:36Z, "Do all of these". Follows PR 12659.

## Literature
Diagonal four-point odd-odd staggering (Bohr and Mottelson vol. I, 2-92; Jensen, Hansen, Jonson 1984; Satula, Dobaczewski, Nazarewicz 1998; Friedman and Bertsch 2007). Empirical pairing scale about 12/sqrt(A) MeV, quoted, not used.

## Results (509 odd-odd nuclides with all four even-even diagonal neighbours; smallest A is 10)
| set | n | mean Delta_AME | mean Delta_E | miss E | miss LE | mean (Delta_LE - Delta_AME) |
|---|---|---|---|---|---|---|
| S1 A <= 40 | 48 | −2.49 | −0.63 | 2.92 | **2.51** | +0.80 |
| S2 all | 509 | −1.79 | +0.00 | 2.29 | **2.15** | +1.52 |
| S3 N = Z | 13 (¹⁰B to ⁵⁸Cu) | −1.85 | **+3.95** | 7.01 | **6.48** | +4.91 |

(MeV.) Slope of log|Delta_AME − Delta_E| against log A: **−0.165**; the ladder step's own slope: −1.002 (check: it is d/2 ∝ 1/A).

| prediction | result |
|---|---|
| P1 M(LE) < M(E) on A <= 40 | **held** (2.92 → 2.51) |
| P2 M(LE) < M(E) on all | **held** (2.29 → 2.15) |
| P3 slope in [−0.75, −0.25] | **failed** (−0.165: the staggering E leaves is flatter than A^(-1/2)) |
| P4 N = Z odd-odd over-penalised by LE | **failed** (under-penalised by +4.9 MeV: E has the wrong sign there, +3.95, and d/2 corrects only part) |

**Verdict (preregistered rule): step supported.** Where it can be tested (A >= 10), the ladder's odd-odd step moves every set toward the data. It is too small on average (LE still under-staggers by 0.8 MeV at A <= 40 and 1.5 MeV overall), and its 1/A fall is much steeper than the A^(-0.165) the data leave, so it cannot be right at both ends.

## What this means for the light band
The step is right in sign and helps from A = 10 up, so the regression of PR 12659 is not a wrong step: it is the step's 1/A scaling extrapolated to A = 2 and 3, where it reaches 23.3 and 11.7 MeV (10.5 and 1.4 times the binding). No odd-odd staggering test can reach A <= 3 (no four-neighbour set exists), so the A >= 4 domain of the Conditional row is a statement of where the ladder has been tested, not a fit. The N = Z sign error (+3.95 MeV in E) is a separate lead for the strong-volume thread: E binds odd-odd N = Z nuclides more than its even-even neighbours, the opposite of nature (no Wigner cusp of the right sign).
