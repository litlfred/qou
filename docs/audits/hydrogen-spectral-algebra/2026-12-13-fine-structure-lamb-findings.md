# Findings: fine structure and Lamb shift as the residue of the integer-square ladder

Date 2026-12-13. The preregistration is `2026-12-13-fine-structure-lamb-preregistration.md`: commit fbf9e3e4e, with amendment 1 in 45c84a47e, both committed before this run. Probe: `computations/probes/hydrogen_spectral_algebra/hydrogen_fine_structure_lamb_probe.py` (output in `.out.json`). Scope (a), empirical comparison only. Nothing here enters a proof.

## Results (64 NIST-labelled H I levels, n = 2..12, through the h terms)

Each residual is the ratio R = [E(nlj) - E(1S)] / [E(2P1/2) - E(1S)], measured over predicted, minus 1. No Rydberg constant enters.

| test | prediction | measured | verdict |
|---|---|---|---|
| integer ladder alone (earlier run, 2026-12-13-findings) | none | max 4.4e-6 | for reference |
| F1, Dirac plus recoil, corpus alpha | max < 1e-6 | max 8.18e-7 | held |
| F2, plus leading Lamb (A41, A40, A50) | max < 3e-9, improvement > 30x | max 4.29e-10, improvement 1905x | held |
| F3, corpus alpha (Form B) vs CODATA 2022 alpha | change < 1e-12 | 3.2e-15 | held |
| F4, Podles angular Dirac [abs(kappa)]_q at q0 | 2P3/2 misses by > 1e-3 | -3.59e-3 | held |
| F5 B_e, T2 1:2:3 (T2 is Cashion 1966 theory) | within 2% of 3 | R = 3.00827 | held; closer to the mass value 3.0056 than to 3 |
| F5 omega_e^2 | within 2% of 3 | R = 2.99964 | held; closer to 3 |
| F5 omega_e x_e | within 2% of 3 | R = 2.8905 (-3.6%) | failed |

## Reading
- So the spectral side does carry the algebra exactly, in layers. First the integer squares from the full twist. Then the Dirac angular eigenvalue kappa = -/+(j+1/2), which is undeformed. Then the radiative corrections, which are not algebraic. Each layer shrinks the residual by a large factor: 4.4e-6 to 8.2e-7 to 4.3e-10.
- The angular operator must be undeformed. That is the DLSSV-type Dirac, which is isospectral to the classical one. The Podles q-number [kappa]_q at the proton q0 is off by 3.6e-3 at 2P3/2, which is 3.5e5 times the F2 residual. This is scope (a): one construction, one q0.
- Alpha cannot be separated. The corpus Form B alpha and CODATA alpha differ by 3.6e-10 relative, and they move no ratio by more than 3e-15.
- The F2 residual left over, about +1.4e-10 for n >= 4, is roughly a common offset. That points at the denominator, through the 1S higher-order QED terms (A61, A60, two-loop, proton size), which the leading formula leaves out. Many NIST levels are themselves QED theory values with tiny quoted uncertainty, so the residual sits at 10 to 40 sigma for those levels. That is theory against theory, as the preregistration warned. For the measured-uncertainty levels (n = 5, 7, 9, 11, 12) the residual is under 1 sigma.
- The Lamb shift has no QOU counterpart in this probe. A41, A40 and A50 are textbook QED, and the corpus has no self-energy loop. PR 13809 reached the same conclusion for 1s. What QOU supplies is the integer square, and the undeformed kappa, which is consistent with the corpus DLSSV result.

## Errata (against amendment 1, stated not hidden)
- Amendment 1 said the l >= 3 Bethe logs take "the asymptotic form". The probe actually uses ln k0 = 0 for l >= 3, and bounds the effect instead: |ln k0| <= 0.01 moves a ratio by at most 6.9e-11, which is below the F2 maximum. For n >= 9 the S, P and D values are the n = 8 values. That bound is not computed in the probe and is about 1e-12.
- F5 omega_e x_e failed. The anharmonic constant from a v = 0..3 fit (Cashion) is not a clean BO 1/mu charge at the 1:2:3 level. In the earlier H2/HD/D2 zero-sum it held only to 7.9e-4 against a 3e-2 tolerance.

## Tritium data
- HT and DT have no NIST WebBook data. The T2 constants are BO theory. So the only measured-on-measured tritium test still possible is atomic T I lines, which have not been received.
