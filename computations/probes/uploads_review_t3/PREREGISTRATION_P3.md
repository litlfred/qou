# Preregistration P3 (written before the probe ran)

Triangle-level simplicial effective resistance (Duval, Kook, Lee, Martin; Kook-Lee) on production placements. Follow-up to P2 in issue 12178. Links: facet capacitor audit (PR 12163, ratio 2/3 and |F| g = C V^2/2), Stokes conductance reading (PR 12113).

Object. For the production FCC placement of A sites (`build_fcc_shell_ordering`, radial = production, `layers=True` = F1 comparison), take the clique 2-complex: sites, contact edges, triangles = 3-cliques. Unit resistance on every triangle. For a triangle sigma that is already a facet, x_sigma R_sigma = [sigma]^T P [sigma], where P projects onto the row space of the boundary matrix d_2 (the leverage; for d = 1 this is the graph effective resistance of P2). Sum over triangles = rank d_2, so the mean leverage is exactly rank(d_2) / f_2. Rank is computed exactly (Gaussian elimination modulo two large primes; must agree).

Targets. s*(A): 0.98 at 2H falling to 0.614 (= z_D) at A >= 28 (PR 12151, post hoc). Also 2/3 (PR 12163 facet capacitor ratio).

Predictions, fixed now:
- H1: mean triangle leverage is 1 at A = 3 (single triangle) and undefined at A = 2 (no triangle), so the 2H value 0.98 cannot be matched at triangle level.
- H2 (pass criterion for "triangle resistance is the bulk share"): mean leverage lies within 0.02 of 0.614 for every A in {28, 40, 56, 80} on the production placement.
- H3: the same with target 2/3 and tolerance 0.02.
- Expected: both H2 and H3 fail, because the bulk FCC clique complex has cycles (tetrahedron boundaries and octahedra) that lower rank/f_2 well below 1 in a way unrelated to 0.614. This is stated as a prediction, not a hope.

Scope. Mean only; per-triangle variation, the d = 3 tetrahedron resistance (injective boundary, leverage 1 when no 4-cycle exists), and weighted conductances are not tested. No parameter is fitted. Nothing is wired.
