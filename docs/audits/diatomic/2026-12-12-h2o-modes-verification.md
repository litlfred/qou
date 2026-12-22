# H2O fundamentals verified against NIST (issue #13793)

Source: `computations/data/nist-webbook-water/` (NIST WebBook Water, Shimanouchi 1972, supplied by the owner).

| mode | recalled in the probe | NIST gas-phase IR | NIST selected |
|---|---|---|---|
| nu1 | 3657.05 | 3656.65 | 3657 |
| nu2 | 1594.75 | 1594.59 | 1595 |
| nu3 | 3755.93 | 3755.79 | 3756 |

Recalled values were within 0.4 cm-1 (rating A, 0 to 1 cm-1 uncertainty): verified. The D2O values (2671.46, 1178.38, 2788.05) are NOT on this page and stay recalled and unverified until the Deuterium oxide page is supplied.

Re-run of `h2o_teller_redlich_probe.py` with the NIST gas-phase H2O row (D2O unchanged), unmodified geometry:

| | recalled | NIST row |
|---|---|---|
| observed A1 product ratio | 1.85263 | 1.85224 |
| A1 predicted vs observed | +2.31 % | +2.33 % |
| B2 ratio observed | 1.34715 | 1.34710 |
| B2 vs observed (107.19 / 104.5 deg) | +1.19 / +1.31 % | +1.20 / +1.31 % |

H1 to H4 conclusions unchanged; the angle-independence of the A1 ratio is unaffected. The probe file keeps its recalled H2O values so its committed output stays reproducible; this note is the verification.

## D2O added (2026-12-12)
NIST Deuterium oxide page (Mask=800, `computations/data/nist-webbook-water/`): nu1 2671.46, nu2 1178.33, nu3 2788.05 (gas IR). Recalled values in the probe: 2671.46, 1178.38, 2788.05. Only nu2 differs, by 0.05 cm-1. D2O is now verified. The Teller-Redlich conclusions are unchanged (nu2 shift of 0.004 percent).
