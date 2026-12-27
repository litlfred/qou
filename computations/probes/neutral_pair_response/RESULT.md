# Trace count against measured polarizabilities: result (bean qou-zf5a), 2026-12-27

Scored against `PREREGISTRATION.md` in this directory, committed first (51d2b3194d). The bars were not moved. Measured values are used here only and enter no proof.

| Test | Prediction | Measured | Difference | Verdict |
|---|---|---|---|---|
| T1 `α` ethane / methane | 1.800 | 1.726 | +4.3 % | pass |
| T1 propane | 2.600 | 2.419 | +7.5 % | pass |
| T1 butane | 3.400 | 3.276 | +3.8 % | pass |
| T1 pentane | 4.200 | 4.036 | +4.1 % | pass |
| T1 hexane | 5.000 | 4.751 | +5.2 % | pass |
| T2 `C₆` ethane / methane | 3.240 | 2.947 | +10.0 % | pass, at the edge (9.95 %) |
| T2 propane | 6.760 | 5.927 | +14.1 % | **fail** |
| T2 butane | 11.560 | 9.785 | +18.1 % | **fail** |
| T3 `α` neon / methane | 1 | 0.156 | factor 6.4 | **fail** |
| T4 sign | attraction | attraction | the trace gives repulsion | **fail** |

**Reading.** T1 passes and T3 fails, so by the rule fixed beforehand T1 is not evidence for the rule. Longer alkanes have more electrons of the same kind, and any count of them comes out close.

**Sources.** `α` in Å³ from the NIST CCCBDB list of experimental polarizabilities (https://cccbdb.nist.gov/pollistx.asp): methane 2.448, ethane 4.226, propane 5.921, neon 0.381 (Olney et al., Chem. Phys. 223 (1997) 59); butane 8.020, pentane 9.879, hexane 11.630 (Gussoni et al., J. Mol. Struct. 447 (1998) 163). The last three come from another source than methane, so those ratios mix two sources. `C₆` in atomic units, derived from dipole oscillator strengths: 129.6, 381.9, 768.1, 1268.2 (reference column of Table 2 in arXiv:2002.08708). Both pages were read through a text extraction, not from the original papers.
