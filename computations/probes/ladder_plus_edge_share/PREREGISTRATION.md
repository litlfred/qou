# Preregistration: Pauli ladder on top of the triangle-count edge share (owner choice "Ladder plus edge share")

Written before any combined number is computed. Scope (a), mpmath only, nothing enters a proof, AME2020 is the comparison side only.
Follows PR 12238 (edge share N3 = z_D^(n_t/n_e), 6.11 -> 3.92 % mean |error|), PR 12273 (ladder lifts asymmetry curvature 0.28 -> 0.66),
PR 12110 (ladder alone on the base worsens weighted error), `computations/pauli_ladder_conditional.py` (ladder_shift, eps_F from the corpus radius law, no parameter).
Conjectures: conj:pauli-ladder-fermi-spacing (class FermiSpacing) and the edge-share class EdgeShareIsMarkovPowerOfCells; both compiled, no instances.

## Rows and columns
All 2542 AME2020 nuclides with A >= 2 and a measured binding (PR 12236 population), production strong part split into edge/cells, the shell term as in PR 12236,
Coulomb column: corpus `coulomb_energy_mev(Z, A)` at its default cell. Ladder correction exactly `ladder_shift(N, Z, eps_F)` of pauli_ladder_conditional.py, subtracted.

## Arms (declared now, 0 parameters, nothing else scored)
P  production (s = 1/2). L ladder alone on P. E edge share N3 alone. LE ladder on N3 (the combined arm).
Metrics: mean |error| % (PR 12236 metric), binding-weighted |dB|/B (sum|dB|/sum B, the levers-probe metric), by class: all, light A<=20, medium, heavy A>=60.

## Predictions
* Q1 L alone worsens the all-nuclei weighted error versus P (PR 12110 found 21.4 -> 25.1 % on A 5-60), because P under-binds.
* Q2 E alone over-binds (median signed +2.8 %), so the ladder, a subtraction, moves it toward zero: LE mean |error| below E's 3.917 % on all and on heavy A>=60.
* Q3 LE improves the asymmetry curvature fraction, but light nuclei (A<=20) get worse than E, because the ladder is 9 % over at A 16-40 and the light base is under-bound.
* Q4 LE beats both L and E on all-nuclei mean |error| AND weighted error. This is the wiring criterion (owner/coordinator): wire only if LE < min(L, E) on both metrics.
Scored held/failed in the audit; failures first.
