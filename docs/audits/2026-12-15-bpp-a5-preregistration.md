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

## Results (added after the run, 2026-12-15 16:45Z)

**Verdict: the run is void. Gate G1 fails, so H-dec and H-slow are not decided.**

Both runs used `bpp_higher_a_resumable_driver.py` on main at 8096fe7e, with the proton q₀ anchor and E0 = 4.1859813632944758969 MeV. The first was A = 5; it was killed by a worker restart and resumed from its checkpoint. The second was A = 2, 3, 4, for the gates.

| A | B_tot (MeV) | Per bond (MeV) | Committed witness, per bond |
|---|---|---|---|
| 2 | 0.642115075 | 0.642115075 | 2.128360946 |
| 3 | 0.651689259 | 0.325844629 | 1.966342608 |
| 4 | 0.505592034 | 0.168530678 | 1.851585614 |
| 5 | 0.354993194 | 0.088748298 | — |

- **G1 fails.** At A = 2 the driver gives 0.6421 MeV, against the committed 2.12836094575708. The driver's own anchor check prints "DRIFTED".
- **The merged probe drifts too.** `bpp_higher_a_sparse_probe.py 2`, unchanged, also gives 0.642115 MeV at A = 2. So the drift is upstream of both evaluators, not in the resumable driver.
- **The witness is stale.** `bpp-higher-a-sparse.witness.json` was computed on 2026-09-04, and the modules it imports have changed since then (`canonical_braid_crossings`, `wedderburn_jones_markov`, `q_parameter`). The repo history here is grafted, so the commit that moved the A = 2 value cannot be pinned down from this checkout.
- **G2 fails.** A = 3 and A = 4 do not reproduce the witness either.

Under the rule above, no hypothesis is decided and δ(4→5) is not reported as a result. The A = 5 value is recorded only so that a later run can be compared with it.

**A = 6 cost.** Two-row dims at n = 18 give Σ dim² = 49.3 times the A = 5 sum. Scaling crossings from 59 to about 71 and starting from the 18.7 min of A = 5, the estimate is about 18 h. That is above the 6 h limit, so A = 6 is out of reach here.

**Next step, not taken here.** Before any B_pp(A) trend is read, find which change moved B_pp(2) from 2.128 to 0.642 MeV. Then either restore the construction or re-baseline the witness. This changes the qou-gcmn evidence (the "13.0% decline" in the witness description), so it needs an owner decision.
