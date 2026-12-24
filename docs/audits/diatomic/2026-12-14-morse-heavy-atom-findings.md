# Heavier atom sets the Morse width: held-out findings (scope a, negative)

Prereg 4af77aee6, amended dd4238b45 (rivals) and 7f97a3225 (deuterides), all pushed before any target value was read. Probe computations/probes/diatomic_morse_heavy_atom_probe.py; output 2026-12-14-morse-heavy-atom-output.json. Bean qou-zf3f. Nothing wired; no ACCURACY row.

Data: NIST WebBook Huber-Herzberg pages uploaded by the owner (litlfred/qou-private 197f99cbf), copied to computations/data/nist-webbook-{bromine-chloride,silylidyne,phosphinidene,mercapto-radical,germanium-monohydride,mercapto-d}/ with the X-row values hand-transcribed (recheck against the PDFs). SH, SD and GeH carry their w_e x_e in parentheses (uncertain).

Not scorable (no w_e x_e on the sheet, recorded before scoring): IBr (page has no diatomic-constants section), AsH, SeH, TeH, and the deuterides SiD, PD, GeD, AsD, SeD.

## Result (error in w_e x_e)
| molecule | set | NIST | g_obs = a a0 | heavy atom | q-mean | K0 mean | geometric |
|---|---|---|---|---|---|---|---|
| BrCl | primary | 1.843 | 0.861 | **-1.4%** | +3.7% | +3.9% | +3.8% |
| SiH | primary | 35.51 | 0.758 | +41.5% | +56.2% | +57.4% | +57.0% |
| PH | primary | 44.5 | 0.849 | **+12.5%** | +24.2% | +25.2% | +24.9% |
| SH | primary | (59.9) | 0.986 | -16.5% | **-7.8%** | **-7.1%** | **-7.3%** |
| GeH | primary | (37) | 0.782 | +19.7% | +38.2% | +40.8% | +39.9% |
| SD | secondary | (30.9) | 0.986 | -16.5% | -7.9% | -7.1% | -7.4% |

Pass at 15% (5 primary): every rule 2; at 30%: heavy atom 4, each mean 3.

## Predictions
- P1 (BrCl and IBr pass under the heavy-atom rule): BrCl passes (-1.4%); IBr not scorable.
- P2 (at least 5 of 7 hydrides pass; the means do worse on every hydride) FAILED: 4 hydrides scorable, 1 passes (PH); the means do better on SH.
- P3 (failing hydrides err positive) FAILED in part: SiH and GeH positive, SH negative.
- P4 (SD within 3 points of SH) held: -16.54 against -16.51%.

## Reading
- The period alone does not set a hydride's width. Within period 3 the measured width rises across the row: a a0 = 0.758 (SiH), 0.849 (PH), 0.927 (HCl), 0.986 (SH is out of order with HCl, but within its parenthesised uncertainty). Every rule here gives the same value to all four, so none can pass them all. The group (number of valence electrons, or the open-shell state: SiH 2Pi, PH 3Sigma-, SH 2Pi, HCl 1Sigma+) is a second variable, as the first-row p-block already showed.
- The halogen pairs remain the one clean family: Cl2, Br2, I2, ICl and now BrCl (held out, -1.4%) all fall within 7% under q^{-1/2} per period with the heavier atom, or within 7% under any mean.
- The isotope check works: SD and SH agree to 0.03 points, so the 1/mu scaling of w_e x_e at fixed a holds, independent of what sets a.
- The heavy-atom rule does better than any mean on 4 of 5 primary molecules, and fails SH where the means pass. Neither is supported as a general rule; both are scope (a) readings on closed-shell halogen bonds only.
- Not derived: q^{-1/2} per period (picked by eye), the first-row excess, the alkali deficit, and now the group dependence.
- Measured values enter only as scored targets; nothing here enters a proof.
