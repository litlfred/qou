# Findings: the n^-3 law of the Lamb splitting on the H I and D I lines

Date 2026-12-13. Preregistration: `2026-12-13-lamb-n3-preregistration.md`, committed as cc084dc13 before this run. Probe: `computations/probes/hydrogen_spectral_algebra/lamb_n3_probe.py`, output in `.out.json`. Scope (a). The probe uses no constants: L_n := E(nS1/2) - E(nP1/2), taken from the NIST labelled levels. The analytic (Lean) half of the preregistration is reported separately.

| test | prediction | measured | verdict |
|---|---|---|---|
| N1, H I, levels with sigma(L)/L < 1% (n = 2, 3, 4, 6, 8) | n^3 L_n within 5% of the mean | max deviation 0.55% (n^3 L_n from 0.28229 to 0.28477 cm^-1) | held |
| N2, H I, weighted slope of ln L_n vs ln n, n = 2..12 | in [-3.1, -2.9]; -2 and -4 excluded at 3 sigma | -2.9911 +/- 0.0002 (chi2/dof 1.56) | held |
| N3, D I, same as N1 (n = 2, 3, 4, 8) | within 5% | 0.65%; slope -2.9898 +/- 0.0011 | held |

## Reading
- The Lamb splitting follows n^-3 on the lines to better than 1% across n = 2..12, for both isotopes. The preregistered analytic claim gives that exponent from the QOU integer square, through Hellmann-Feynman and the cusp identity: |psi_nS(0)|^2 = (mu Z alpha)^3/(pi n^3).
- The slope is NOT exactly -3. It is -2.991, many sigma away. n^3 L_n rises by 0.9% from n = 2 to n = 8. That drift is the n-dependence of the Bethe logarithm (ln k0(2S) = 2.812 falling toward 2.730 at 8S, with the P-state values small), which sits inside the log bracket. The n^-3 prefactor does not account for it. As the Lamb thread (PR 13809) noted, this also means n^-3 alone cannot fix the 1S-2S combination. So: the prefactor is accounted for by the ladder; the log bracket, including its n-drift, is not.
- Many NIST values here are QED theory, so this is partly theory against theory, as stated in advance. The n = 2 and n = 3 values for H are experimental.
- D/H at n = 2 (observation only, not a test): L_2(D)/L_2(H) = 1.00135, against the reduced-mass cube 1.00082. The gap of 5.4e-4 is the size of the deuteron's charge radius.
