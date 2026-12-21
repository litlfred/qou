# Preregistration addendum: zf1b O2, Balmer Einstein-A ratio (milestone qou-zfm0)

Written 2026-12-19, before the NIST A values are read. This adds a route to
observable O2 of the zf1b row in `PREREGISTRATION_blocked_zfm0.md`. The bar
stays as that row set it: within 5 %. O1 (fine structure) stays blocked.

## What unblocked it

The zf1b row named the missing input as "dipole matrix elements of the
Coulomb states". PR 15815 (thread on bond lengths, bean qou-zf5a) adds an
exact rational dipole table for hydrogen. It is preregistered there and
scores the shell oscillator strengths against NIST. The A ratio needs only
that table and the 1/n^2 ladder already used in zf2a.

## Observable

O2 = A(3 -> 2) / A(4 -> 2), with each A summed over all fine-structure
components of the shell transition (H-alpha over H-beta). The ratio is
dimensionless: the time unit cancels.

Prediction, with absorption shell oscillator strengths f(2 -> n'),
statistical weights g_n = 2 n^2 and frequencies nu proportional to
1/4 - 1/n'^2:

    O2 = (nu_32 / nu_42)^2 * (g_4 / g_3) * f(2 -> 3) / f(2 -> 4)

All factors are exact rationals.

## Route (one route only)

Route D: the Coulomb dipole table (radial integrals of the hydrogen states
in closed form, as in PR 15815's
`computations/probes/hydrogen_oscillator_strengths_predict.py`), recomputed
independently here in exact `Fraction` arithmetic, with the Rydberg ladder
of `prop:rydberg-scale-balance`. **Status: Selected**, the same as zf2a: it
uses the Coulomb states and the dipole coupling as inputs. Infinite nuclear
mass, nonrelativistic. No fitted parameter.

## Dataset and pass test

NIST ASD (SRD 78) Lines form, spectrum H I, the summed rows for the
transitions 2-3 and 2-4 (column Aki), as NIST lists them, accessed
2026-12-19. Only these two numbers are kept in the script. The test passes
if |O2(pred) / O2(NIST) - 1| <= 5 %. The relative error is reported in full.
