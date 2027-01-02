# Preregistration: the smoothed constant term of the radial fill (target 5, step 5)

Issue #21591, PR #21598. Written and pushed before the probe runs. This is the backup option
from the step-4b card ("Smooth the closures"), started on the coordinator's relay of the
backup rule.

## Why

Step 4b showed that the A^0 (constant) term of the strong energy depends on the nuclear shape.
The production shape is the radial fill (`build_fcc_shell_ordering(340, layers=False)`, first
A sites). Its closures alone cannot fix the constant: a four-term fit over 12 closures leaves
50 MeV residuals. This step instead smooths over every filling.

## Rule (fixed before running)

- **Smoothing.** Evaluate the producer's six channel sums exactly at every integer A from 68
  to 340 (the producer's own heavy window), not only at closures. Fit each channel per nucleon
  by least squares with equal weights on the basis `1, −A^{-1/3}, A^{-2/3}, A^{-1}`, which is
  the same basis the step-1 probe uses. The A^{-1} coefficient times A is the constant term.
  There is no width parameter: the window is the producer's, and every filling counts once.
- **Arms** (no recoil at any A, as in L1; everything else is the producer's arm 2):
  - S1, primary: the four-term fit over every A in [68, 340].
  - S2, control: the three-term fit (no constant) over every A in [68, 340].
  - S3, control: the four-term fit over the 12 closures only.
- **Robustness, reported and never selected:** the S1 total constant with the window moved to
  [44, 340] and to [68, 300].

## Predictions

- P1: the S1 total constant term (uniform isospin, as in step 4b) is negative and between −12
  and 0 MeV.
- P2: S1 heavy band (A 151–270) mean |error| below 0.12 %.
- P3: S1 light band (A 2–16) no worse than L1 (8.29 %).
- P4: the S1 constant moves by less than 2 MeV under both window changes.
- P5: S1 all-nuclide mean below L1 (0.508 %).

AME2020 enters only at the comparison boundary. No parameter is fitted to it.
