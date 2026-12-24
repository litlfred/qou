# Preregistration: noble-gas ionization peaks (bean qou-zf2c)

Committed 2026-12-19 before any comparison value was read into a script. Milestone qou-zfm0.

## Route

rem:noble-gas-ionization-affinity: removing an electron from a closed sub-link costs more than from an incomplete one,
so IE peaks at closed shells. **Status: Selected** (a remark; the qualitative claim is not a proved statement, which is
what the bean's done-when asks for). This run is the ordinal comparison only; it does not close the bean.

## Observables (neutral atoms, first ionization energy)

- O1 (local maximum): IE(Z) > IE(Z-1) and IE(Z) > IE(Z+1) for Z = 2, 10, 18, 36, 54, 86 (for Z = 2, only IE(2) > IE(1)
  and IE(2) > IE(3)).
- O2 (period maximum): within each period (Z = 1-2, 3-10, 11-18, 19-36, 37-54, 55-86) the largest IE is at the noble gas.
- O3 (control, stated now): the remark also implies no other closed shell (e.g. Zn, Cd, Hg with full d shells) is a
  period maximum. Reported, not scored.

## Comparison target

NIST ASD ionization energies, https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Fr&units=1&format=1 , neutral rows.
Cited, comparison only.

## Pass tests (fixed now)

O1: all six local maxima. O2: all six period maxima.
