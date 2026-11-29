# Pre-registration: non-abelian Stokes (kites, tetrahedra) as a combinatorial lepton-ratio route

Written 2026-11-29 BEFORE any computation in this tranche. Research child of the
lepton-ratio front (priority #1: get m_mu/m_e out of calibration). No numeric q0 is
used anywhere; nothing here derives or pins q0.

Reading of the owner idea (agent's reading): Yekutieli's non-abelian multiplicative
integration over triangular kites (2D Stokes) and triangular balloons / tetrahedra
(3D Stokes), discretised on a graph or triangulation so the electron and muon
knots become a finite combinatorial problem; ask whether a mass ratio or a
Vol-type quantity comes out as a count or holonomy.

Source held: library/arxiv-1007.1250v4 (Yekutieli, Nonabelian multiplicative
integration on surfaces), Thm 0.19 (Stokes for triangles), Thm 0.20 (Stokes for
tetrahedra: product of the four boundary kites = MI of the inert 3-curvature, valued
in H_0 = ker Phi, central).

## Predictions (P1-P6)

P1. For the Hecke/braid 1-connection (flat; it is a representation of B_3) every
    kite on a 2-cell of the Salvetti / presentation complex has trivial 2-holonomy
    up to the crossed-module feedback, and the tetrahedron 3-curvature vanishes.
    The only surviving data is rho(word); its gauge invariants are class functions
    (trace wall), plus pair invariants such as tr[rho(e), rho(mu)], all in Q(q).
    Expected: no Vol, leading ratio 1, rational h-coefficients.

P2. Any quantity built polynomially/rationally from Hecke matrix entries lies in
    Q(q) (or Q(q^(1/2))), so every h-adic coefficient is rational. Vol(4_1) can only
    enter non-perturbatively (as in volume-conjecture asymptotics), never as an
    h-adic coefficient. Expected: confirmed as a structural statement.

P3. The non-trivial tetrahedron cocycle is the inert (central, abelian) one; for
    PSL(2,C) this is the Cheeger-Chern-Simons / Bloch-group class, whose real part
    on a triangulated complement is the Bloch-Wigner sum = Vol. Expected: for the
    closures of e (Hopf link) and mu (T(2,4)) this is 0 for EVERY representation
    (Seifert fibred, Gromov norm 0); for 4_1 it is 2 D(e^{i pi/3}) = 2 Cl_2(pi/3).

P4. B_3 = pi_1(S^3 minus trefoil), so the Hecke (2,1) block projectivised is a
    PSL(2,C)-representation of a Seifert fibred group; its Borel volume is 0 for
    all q. Expected: the configuration-space tetrahedron cocycle gives 0.

P5. The closure of the square of the photon chiral vertex V = s0 s1^-1 is 4_1
    (Alexander t - 3 + t^-1); V^3 closes to the Borromean rings. The ruled tau word
    closes to a link with zero one-variable Alexander polynomial (Whitehead).
    Expected: confirmed exactly via reduced Burau.

P6. Overall verdict expected: scope-(a) negative for producing m_mu/m_e from the
    e and mu closures by kite/tetrahedron combinatorics (both volumes are 0); the
    only Vol-bearing combinatorial object reachable from ruled words is a
    hyperbolic closure such as V^2 = 4_1 or the tau word, which is a different
    question (and an owner-level choice) than the e/mu ratio.
