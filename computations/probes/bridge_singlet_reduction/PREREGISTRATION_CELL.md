# Preregistration 4: cell-level share from tetrahedral membership (written before any run)

Issue 12300 (follow-up to 12284). Scope (a), mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, proton pin, base share 1/2. Nothing wired.

## Bar (the coordinator's requirements, stated as pass conditions)
(B1) the share is derived from corpus trace rules, not tuned to the tetrahedron counts; (B2) it equals 1/2 for an edge in the bulk (an FCC edge lies in two tetrahedra); (B3) it may fall below 1/2 only for few-cluster complexes; (B4) scored: 8Be within 1.5 MeV of AME, 12C, 16O, 20Ne within max(3 MeV, 25 %), and 2548-nucleus weighted error <= 4.56 %. Supported only if B1 to B4 all hold.

## Candidates, each derived from a stated corpus statement, each one trial
Let t_e = number of tetrahedra containing edge e.
- L (lone-edge trace value): an edge in no tetrahedron (t_e = 0) is a lone contact, whose Markov-trace share is z_D = q^3/(q^2+1) (PR 12185, Ocneanu normalisation); edges with t_e >= 1 keep 1/2 (equal to z_D at q = 1, and the bulk value). 
- C (clamped charge): share = min(1, 1/t_e) (facet-capacitor reading S1, `2026-12-05-facet-capacitor-model.md`: clamped charge gives 1/t; t_e = 2 gives 1/2 in the bulk; t_e <= 1 gives 1).
Both are marked "reading" in the corpus, not theorems; B1 therefore holds only as far as those statements do.

## Predictions (written now)
z_D = 0.613 > 1/2 and min(1, 1/t_e) = 1 > 1/2 for t_e <= 1, so both RAISE the share of every edge that is not in two tetrahedra. 8Be is overbound by 4.39 MeV, so both are predicted to push D(8Be) up (L by about 0.113 x 7 bridges x 1.06 MeV = +0.84 MeV; C by more, since t_e = 1 edges also rise) and to fail B4. The bar B3 ("falls only for few-cluster") fails as a direction: both rise. Expected verdict: negative, with the lesson that the trace-derived lone-edge value points the wrong way for the 8Be sign.
