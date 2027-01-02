# Four selected choices of the nuclear model

Date: 2027-01-01. Request: Carl, "keep working. make sure some one is queued to attack all". For each
choice: derive it, show it independent, or cut it to a smaller one. No measured value was used to choose
between alternatives, and no computed number of the scorecard moved.

| Choice | Result | What stays chosen |
|---|---|---|
| Coulomb cell c = q² | Cut down. `prop:coulomb-cell-mirror-fork` (`QOU.Nuclear.CoulombCellMirrorInvariance`): a multiplicative size that gives q to a positive crossing gives the vertex q² if it is unchanged in the mirror, and 1 if a crossing cancels its inverse. Both kinds exist and agree on positive words. | A crossing and its mirror image have the same size, and the cell is one vertex. The value is unchanged. |
| Uniform charge ball | Independent at the sizes where it is used. Point charges on the sites with the same spacing give another energy: the ball gives 1.505 times as much at A = 3 and 1.368 times at A = 4 (`def:uniform-sphere-fcc-charge`, `prop:uniform-ball-against-separated-charges`). Forced only as A grows (`prop:fcc-site-sum-ball-limit`). | The ball, for light nuclei. |
| Polar placement for the deformation | Not derived, and larger than stated. `prop:polar-placement-needs-bound` (`QOU.Nuclear.PolarPlacementNeedsBound`): without a distance bound the added sites run off to infinity. The code has the bound 135, which the page did not state. At A = 234 the deformation is 0.154 at bound 99, 0.289 at 135, 0.427 at 200 and 1.218 without a bound. | Poles and not equator, and the bound. |
| Lithium-6 as alpha plus deuteron | Not the shape of greatest binding. `prop:lithium-six-halo-binds-less` (`QOU.Nuclear.LithiumSixGeometryEnergy`): two tetrahedra glued along a bond bind more for all weights that do not see the kind of nucleon. With the full production binding the same holds, and the shape is eleventh of 1211. It is fixed by: a tetrahedron, three further bonds, no nucleon held by one bond. | The shape. |

Numbers: `computations/probes/nuclear_geometry_choices_probe.py` and its witness. The probe is exploratory and
was not preregistered. It compares no prediction with a measurement.

## Literature

The literature on each choice is cited where the choice is stated: Nilsson (1955) for the prolate filling,
Fröman (1957) and Rasmussen and Segall (1956) for the barrier, Ikeda, Takigawa and Horiuchi (1968) for the
alpha-plus-deuteron shape. None of these derives the distance bound or the lattice shape. No new search was made.

## Scorecard rows

Four alpha-decay rows that named the polar placement as a conjecture read Selected: uranium-238 with the prolate
barrier, and the three rows with the 30-subshell spectrum (polonium-210, the heavy cohort, the 24-decade cohort).

**Afterwards (2027-01-01 23:36Z).** Carl chose to show both lithium-6 shapes in the twelve-reaction fusion row. Glued tetrahedra: 11 of 12 signs, median error 25.8 %, mean 42.1 %. Alpha plus deuteron: 12 of 12, 17.9 %, 21.3 %. Neither is preferred, and the row stays Selected. All numbers were already in `computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json`.

## Added 2027-01-02: the distance bound (bean qou-pb35)

`prop:polar-bound-not-fixed` (`QOU.Nuclear.PolarBoundFree`): for every bound there is a larger one for which the rule
also works and gives another placement, so no bound is singled out. The four alpha-decay rows now list two placements
of the daughter: the polar one with bound 135, and the radial one of the tetrahedral binding energy. In that binding
energy the radial placement binds more: 1759.7 against 1696.4 MeV at Z = 90, A = 234. This does not decide between
them, because the Lipkin-Nogami production calculation uses the polar one. Other calculations that use the polar
placement are not changed. Numbers: `computations/probes/alpha_decay_shape_versions_probe.py`.
