# Preregistration: Turaev-Viro weight of an octahedron whose edges are labelled by class pairs (2026-12-05)

Beans `qou-h1e0`, `qou-brng`; route 2 bridge (vertex cosets to edge labels). Written before the probe
runs. No AME2020 value, no measured value, nothing wired.

Setup. Corners of an octahedron fall in three sublattice classes A, B, C, two corners each
(`QOU.Nuclear.OctahedronCosetClasses`, Lean). Any rule that labels an edge by its two end classes
gives three labels x (AB), y (AC), z (BC), 4 edges each, and every face carries x, y, z once. Edge labels
are SU_q(2) spins at the proton-pin q0, carried doubled; the family scanned is all admissible
triples with doubled labels in {0, 1, 2} (spin 0, 1/2, 1; admissible = triangle inequality and even sum).
The family is reported whole; no triple is selected.

Predictions.
- Q1. The modulus of Z_oct (sum over the diagonal label k) is the same for all three diagonals
  (Pachner invariance), signs may differ by phase convention.
- Q2. With the diagonal through class A fixed to k = 0, Z_same = (d_x d_y)^-2 exactly (independent of z),
  from the closed form of the 6j symbol with one zero label; this reproduces the uniform case d_j^-4.
- Q3. |Z_oct| is symmetric under permutations of (x, y, z).
- Q4. For the spin-0/1 family (doubled 0, 2) the triple (2,2,2) is the uniform j = 1 case already on file
  (Z_full = 2.26 tetrahedron weights); no other triple is claimed.
