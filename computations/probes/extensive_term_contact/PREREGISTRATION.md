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

## Addendum 2026-12-04 13:25Z (before running): reading W6

`prop:ckm-web-port-cap-and-mode-sum` item 1 states two vertex budgets: the
6-fundamental-port budget sum_j W_ij <= 6 and the 3-strand-pair rule cap(d) =
min(1, 3/d). Reading W6: an edge (bond) draws on the 6 fundamental ports,
cap_edge = min(1, 6/d), while faces, tetrahedra and hinges keep the 3-pair caps.
This is a reading of the proposition, not a derivation that bonds use single ports.

Predictions: (W6a) heavy band (A > 150) mean signed error within +-5 %; (W6b) the
light band (A <= 16) is no better than production (W6 raises caps only for deg 4-6);
(W6c) because cap_edge still saturates per nucleon for deg >= 6, the residual after
W6 keeps a positive surface coefficient (it cannot reproduce P3's surface term).
