# Preregistration: the hinge weight as the Markov-trace connected part (candidate #6)

Pushed before any trace on the hinge graph is computed. Machinery: qou-hkab and route C, used as is
(`t3lib.assemble`, `exactpoly.exact_poly`, `analyse.verify`). Exact integer polynomials, evaluated at the muon pin
q₀ with 250 digits.
R(G) = −log(mirror-averaged trace(G) / trace(free)) / L₂, the route-C normalisation, in which R(K4) = 5.774717.
The proton pin is reported as a check.

**Graphs, with nucleon order fixed here:**
* K2: nucleons {0, 1}, bond (0, 1).
* K4: nucleons {0, 1, 2, 3}, all 6 bonds. I reuse the stored polynomial and recompute it as a check.
* **H**: the shared edge is u = 0, v = 1, the wings of the first tetrahedron are 2 and 3, and the wings of the
  second are 4 and 5. Its 11 bonds are (0,1), (0,2), (0,3), (1,2), (1,3), (2,3), (0,4), (0,5), (1,4), (1,5), (4,5).
  In the bulk the two wing pairs are not bonded to each other, and that holds here too.

**Additive term:** c_h = R(H) − 2·R(K4) + R(K2), in bond units. **Weight:** w_hinge^M = c_h·b_pair. **Score:** by D6's
exact linearity, Δ(a_vol, a_surf) = (w_hinge^M / w_hinge − 1)·(0.5406, 1.7050) MeV, against the demand
(+0.320, +0.879).

**Sensitivity, reported but not used to decide:** H with the order u = 2, v = 3, wings {0, 1} and {4, 5}.

**Predictions** (no value of c_h is known to me):
* P1: c_h ≠ 0 at 10⁻¹⁰. Strand cycles make the gluing non-local.
* P2, sign: c_h > 0, so the hinge binds, as in production.
* **Pass:** each of Δa_vol and Δa_surf lies within a factor of 2 of the demand.
* Anything else fails, and then no candidate is left (CANDIDATES.md). Nothing is wired either way.
