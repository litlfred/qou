# Composite beta- residual: no shell-closure locus (scope-(a) negative, 2026-12-05)

Bean `qou-jn4w` (shell), epic `qou-2tzh`. Diagnostic only: nothing fitted or wired, no ACCURACY number changes.
Preregistration (written before any number): `computations/probes/beta_residual_shell_locus/PREREGISTRATION.md`.
Probe and result: same directory. AME2020 is the comparison side only.

## Literature and corpus first
* Shell effects in mass differences sit at closures: Mayer/Jensen shell model; Duflo-Zuker 1995 and Myers-Swiatecki
  carry them as separate shell terms on top of smooth isospin terms.
* Corpus: `2026-12-05-beta-isospin-step-anatomy.md` leaves pairing as the main remainder; ACCURACY lists shell
  closures as open and the composite row (Pauli ladder + T=1 pairing) at median 42.9 %. No earlier audit tests
  whether what is left is localised at closures.

## Result (preregistered tests, 1009 beta- transitions, production + Pauli ladder + T=1 pair bonus)
| quantity | value |
|---|---|
| fraction of transitions with N or Z (parent or daughter) within 2 of 2, 8, 20, 28, 50, 82, 126 | 0.469 |
| share of sum r^2 on those transitions | 0.432 |
| **T1** (share >= 2 f, or >= 0.5 with f < 0.25) | **FAIL** |
| transitions whose daughter enters a closure | 109, mean r = +0.20 MeV, s.e. 0.25 |
| **T2** (mean r > 0 at > 3 s.e.) | **FAIL** |
| rms r / mean r | 3.13 MeV / -0.87 MeV |
| rms after removing (A band, parity) means (T3, record only) | 2.90 MeV |

## Reading (scope a)
The residual is not concentrated at shell closures: the near-closure transitions carry slightly less than their
share of the squared error. Band and parity means remove only 7 % of the rms, so the rest is scattered per
nuclide. Within this window (+-2 of a magic number is wide, so a narrower locus is not excluded), a shell term alone
is not the leading missing piece of the composite row. This constrains the combination "production + Pauli +
pairing"; it does not say shell structure is absent.

## What stays open
Per-nuclide scatter of about 3 MeV (deformation, local pairing, shell) and the mean offset -0.87 MeV. Next honest test:
narrow the window to exactly-magic daughters and split by even/odd, and check whether the scatter correlates with
the production binding's own residual in neighbouring isotopes.

## Addendum: charge-symmetrised strong term (coordination with PR 12045, qou-1pig)
Preregistered in `MIRROR_PREREGISTRATION.md`. Replacing the production strong term L by its mirror average
(parameter-free) in parent and daughter, on the n = 45 transitions where both mirrors are in the table (near
N = Z only; the mirror of a neutron-rich nuclide is beyond the proton drip line):

| | before | after |
|---|---|---|
| median relative Q error | 37.5 % | 106.7 % |
| rms residual (MeV) | 3.24 | 6.98 |

Mean shift +5.0 MeV, rms 5.8 MeV; corr(r, shift) = 0.18. **T1 FAIL, T2 FAIL (scope a).** The asymmetry of the
production strong term is large (about 6 MeV per step) and mirror-averaging it does not move the Q residual
toward AME, so the 12045 asymmetry cannot be the source of the 3 MeV scatter by this correction. Caveat: n = 45 near
N = Z only, so it says nothing about neutron-rich parents. The charge-symmetric placement rule remains the open derivation.
