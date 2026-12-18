# Bound weight W beyond channel-only, and the GS absorption count: findings (issue 13867, PR 13868)

Scope (a), in-sample, nothing wired. Algebra plus one number; no probe file needed, no measured value in any proof. Sibling construction reviewed, not duplicated: PR 13879, `QOU/FluidDynamics/HeckeGibbsVolumeFactor.lean` (two-channel Hecke trace W k = a q^k + b (-q^-1)^k; a single positive channel with q > 1 has no zero-pressure bound state; class `TwoChannelGibbsFactor`, no instance).

## Two-channel W with the corpus Markov weights
Identify V = q^k on even k, so the channels are V and V^-1: W = a V + b V^-1. With B = (n+1) W + V W' (the root condition of the bound-knot gas law),
B = (n+2) a V + n b V^-1, with root V^2 = -n b / ((n+2) a). A root needs b/a < 0.
The corpus vertex-mode weights (pair-determines-dispersion-lit: [2] E(s^m) = (z + q^-1) q^m + (q - z)(-q^-1)^m) at the convention-D Markov value z_D = q^3/(q^2+1) = 0.612688 (q = 1.10997858275) give a = 1.513606, b = 0.497291, b/a = +0.3285 > 0. Both channel weights are positive, so there is no zero-pressure state: the in-sample Hecke weights give no bound state at any strand number n. This agrees with the sibling's single-channel result and extends it: a bound state needs a negative antisymmetric weight, and z in (-q^-1, q) never supplies one. Negative for W from the Markov weights; the open item is a weight a, b of opposite sign for a real strand network, which the sibling lists as unconstructed.

## Per-molecule GS absorption count
The InChI-to-braid map (PR 13822) depends only on bond order for diatomics, so it cannot separate molecules of equal order (HCl, HBr, HI), and the earlier bond-order tests (0.9 to 1.0 single, 3.3 to 4.0 triple force constants; N2 vs CO differ 21 percent at equal order) already showed order does not set length. A count per molecule beyond crossing number needs a word per molecule that the map does not provide, so the test is not runnable in-sample. Not run, reason stated, no negative claimed beyond that.
