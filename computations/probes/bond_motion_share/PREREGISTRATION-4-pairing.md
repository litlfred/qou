# Pairing when the bonds are net: preregistration 4 (2026-12-24)

Bean `qou-r6r0`; issue #18350. Diagnostic only. If a bond energy is net, the attraction between two neighbours is larger than the bond by the motion the
bond holds. At `N = Z` that is `3ε_F/5` per nucleon over 6 pairs, 3.50 MeV per pair. The two earlier calculations of `model_pairing_force/` are
repeated with the neighbour attraction raised by 3.50 MeV, from 5.23 to 8.74 MeV; the second neighbours stay at 1.26 MeV.

1. Pairing strength `λ/2` at A = 208. It is linear in the attraction, so it follows from the earlier rows without a run: about 0.50 MeV for protons and
   0.45 for neutrons, against production's 0.706. The cost of sharing a site is not in it.
2. The gap on the sites with sharing forbidden (`exclusion.py`), largest value on the Fermi surface, grid 64.

## Predictions

- **K1** With sharing forbidden, the pair that is alike in all directions still has no gap (below 0.01 MeV).
- **K2** The `T2g` gap grows from 0.27 to more than 1 MeV.

The numbers under 1 were worked out before this was written.
