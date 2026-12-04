# Preregistration: which shape does the bulk strong deficit have? (beans qou-brng, qou-h1e0)

Written 2026-12-04 before the full run. Honest disclosure: six nuclides
(4He, 16O, 40Ca, 56Fe, 120Sn, 208Pb) were looked at first; the readings below
were written after that look and are tested on all AME2020 rows (A >= 2,
measured binding), corpus Coulomb `coulomb_energy_mev`, production strong part.
Diagnostic only. No coefficient enters production or a proof; AME values are
the comparison boundary.

Residual per nuclide: R = B_AME + E_C(corpus) - B_strong(production).

- **P1 (saturated edges).** The capped edge term per nucleon, e/A, varies by
  less than 3 % over A >= 16. Meaning: with the port cap min(1, 3/deg) the edge
  term is a pure volume term and carries no surface energy.
- **P2 (residual tracks raw contacts).** Over A >= 16, a one-coefficient fit
  R ~ w * E_raw (E_raw = number of nearest-neighbour FCC contacts, uncapped)
  has R^2 at least as high as R ~ w * A. Prediction: R^2(E_raw) > R^2(A), and
  w lies in 0.45 - 0.70 MeV per contact.
- **P3 (shape).** Over A >= 16, R/A fitted as m_V - m_S A^(-1/3) gives a
  positive surface coefficient m_S, i.e. the missing piece is volume-like with
  its own surface reduction, as an unsaturated (coordination-counting) term
  would be.
- **P4 (m1js bound).** A spectral-gap bound controls the decay of connected
  correlations (it makes the connected series converge and be extensive); it
  supplies no sign and no magnitude. So it cannot by itself supply w; any
  derived candidate for w must come from a weight per contact.

Falsifiers: P2 fails if R^2(A) >= R^2(E_raw) or w outside the band; P3 fails if
m_S <= 0.
