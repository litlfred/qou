# Preregistration: the ⁶He → ⁶Li Q-value on the corpus cup–cap nucleus

**Date:** 2026-12-19. **Owner card** 14:12:22Z, option *"PR plus A=6 (6He to 6Li)"*. Same readout
as `../qvalue_cupcap_a3/` (preregistration and Amendment 1 there), taken to 18 strands. Probe
only; nothing wired; AME and CODATA values are comparison only.

## Construction (corpus pieces, none chosen here)

- Cup–cap bonds e = q − σ (ruling 2026-12-07); port rule P1; q-ILP ground state = cost-0 bonds.
- Bond graph: the two cubic graphs on six vertices, the prism and K₃,₃ (9 bonds, the P1 maximum;
  `strong_deficit_cluster_cycles` A2-T2). They tie on bond count, so **both are reported**.
- Tait routes and strand ports as in `strong_deficit_cluster_cycles/li6_cubic_graphs.py`;
  spin-½ network trace of `spin_network_trace.py` (convention D, two-row), mpmath, no float64.
- Port (route) average of each cell, `route_average.py`: lifts *none*, *positive*, *negative*.
  The route average is a Reading, not derived; all three are reported. At A = 4 and 6 the *none*
  lift gives a negative trace ratio (no real log), so a value is expected only from the two lifts.
- Relabelling average over all orders: primary q^{2ℓ}/[6]_{q²}! weight and uniform arm.
- Transport over and under (open orientation bit): both reported.
- ⁶He = ppnnnn, ⁶Li = pppnnn.

## Readout

Q_model = (m_n − m_p − m_e) + B_s(⁶Li) − B_s(⁶He) − [E_C(⁶Li) − E_C(⁶He)],
B_s = −E₀ ln(averaged τ ratio), Δm from `canonical_mass` (scored D1, Conditional). Both corpus
Coulomb bases (site sum; production q₀²) at A = 6, Z = 2, 3. Measured Q = 3.5051 MeV.

## Symmetry energy (coordinator note, PR 15710)

Unlike the A = 3 mirror pair, here |N − Z| = 2 → 0 (⁶He T = 1, ⁶Li ground state T = 0). A
symmetry term in (N − Z)²/A does **not** cancel. PR 15710 finds the strong readout is missing
most of the symmetry energy, so a large shortfall in Q is expected from that alone.

## Predictions (recorded before computing)

- **R1.** Bare cells read exactly 9 ln[2]_q on both graphs and both transports.
- **R2.** The *none* lift gives a negative ratio for at least one nuclide (no value).
- **R3.** Per-labelling spread of B_s is reported; the reported Q uses only the averages.
- **R4 (forecast).** |B_s(⁶Li) − B_s(⁶He)| < 1 MeV for every lift, graph, transport and arm (the
  bond network barely tells T = 0 from T = 1), so Q_model falls short of 3.505 MeV by more than
  1.5 MeV on both Coulomb bases. A scope-(a) statement about this readout, not a refutation.

No outcome is tuned. Failed forecasts are reported as found.
