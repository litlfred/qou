# zf2a findings: hydrogen-like ionization energies, Z = 1..20

Probe: `computations/probes/hlike_ie_ladder_probe.py`, output `hlike_ie_ladder.out.json`. NIST data: `computations/data/nist-ground-levels/neutral-ground-levels.tsv` (rows with isoelectronic sequence H). Scope (a); nothing wired.

| Criterion | Result |
|---|---|
| P1: Dirac + reduced mass within 0.05 % for all Z = 1..20 | PASS, max error 0.0298 % (Z = 20) |
| P2: NR error > 0.1 % for all Z >= 10, ratio of errors Z=20/Z=10 in [3.6, 4.4] | PASS, NR error 0.122 % at Z = 10 and 0.506 % at Z = 20, ratio 4.13 |

Residual pattern (observed): the Dirac error is positive for Z >= 2 (prediction above NIST) and grows smoothly from 0.0008 % at Z = 2 to 0.030 % at Z = 20, roughly as Z^2. That sign and growth are the expected direction for the Lamb shift (it lowers binding), but I did not model the Lamb shift, so this attribution is a reading, not a result. The Z = 1 residual of -0.00015 % is below the integer-mass-number limit declared in the preregistration only in part and is not analysed further.
No formula was retuned after the data were read.
