# Preregistration: the pp bond B_pp at A = 5 (and the cost of A = 6)

**Date:** 2026-12-15. **Work item:** `qou-gcmn` (EM-linking: the B_pp confound).
**Owner tap:** "Both, B_pp first" on the card "Which open binding item should I work next: the B_pp drift or the deuteron offset?", thread "Pinpoint outstanding decay, binding and mass errors", 2026-12-15 15:56Z.
**Committed before the first run at A = 5.** Nothing below is changed after the run; results go in a separate section added afterwards.

## What is measured

The same quantity as the merged probe `computations/probes/bpp_higher_a_sparse_probe.py` (#6336), with no change to the construction:

    B_pp(A) = E0 * [ S(A, 0, inter=False) - S(A, 0, inter=True) ] / (A - 1),
    S = sum_lambda y_lambda |Re chi^lambda(beta)|

on the pure-proton chain (Z = A, N = 0), evaluated by `computations/probes/bpp_higher_a_resumable_driver.py 5` (sparse Hoefsmit multiply, per-partition checkpoint). Same q₀ anchor as A = 2..4 (`q_parameter.Q_50_DIGIT_STR`, the proton pin; the muon pin agrees to 8 significant figures), so the new point is comparable with the old ones.

Known points (witness `computations/probes/bpp-higher-a-sparse.witness.json`): 2.128360946, 1.966342608, 1.851585614 MeV at A = 2, 3, 4.

## Gate (must pass, or the run is void)

G1. The driver's A = 2 value reproduces the committed `B_pp_strong_MeV = 2.12836094575708` to all recorded digits.
G2. The A = 3 and A = 4 values reproduce the witness to 9 significant figures.

## Hypotheses and how each is decided (decided before the run)

Let r(A) = B_pp(A)/B_pp(A−1); measured r(3) = 0.923877, r(4) = 0.941640.

- **H-dec (the decline continues):** B_pp(5) < B_pp(4). Refuted if B_pp(5) ≥ B_pp(4).
- **H-slow (the decline slows):** r(5) > r(4) = 0.941640. Refuted if r(5) ≤ r(4).
- **Local drift:** report δ(4→5) = −ln(B_pp(5)/B_pp(4)) / ln(5/4), next to the measured δ(3→4) = 0.20903. No claim is made about δ outside A = 4..5.

## What will not be done

- No fit and no extrapolation: the A = 3..39 κ series is not corrected with these points, and no functional form for B_pp(A) is chosen (the #6336 rule stands).
- No measured value enters any Lean statement. These numbers are compute output, scope (a).
- A = 6 is not run in this step. Its cost is estimated first from Σ dim_λ² × crossings. If the estimate is above 6 hours, A = 6 is reported as out of reach here and left for a machine that can hold the run.
