# Preregistration: Coulomb shape factor of maximal-symmetry alpha-cluster shapes

Date 2026-12-04, written and committed before any number below is computed.
Thread "Derive nuclear shapes from maximal symmetry". Beans `qou-usft` (Coulomb shape), follows
PR #11197 (Michel's theorem raised in the Bring/SU(2) thread).

## Question
For 5 <= A the Coulomb shape factor f (E_C = f Q^2 / r_rms) is derived only for the p-shell
(Z <= 8, A <= 16); above that production uses the imported uniform ball (3/5)^{3/2} = 0.4648.
Can maximal-symmetry cluster shapes supply derived candidates instead?

## Construction (fixed in advance)
1. An alpha-conjugate nucleus A = 4k is k alpha clusters. Each cluster carries the derived s-shell
   q-Hankel charge density (J_{1/2}, step 1/q0, n = 0), the density that gives f0 = 0.520011.
2. Cluster centres sit on a configuration whose stabiliser H in O(3) x S_k fixes, in the
   centroid-zero configuration space, only the scale line (dim Fix(H) = 1). By Michel's theorem
   such a configuration is a critical point, on shape space, of every function invariant under
   similarities and relabelling. Fix(H) is computed exactly.
3. Candidates: k=2 dumbbell (D_inf_h); k=3 equilateral triangle (D3h); k=4 tetrahedron (Td),
   square (D4h), centred triangle (D3h); k=5 regular pentagon (D5h), tetrahedron + centre (Td);
   k=6 octahedron (Oh); k=8 cube (Oh). The literature 20Ne shape, the D3h trigonal bipyramid, has
   dim Fix = 2 (apex height is free), so Michel does not fix it; it is reported as a family.
4. Energy: self-energy of each cluster plus the EXACT interaction of the two lattice-shell densities
   at each centre distance (shell-shell potential averaged over the sphere, overlap included). No
   point-charge approximation.
5. Size split (the one non-symmetry input, labelled Reading): production radius law
   r_rms(A) = sqrt(3/5) lambda_pi A^{1/3}; cluster rms b = r_rms(4); centre rms
   R_c = sqrt(r_rms(A)^2 - b^2), so R_c/b = sqrt((A/4)^{2/3} - 1). Also f is tabulated on a band of
   R_c/b to show what the symmetry does not fix.
6. f := E r_rms / Q^2 in the Q^2 convention of CoulombShellShapeFactor.lean (unit charges).

## Predictions
- P1. At the production split, every candidate f lies in [0.48, 0.58], above the ball 0.4648.
- P2. For 12C and 16O the cluster f exceeds the derived p-shell f(Z) (0.5097, 0.5088).
- P3. Among the three k=4 critical shapes at equal R_c/b, Td has the lowest f.
- P4. Over apex-height ratios h in [0.5, 1.5] (h=1 equal edges), the 20Ne bipyramid f moves by
  less than 2 %.
- P5. Replacing the ball by the cluster f for 20Ne, 24Mg, 32S changes E_C by less than 15 %, so
  less than 2 % of the binding; the shape is not the dominant Coulomb or binding gap.

## What this cannot show
Michel gives critical points, not minima. Whether any candidate is a minimum, and the size split,
need the nuclear energy. No measured value enters f; AME values appear only as comparison.
