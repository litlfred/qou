# Results (2026-12-24)

| Coefficient | Value (MeV) | Production line (MeV) | How |
|---|---|---|---|
| volume | 15.378765178727 | 14.760050187723 | closed form in q |
| surface | 20.476217152973 | 15.926585899639 | finite sum of arcs, `surface_exact.py` |
| curvature | -4.340698464583 | none | finite sum over corners, `surface_exact.py` |

- **P1 holds.** `bulk_volume.py` reproduces the production coefficients on the production list, and the site
  energy with a full neighbourhood equals the closed form (asserted to 40 digits).
- **P2 holds.** The volume coefficients differ by 4 %.
- **Step 3.** The preregistration asked for a numerical surface limit. The exact sum replaces it. The windowed
  means of the ball counts agree with volume, surface and curvature up to a constant of 3 to 7 MeV, for radius
  windows from 3 to 14. The last window (12 to 15) is cut off by the largest ball and is not used.
- **Step 4** (double-precision diagnostic, bulk nuclei only): binding 0.545 to 1.45 %, alpha 17.9 to 26.7 %, beta
  from the binding difference unchanged at 12.0 %. As stated in advance, this decides nothing.
- **Added after the first run:** the curvature coefficient, which the preregistration does not mention.

Run: `python3 bulk_volume.py 15` (26 s), then `python3 surface_exact.py` (1 min).
