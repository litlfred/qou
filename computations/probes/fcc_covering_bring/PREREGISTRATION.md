# Two ways to combine FCC with Bring's surface: tests, written before running (2026-12-27)

litlfred's choice, 13:52 UTC: "Work out both". No measured value is used anywhere. q is constant.

1. **Covering, construction.** Build the lift of the six-loop map for the FCC balls used by the binding code. Pass: vertices, bonds, triangles and tetrahedra agree exactly with the lattice ball, and the rotation at each lifted vertex gives a surface with one face orbit, so no crossing.
2. **Covering, pull.** Lift the {5,4} tiling of Bring's surface along an S4-symmetric map to a rank 3 lattice. Green function of (graph Laplacian + m²), m² = q + 1/q - 2, between lifts of one corner, at q = 1.1 and 2.5. Question: does it fall with distance in three dimensions, and at what rate? No pass mark.
3. **Crossings, count.** For FCC balls: lower bound E - (3A + 18); upper bound from the best straight projection to the plane over 2000 random directions. Question: growth of crossings per nucleon. By hand: order A^(4/3), so crossings per nucleon grow like A^(1/3). The data should not contradict this.
4. **Crossings, first need.** Largest FCC ball for which a search over rotation systems finds genus at most 4. A failure of the search proves nothing.
5. **Two neutrons.** By hand: two nucleons have one contact, no crossing and no closed walk, so neither construction can separate a neutron pair from a proton-neutron pair unless the bond itself carries labels.

Note added later the same day: "no measured value" above means no nuclear measurement. Tests 1 to 5 use none. `unlike_only.py`, written afterwards and not preregistered, imports today's binding code, whose scale rests on its calibration inputs (particle masses).
