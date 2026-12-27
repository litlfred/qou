# Preregistration: which cell can supply the missing volume energy?

Written 2026-12-24, before the probe first runs. Exploration only: nothing is wired and no predicted value changes.

## Input (a diagnosis from the combined run, not a value)

With the exact volume, surface and curvature energies (PR 18666) and the Coulomb energy at one radius, the bulk nuclei
(A = 17 to 270) are underbound by a constant 0.32 to 0.36 MeV per nucleon, with no visible surface part. The alpha
particle as a bare tetrahedron with the exact pair Coulomb energy is 26.65 MeV against 28.30 MeV, so it lacks
1.65 MeV, 0.41 MeV per nucleon. (Source: thread "Close mass, binding and spectra gaps",
`/mnt/project-files/pipeline-evaluation-2026-12-24/comb.py`.)

## Question

If one kind of cell, with one weight w, supplied both deficits, then w = deficit / (effective count per nucleon)
would come out the same in the bulk and in the alpha particle. The effective counts use the production caps and
shares: in the bulk every edge has share 1/[2] and every cell above an edge is capped at 1/4; in the alpha particle
(every site has 3 neighbours) every share and cap is 1.

Counts per nucleon, bulk FCC at N = Z: 6 edges, 8 triangles, 2 tetrahedra, 6 hinges, 1 octahedron, 3 second
neighbours (the octahedron diagonals), 1 site. Alpha particle: 6 edges, 4 triangles, 1 tetrahedron, no hinge, no
octahedron, no second neighbour, 4 sites.

## Predictions, written before running

1. Hinges, octahedra and second neighbours are absent from the alpha particle, so none of them can supply both.
2. Of the cells present in both, edges, triangles and tetrahedra need a weight in the alpha particle that is more than
   twice the bulk weight.
3. Only a one-site (vertex) term needs weights within 25 % of each other (0.34 against 0.41 MeV).

## What would count as a result

Only the counting claims. A one-site term is not derived here; whether one exists in the model, and what fixes it, is
open. No weight is fitted or proposed.
