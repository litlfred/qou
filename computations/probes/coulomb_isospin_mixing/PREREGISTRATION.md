# Preregistration: second-order isospin mixing from the site-dependent Coulomb potential

Date 2026-12-05, pushed before any code. Follows PR 12131 / issue 12125 (item 3 there). Nothing wired. Exact/mpmath only. AME2020 comparison only.

## Literature first
Isospin mixing: Bohr-Mottelson vol. 1 (isovector Coulomb mixes T, T±1, T±2); Auerbach, Rev. Mod. Phys. 55 (1983) 1 and Phys. Rep. 98 (1983) 273;
Warner-Bertsch-Hecht; Towner-Hardy (isospin-mixing corrections). Standard result: second-order shift `-<O^2>/Delta`, `O` the part of the isovector Coulomb field that varies
across the nucleus, `Delta` the T-gap (isobaric analogue / symmetry energy).
Corpus: first-order ranks 0,1,2 exact (`2026-11-27-coulomb-isospin-channel.md`); two-coupling SU(4) class (`2026-12-05-nucleon-su4-two-coupling.md`):
`mu/kappa = -0.786` scale free, splitting `g(w10-w01) = 0.018985 MeV` at `g = E0` (122x short against the N-14 gap), class has no instance, scale not derived.

## Model (fixed now)
FCC ball sites, d = 3/2 lambda_pi (D2), point charges, alpha from Form-B at the proton pin (as PR 12131). Isovector one-body field on site i from the other sites:
`U_i = (1/2) sum_{j != i} V_ij`, `dU_i = U_i - mean(U)`. `O = sum_i dU_i t3_i` is the part that mixes T (the mean part is the diagonal rank-1 term already derived).
Site-localised isospin ensemble: `<O^2> = (1/4) sum_i dU_i^2` (exact for uncorrelated `<t3_i t3_j> = delta_ij/4`; an upper bound in the T = 0 state by Cauchy-Schwarz is not claimed).
Second-order shift of one member: `E2 = -<O^2>/Delta`. Mirror shift is the difference between members; to leading order `E2` is Z-independent, so the mirror
effect needs the T_z dependence of `<O^2>` (proton fraction p = Z/A): `<t3_i t3_j>` for fixed Z gives `(1/4)(1-(1-2p)^2)` per site.

## Trials (3 primary, no parameter tuned)
* M1: A = 3 and A = 11..39 numerators `N_A = <O^2>` (MeV^2) for the 8 mirror pairs.
* M2: with `Delta` the single corpus value 0.018985 MeV (the only corpus gap scale; no other `Delta` is tried), the dimensionless mixing `N_A/Delta^2` (perturbation theory
  valid only if `<< 1`) and `E2` for each pair, as a fraction of the AME mirror split.
* M3: the `Delta` each pair would NEED to explain its production/site-sum residual (reported as a comparison-only inverse, not an input; no selection).

## Pre-stated expectations
* E1: `N_A/Delta^2 >> 1` for the corpus Delta at every A (the corpus T-gap is 122x short of the physical one, so perturbation theory does not apply with it): scope-(a) negative, mixing cannot be evaluated on corpus dynamics without the open scale.
* E2: the needed `Delta` at A = 3 is of order 1 MeV or more and is not in the corpus: so the mixing amplitude is not derivable without a new parameter (the open scale `g`).

## Scope
Scope-(a): says what the stated model and corpus gap scale give. Structural (b) exclusion is not claimed.
