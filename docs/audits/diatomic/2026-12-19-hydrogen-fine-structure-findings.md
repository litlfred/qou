# zf1b O1 findings: hydrogen np fine-structure splitting (scope a)

Preregistration: `2026-12-19-hydrogen-fine-structure-preregistration.md` (committed before the run). Probe: `computations/probes/hydrogen_fine_structure_probe.py`, output `hydrogen_fine_structure.out.json`.

- P1 pass: Dirac splitting is within 0.25 % of NIST for n = 2..6 (bar 0.5 %). At n = 2 it is 0.36504 against 0.36589 cm^-1.
- P2 pass: n^3 S_n spreads 0.16 % (NIST) and 0.0005 % (Dirac) over n = 3..9 (bar 2 %).
- Residual, recorded without a preregistered sign: NIST is larger than Dirac by about 0.23 % for n = 2..8, a constant factor. It is close to alpha/pi = 0.232 %, the size of the anomalous-magnetic-moment correction to the p-state splitting. This is a numerical coincidence noted here, not a test: QED is not modelled and no claim is made that it is the cause. Rows n = 9..12 are noisier because NIST quotes those levels to about 1e-5 cm^-1 (n = 12 agreeing to 3e-5 % is rounding luck, not signal).
- Scope: the Dirac level formula is imported standard theory. The QOU derivation of it, the first input the bean names, stays open and the bean stays open.
