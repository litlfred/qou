# Preregistration: literature terms for the heavy over-binding (target 5, step 10)

Written and pushed before `heavy_second_term_literature_probe.py` is run on any data.

**Owner choice**, 2026-12-30 00:38Z, verbatim: "Search for a second heavy term".

## Literature first

The recoil-free wave-2 model L1 over-binds A ≥ 50 by about +5.4 to +6.1 MeV, falling to +3.5 MeV at
A 240–299. The over-binding is smaller at large neutron excess: +6.2 MeV at I < 0.12, +4.3 to +4.9 MeV at
I ≥ 0.22 (step 4 diagnostic). The A^0 terms already tested and excluded are listed under "Already
excluded" below.

The standard macroscopic expansions carry these further terms beyond volume, surface, Coulomb direct,
symmetry and pairing:

| term | source | shape (energy, + = repulsive) | sign of its effect on binding |
|---|---|---|---|
| E1 Coulomb exchange (Slater) | textbook uniform-sphere exchange; FRDM, Möller et al., ADNDT 59, 185 (1995), term c4 | `c1 Z/A^{1/3} − c4 Z^{4/3}/A^{1/3}`, measured against the model's `Z(Z−1)` direct term | attractive at heavy A (adds binding) |
| E2 congruence energy | Myers and Swiatecki, Nucl. Phys. A 612, 249 (1997) | `−10 exp(−4.2|I|)` MeV | attractive (adds binding) |
| E3 surface symmetry | droplet model (Myers–Swiatecki); FRDM | `+a_ss I² A^{2/3}` | repulsive, larger at large I |

**Coefficients.**
- **E1** is derived from the model's own radius: `r0 = (3/(4π√2))^{1/3} d`, with `d = (3/2) λ̄_π`, the producer's `r0_fcc`. Then `c1 = (3/5) α ħc / r0` and `c4 = (5/4)(3/(2π))^{2/3} c1`. These are classical formulas with no fitted number.
- **E2** keeps the published coefficients (10 MeV, 4.2). These are a fit in their source, so E2 is a diagnostic only and can never be adopted.
- **E3** has no derived coefficient in the corpus. For E3 only the needed coefficient is reported.

**Already excluded.**
- The Gaussian-curvature / Euler term: step 4b, which also excluded the shape-derived constant.
- The smoothed fill and the Wulff shape: steps 5 and 6.
- The harmonic zero-point energy: step 7.
- The centre-of-mass recoil on the ruled unit: step 9, at most 2.15 MeV.

## Method

On the L1 rows of the 2542-nucleus scoring set:

1. Add E1 and E2 at their stated coefficients and score the band medians (two arms).
2. **Diagnostic only, never an arm:** on A ≥ 50, find the single coefficient each shape (1, A^{-1/3},
   `Z^{4/3}A^{-1/3}`, `I²A^{2/3}`, `exp(−4.2|I|)`) would need by exact least squares. Report it beside the
   literature or derived value.
3. Measure the Pearson correlation of the A ≥ 150 residual with `Z^{4/3}A^{-1/3}`.

## Predictions

- **H1** E1 at its derived coefficient raises the A 151–270 median above L1's 0.390 (wrong sign).
- **H2** E2 at its literature coefficient raises the A 151–270 median above 0.390.
- **H3** No arm meets P4 (light ≤ 10 %, heavy ≤ 0.12 %, all ≤ 0.20 %).
- **H4** On A ≥ 150, the residual correlates negatively with `Z^{4/3}A^{-1/3}` (r < 0).
- **H5** The needed coefficient of `I²A^{2/3}` is positive (repulsive).

A failed prediction is reported as failed. Nothing is wired. A needed coefficient is a measurement of
the gap, not a model.

## Addendum, 2026-12-30: Coulomb premise check (owner choice "Check the Coulomb premise first")

Written before the re-run. The E1 reading rests on one premise: that the producer's projected Coulomb
coefficient `coul_c0` is the uniform-sphere direct `c1`. The re-run records `coul_c0` and the mean signed
residual per band, with and without E1.

- **H6** `|coul_c0 − c1| / c1 < 2 %`.
- **H7** With E1, the mean signed residual at A 151–270 exceeds +20 MeV.
