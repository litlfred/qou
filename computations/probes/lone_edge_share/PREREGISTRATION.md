# Preregistration: the walk-geometry share of an edge, applied to 2H, 3H (written before the run)

2026-12-05. Owner: "see what you can derive from the actual geometry of walking the nonabelian Stokes". Split with the Stokes pairing thread (PR 12113, `tetra_stokes_edge_share`, owns the Markov-trace share of an edge in the ordered product). This probe owns the application to the lone edge (2H) and the triangle with its face (3H). Scope (a)/(b). Nothing wired. mpmath only; no float64 arithmetic. AME appears only in comparison columns.

## Literature first
Yekutieli (arXiv 1007.1250, held in library/): the Stokes relation says the ordered product around the boundary of a 2-cell equals the integral of the curvature over it; an edge shared by two cells is walked twice in opposite orientations. A lone edge bounds a degenerate bigon: out and back, g g^-1 = 1, no enclosed curvature. Corpus: audits 2026-08-30-nonabelian-stokes-and-the-surface-term, 2026-12-05-port-cap-is-the-valence-budget, PR 12113 preregistration (predicts the lone-edge Markov share is exactly z_D = q^3/(q^2+1), whose q -> 1 value is 1/2).

## Facts measured from PR 12115's evaluator before writing this (decomposition, not a test)
2H: edges 2.278280 MeV, cells 0. 3H: edges 6.352067, face cell 2.780349, Coulomb 0. Production B = s*edges + cells, s = 1/2.
Share that would give AME exactly (a target, never a rule): 2H 0.9765, 3H 0.8975.

## Candidate rules, fixed now (edge share s_e; B = sum_e s_e w_e + cells - Coulomb, same weights as strong_contact_budget_mev)
R0 production: s = 1/2.   R1: s = z_D(q0) (PR 12113 lone-edge prediction).   R2: s = z_D - h/2 = (q^4+1)/(2q(q^2+1)), the average of the sigma and sigma^-1 shares.
R3 walk count: s_e = 1/max(1, t_e), t_e = number of triangles of the complex containing e (each walk through the edge takes an equal share; a lone edge has t = 0).   R4: s_e = min(1, 2/t_e) (two orientations).
Comparison set: 2H, 3H, 3He, 4He, and all AME nuclei with 2 <= A <= 30, on strong - corpus Coulomb only (production shell term is not reproduced, stated in the report), each rule against R0 computed identically.
## Pass criteria
Per rule: |error| <= 10 % for 2H, 3H, 4He AND mean |error| over A in 2..30 not worse than R0. Trials: 4 rules x 2 criteria = 8, with 3 light nuclei each. No parameter is fitted; no rule was chosen by its error (R1, R2 from PR 12113 / the Hecke relation, R3 and R4 stated before any share was computed from them).
Report scope-(a) negatives. R3, R4 are readings, not derivations: the equal-share-per-walk convention is itself the thing under test.
