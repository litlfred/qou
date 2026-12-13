# Findings: isotope and multi-molecule checks (issue #13793)

Preregistration: `2026-12-12-isotope-multimolecule-preregistration.md` (committed first). Probe: `computations/probes/diatomic_isotope_multimolecule_probe.py`, output `2026-12-12-isotope-multimolecule-output.json`. Data: NIST WebBook X-state constants in `computations/data/nist-webbook-*` (hand-transcribed from garbled text layouts; Kratzer check passes to 1 percent for all rows, so no gross transcription error).

All results are scope (a). Nothing here derives r_e or k; nothing is wired into ACCURACY.

## Test I, isotope scaling from H2 (kinematic)
| quantity | HD err | D2 err |
|---|---|---|
| omega_e | -0.029 % | -0.070 % |
| B_e | -0.008 % | +0.021 % |
| r_e | +0.003 % | -0.011 % |
| alpha_e | +0.19 % | +0.49 % |
| omega_e x_e | -0.68 % | -1.79 % |
| D_e | +1.76 % | +3.36 % |
I1 held, I2 held. I3 held for HD and for alpha_e of D2, but D_e of D2 misses the 3 percent line by 0.36 points (anharmonic and adiabatic corrections). Read: the electrons-only frame (r_e and k independent of nuclear mass) is confirmed at the 0.1 percent level. This is textbook Born-Oppenheimer and says nothing about the corpus.

## Test II, ladders across molecules
q-rotor E_3/E_1 = 6.22044. Measured: H2 5.9535, HD 5.9657, D2 5.9775, N2 5.9998, CO 5.9998, HCl 5.9970. The q-rotor misses by +4.48, +4.27, +4.06, +3.68, +3.68, +3.73 percent. II1 held in substance (fails everywhere, same size). **Correction to the preregistration (erratum appended there):** II1 stated the measured ratio is within 0.01 percent of 6. That holds for N2 and CO only. H2, HD, D2 and HCl lie 0.05 to 0.8 percent below 6 from centrifugal stretching. The miss of the q-rotor is therefore 3.7 to 4.5 percent, not a flat 3.7. II2 held: omega_e x_e is positive in all six, so measured vibrational spacings shrink and the q-number ladder grows.

## Test III, force-constant frame across molecules
| molecule | rho = r_e/a0 | kappa (E_h/a0^2) | kappa / 0.04355 |
|---|---|---|---|
| H2 | 1.401 | 0.369 | 8.5 |
| HD | 1.401 | 0.370 | 8.5 |
| D2 | 1.401 | 0.370 | 8.5 |
| N2 | 2.074 | 1.474 | 33.8 |
| CO | 2.132 | 1.222 | 28.1 |
| HCl | 2.409 | 0.332 | 7.6 |
III1 held: the V(c) value kappa = 4 (ln q)^2 is 7.6 to 34 times too small everywhere (my guesses for N2, CO, HCl were 1.7, 1.8, 0.5; actual 1.47, 1.22, 0.33). III2 held: kappa spans a factor 4.4 and rho a factor 1.7 across the set, so a corpus rule needs a per-molecule input, which is a free choice per molecule. III3 held (Kratzer within 0.6 percent).

## Meaning
The only thing that works across the set is nuclear-mass scaling, which is not corpus content. The corpus ladders and the V(c) stiffness fail in every molecule, with H2 not an outlier. Open: whether a bond-order or electron-count rule in the corpus (strand count between nuclei) could supply kappa per molecule; none exists today. That would be a new preregistered question, not started.
