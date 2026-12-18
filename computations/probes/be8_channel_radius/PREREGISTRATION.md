# Preregistration: which channel radius does Gamma(8Be -> 2 alpha) need, and which derived radius is it? (2026-12-12)

Written before running. Comparison-boundary test only; no measured value enters any proof. Scope: diagnostic, nothing wired, nothing scored differently.

## Why
ACCURACY section 2 row 6 (Collisions, Fusion & Networks) quotes the collapsed single-sphere Gamma(8Be) at -0.89 dex (-87 %), while Table 3.7b carries a Conditional touching-dumbbell row at -3.39 % (-0.75 sigma). The probe `alpha_cluster_dumbbell_be8_and_halo_probe.py` evaluates the same Lane-Thomas R-matrix formula at four derived channel radii (2.344, 3.721, 4.241, 4.718 fm) in a 3D and a 1D Wigner-limit version. The table reports the single cell that lands near the measurement. Eight cells, one chosen: that is a selection unless a rule picks the radius before looking at Gamma.

## Literature first
Lane and Thomas 1958 (R-matrix; channel radius is a free matching radius, physical widths must be nearly radius-independent only if the reduced width is not fixed at the Wigner limit); Wigner limit gamma^2 = 3 hbar^2 / (2 mu R^2) (3D) used here. For 8Be the standard channel radius in the literature is of order 4 to 5 fm (Barker; comparison only, not an input).

## Predictions (stated before running)
P1. Gamma_3D(R) is monotone increasing in R over 2 to 6 fm, so the 1 sigma band [5.32, 5.82] eV corresponds to one interval of R, width under 0.3 fm.
P2. The 3D WS-sphere radius 3.721 fm lies in that band (reproduces the table's -3.39 % is inside 1 sigma only because sigma is 4.5 %).
P3. The 1D variant needs a larger radius than the 3D one (ratio 1D/3D radius between 1.05 and 1.20).
P4. Exactly two of the eight (radius, dimension) cells lie within 1 sigma, and they are not the same radius: a rule that picks the radius by structure alone (not by Gamma) cannot pick both.
Falsified by any miss as stated. Nothing is tuned: the four radii and the formulas are the probe's own.

## Rule to apply after the numbers (fixed now)
The radius that is a derived length of the same lattice the Coulomb/bond terms use is the one with an independent role: the alpha touching spacing d = (3/2) lambda_pi-bar for the packed-site Coulomb sum is 2.12 fm per alpha; two touching alphas give 2d = 4.24 fm, which is the K4 bond diameter cell. The Wigner-Seitz sphere cell (3.721 fm) is a volume-equivalent radius. This audit reports both and does not choose.
