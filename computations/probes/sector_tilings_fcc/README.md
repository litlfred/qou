# Sector tilings and FCC: scripts behind the 2026-12-27 note

Exploratory. No measured value enters, and no paper number uses these. Note: `docs/audits/2026-12-27-sector-tilings-and-fcc.md`. `output.txt` holds the output of all of them.

- `glue.cpp`: all orientable gluings of regular ideal tetrahedra and octahedra with 360 degrees at every edge (`g++ -O2`; run `./glue 2 1 0 100000000` and `./glue 3 1 1 100000000`). Checked on two known cases: two tetrahedra and one octahedron alone.
- `dehn_fill_volumes.py`: volumes of the photon-letter family (SnapPy) and the angle formulas of regular hyperbolic cells.
- `quaternion_units.py`, `octonion_units.py`: exact counts for the Hurwitz units, icosians and integral octonions.
- `block_groups.py`: size of the group made by the two crossings at roots of unity (floating point).
- `sector_words_special_q.py`: each sector's word in the two-dimensional block at the two special values, exactly.
- `strand_triangle.py`: the triangle of the three strands against h^2.
- `closed_walks.py`: closed walks on the cubic and hexagonal packings.
