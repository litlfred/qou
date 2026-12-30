# Results: surface-shared pair term, shape test (bean qou-8d6i)

Preregistered in `PREREGISTRATION.md` (commit 0c8397a331) before the code.
Run: `PYTHONPATH=computations:tools/qou-substrate/python python3 computations/probes/surface_shared_pair_term/probe.py`.
Products are exact rationals; coefficients of variation are printed as floats.

| A | S (sites with < 12 contacts) | Ω | D_AME·S | D_AME·Ω | D_AME·A |
|---|---:|---:|---:|---:|---:|
| 10 | 10 | 12 | 67.7 | 81.3 | 67.7 |
| 14 | 14 | 12 | 78.5 | 67.3 | 78.5 |
| 18 | 18 | 24 | 90.1 | 120.2 | 90.1 |
| 22 | 20 | 24 | 86.1 | 103.4 | 94.8 |
| 26 | 23 | 24 | 92.8 | 96.8 | 104.9 |
| 30 | 26 | 24 | 74.0 | 68.3 | 85.4 |
| 34 | 30 | 24 | 86.0 | 68.8 | 97.5 |
| 38 | 34 | 24 | 111.7 | 78.8 | 124.8 |
| 42 | 38 | 40 | 121.1 | 127.5 | 133.9 |
| 46 | 41 | 40 | 152.8 | 149.1 | 171.5 |
| 50 | 43 | 40 | 107.3 | 99.8 | 124.8 |
| 54 | 46 | 40 | 125.8 | 109.4 | 147.7 |
| 58 | 48 | 40 | 104.8 | 87.3 | 126.6 |
| CV | | | 0.230 | 0.249 | 0.257 |
| A = 10 / A = 58 | | | 0.646 | 0.931 | 0.535 |

| Prediction | Result |
|---|---|
| S1: CV of D_AME·S ≤ 0.15 and below that of D_AME·A | **fails** (0.230; it is below 0.257, but above 0.15) |
| S2: end ratio of D_AME·S in [0.8, 1.25] | **fails** (0.646) |
| S3: open-shell share fails (CV > 0.15) | **holds** (0.249) |

Why S1 fails: production's cluster is almost all surface in this range. S = A up to A = 18,
and S/A only falls to 0.83 at A = 58. So the surface share is hardly different from the even
share over A, and it inherits the even share's too-steep fall.
