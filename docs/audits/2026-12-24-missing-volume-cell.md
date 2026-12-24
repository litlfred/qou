# Which cell could supply the missing volume energy

**Date:** 2026-12-24. **Scope:** exploration. Nothing is wired and no predicted value changes.
Probe: `computations/probes/missing_volume_cell/` (preregistered before its first run; 3 of 3 predictions held).

## The deficit

With the exact volume, surface and curvature energies (PR 18666) and the Coulomb energy at one radius, the bulk
nuclei from A = 17 to 270 are underbound by a constant 0.32 to 0.36 MeV per nucleon, with no visible surface part.
The alpha particle, as a bare tetrahedron with the exact pair Coulomb energy, is 26.65 MeV against 28.30 MeV: it
lacks 0.41 MeV per nucleon. Both figures are a diagnosis read off the data, not values.

## The test

If one kind of cell with one weight supplied both, the weight would be the same in the bulk and in the alpha
particle. In the bulk each edge has share 1/[2] and every cell above an edge is capped at 1/4. In the alpha particle
every site has three neighbours, so every share and cap is 1.

| Cell | Count per nucleon, bulk | Count per nucleon, alpha | Weight needed, bulk (MeV) | Weight needed, alpha (MeV) | Alpha over bulk |
|---|---|---|---|---|---|
| Site | 1 | 1 | 0.320 to 0.360 | 0.412 | 1.21 |
| Edge | 6 (share 1/[2]) | 3/2 | 0.107 to 0.121 | 0.275 | 2.41 |
| Triangle | 8 (cap 1/4) | 1 | 0.160 to 0.180 | 0.412 | 2.43 |
| Tetrahedron | 2 (cap 1/4) | 1/4 | 0.640 to 0.720 | 1.650 | 2.43 |
| Hinge | 6 (cap 1/4) | 0 | 0.213 to 0.240 | absent | |
| Octahedron | 1 (cap 1/4) | 0 | 1.280 to 1.440 | absent | |
| Second neighbour | 3 | 0 | 0.107 to 0.120 | absent | |

## What it shows

- Hinges, octahedra and second neighbours are absent from the alpha particle, so none of them can supply both
  deficits.
- Every cell that the alpha particle has, edge, triangle and tetrahedron, needs about 2.4 times its bulk weight there.
  The reason is the same for all three: the bulk shares and caps (1/[2], 1/4) divide each of them by about 2.4
  relative to the alpha particle.
- Only a term counted once per site needs weights within 25 % (0.34 against 0.41 MeV).

So the missing operator is either a one-site term (a self-energy per nucleon, which the model does not have), or the
shares and caps themselves are wrong by the same factor in the bulk. The second reading points at gap 8 of the
pipeline note (the port cap and the half share per contact) rather than at a new cell.

## Open

Neither reading is derived. A one-site term would need an operator acting on one strand with no partner; the
remaining 0.07 MeV per nucleon between the two figures would then be a surface or Coulomb part. No weight is fitted
or proposed here.
