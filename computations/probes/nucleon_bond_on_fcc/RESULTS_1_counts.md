# The ruled bond e = q - sigma on FCC contacts: results (2026-12-27)

Exploratory. Counts only: no energy scale, no measured value. S = sum of e over contacts at q = 1. Assumed: energy -g S with g > 0, touching pairs only, one nucleon per site. Spin, the Coulomb energy, motion to empty sites and the code's triangle and tetrahedron terms are left out.

## Counts (PREREGISTRATION_1_counts.md, bond_e_on_fcc.py, bond_e_on_fcc.out.txt)
- Neutrons alone: S = 0 at every size (by hand). Today's bond count gives each neutron contact 0.788 of an unlike one.
- Bulk, N = Z: 4 <= S/A <= 6 (by hand), so S grows in proportion to A.
- One proton in bulk neutrons: 16 if it moves, 12 if it stays put (by hand).
- Twelve nucleons (first 12 sites of the code): S = 28.58, 27.38, 24.76, 21.27, 16.70, 10.20, 0 for isospin projection 0 to 6. Today: 29.88, 29.88, 29.46, 28.82, 28.19, 27.13, 25.22.

Scored: E1 held. E2 FAILED (A = 6 in the code's site order has isospin 1, not 0; it held for the best clusters). E3 FAILED (staggering is broken at A = 5 to 6, where the steps are equal, at 6 to 7, and at 14 to 15). E4 held. E5 held.
The large values come from an iterative solver; residuals are printed (at most 5.3e-4).

## One triangle and one tetrahedron (triangle_and_tetrahedron.py, exact; not preregistered)
R(u) = 1 + u e is a contact step of strength u.
1. For any q: R1 R2 R1 - R2 R1 R2 = u (1 + [2]u + u^2) (e1 - e2). By hand from e^2 = [2]e and e1e2e1 = e1; checked at q = 1, 7/5, 3/2, 2. So a triangle of equal contacts does not depend on the order only if u = 0, -q or -1/q. The last two are the crossing itself: 1 - e/q = sigma/q. This is the known Yang-Baxter family of the Temperley-Lieb algebra (Jones, from memory).
2. For real q > 0 no u > 0 solves it when the three contacts are equal. A step that favours the bond has u > 0, so a triangle of equal contacts then always depends on the order. Unequal contacts need not: strengths u, v, w with v(1 - uw) = u + w + [2]uw do not depend on the order, and all three can be positive when uw < 1 (checked at one example, q = 3/2; the additive rule was pointed out by the alpha-beta thread, block baxterised-hecke-ybe).
3. At q = 1, u = -1 is the swap. Round a triangle three swaps leave one swap, not the identity, so the triangle is not flat.
4. The paper's Stokes theorem on the tetrahedron, face012 face023 = face123(from v0) face013 (`tetrahedron_nonabelian_bianchi_stokes`), holds for every choice of invertible edge transports. It therefore holds for every u where 1 + u e is invertible, and cannot fix u or g. The folding cost in `prop:high-energy-impact-folding-rebound` is given in units of the edge weights, so it sets no scale either.
5. The sum over a tetrahedron is half the sum over its four triangles. A triangle has values 0 and 3, a tetrahedron 0, 4 and 6. At 6 all four triangles are at their best together. So the bond gives no separate triangle or tetrahedron energy.
6. If a contact step is unitary, exp(i g t e) at q = 1, then u = -1 means g t = pi/2. That fixes g times the step time, not g. For q other than 1 no unitary step gives u = -q or -1/q, because 1 + [2]u = -q^(+-2) does not have modulus 1.
