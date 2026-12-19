# Result: zf2b ground levels, L, J and parity, Z = 1..36 (milestone qou-zfm0)

Preregistration: [`PREREGISTRATION_ground_terms_LJ_zf2b.md`](PREREGISTRATION_ground_terms_LJ_zf2b.md),
committed (86ddc10be9) before the script. Script: [`ground_terms_LJ_zf2b.py`](ground_terms_LJ_zf2b.py).
Witness: [`ground-terms-LJ-zf2b.witness.json`](ground-terms-LJ-zf2b.witness.json).
Target: the NIST ASD (SRD 78) ground levels already cited in `ground_multiplicity_zf2b.py`
(accessed 2026-12-19). No new data were fetched.

## Route and status

Route M+H1+H2+H3:

| Step | What it does | Status |
|---|---|---|
| M | Madelung fill order | Selected input |
| inner shells first | | Conditional on `conj:shell-filling-cost-separation` |
| H1 | largest S | Conditional on `conj:shell-filling-pairing-gap` |
| H2 | largest L among the largest-S terms | Selected input |
| H3 | J from the sign of zeta_LS | Conditional on H-zeta (zeta_nl > 0); the sign flip itself is derived |
| parity | (-1)^(sum l) | derived |

The terms of l^N come from exact enumeration of the Slater determinants. All
arithmetic is integer or Fraction.

## Numbers (scored, out of 36)

| Count | Value | Misses |
|---|---|---|
| L | **34/36** | Cr, Cu |
| J | **34/36** | Cr, Cu |
| parity | **36/36** | none |
| full level (2S+1, L, J, parity) | **34/36** | Cr (predicted 5D0, NIST 7S3), Cu (predicted 2D5/2, NIST 2S1/2) |

Both misses are the configuration misses of the M+H1 run: the Madelung route
predicts 3d4 4s2 and 3d9 4s2 where NIST has 3d5 4s and 3d10 4s. Given the
configuration, the level is right in every case.

Unscored diagnostic, with the NIST configuration as a measured input: 36/36 on
all four counts.

## The H3 sign

On the stretched determinant the computed ratio zeta_LS / zeta is exactly
+1/(2S) below half filling and -1/(2S) above it (for example C 1/2, O -1/2,
V 1/3, Co -1/3, Ti 1/2, Ni -1/2). This is the classical Landé result
(Condon and Shortley 1935, ch. 7; Cowan 1981, §11). It comes out of the
computation and was not put in. So, given zeta_nl > 0, the "inverted
multiplets past half filling" part of Hund's third rule is derived here. The
sign of zeta_nl is not derived in QOU.

## What this does and does not show

- What decides the count is the configuration. Given the configuration, H2 and H3
  reproduce every NIST level in this range.
- H2 is still a selected input.
- H-zeta is still a named hypothesis.
- A QOU derivation of either would close more of the zf2b row. Deriving the sign
  of the one-electron spin-orbit term from the corpus's Coulomb route is the
  smaller target of the two.

## Bean

qou-zf2b stays open. H2 has no QOU route; H-zeta is not derived; and the two
Phi_1 comparisons of `rem:shell-filling-rule-aufbau-hund` are untouched.
