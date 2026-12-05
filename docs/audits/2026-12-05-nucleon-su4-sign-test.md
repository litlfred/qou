# Sign of D against the N-14 ordering (comparison, not derivation) (2026-12-05)

Preregistration: `computations/probes/nucleon_su4_sign_test/PREREGISTRATION.md` (committed first).
Result of the two-line evaluation on the stored weights w0 = 0.0034676, w1 = 0.0079585:

| reading | T=0 weight | T=1 weight | lower N-14 state | agrees with observed (T=0 ground) |
|---|---|---|---|---|
| R-S (w1 = (S=1,T=0)) | 0.0079585 | 0.0034676 | T=0 | yes |
| R-T (w1 = T=1) | 0.0034676 | 0.0079585 | T=1 | no |

Magnitude 0.018985 MeV is identical in both. The ordering favours R-S, consistent with the arm-S Wigner probe, and
R-T reproduces the ferro T-max result of the isobar ground-state chain. This is selection against a measured ordering, so it is a
comparison, not a derivation: the channel assignment still needs a derivation (#11199). Nothing wired, no Lean.
