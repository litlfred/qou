---
# qou-dmod
$schema: bean/1.0.0
title: "Modules over the type D algebra at every level, and which are local"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T09:58:00Z
updated_at: 2026-12-27T09:58:00Z
parent: qou-5vkl
---

`prop:su2-level-four-local-modules` takes as input, from Kirillov and Ostrik, the list of local modules of L_0 + L_4 at level 4, and from Fuchs, Schellekens and Schweigert the resolved S-matrix. The lists for E_6 and E_8 are already proved (`prop:exceptional-algebras-local-modules`). Prove the list for type D at every level k with 4 | k, over every commutative ring with the hypotheses of the modular category: one module for every vertex of D_{k/2+2}; the local ones are V_j + V_{k-j} for even j < k/2 and the two modules on V_{k/2}. Then derive the resolved S-matrix from the modular relation.

## Done when

- Lean without `sorry`; page changed.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27T10:31Z, author: written, issue #20502. Lean compiled (standard axioms only): `modules_D_dual` (all modules, local ones, duality of the two modules on V_m at every level k = 2m, m even), `forced_modular_data` (the split S-matrix at level four is forced). Pages: new `type-d-algebra-local-modules` with proof; `su2-level-four-local-modules` rewritten with proved inputs. KG check pass, completeness new 0. Patch against 50cf4fc8df: round5/type-d-modules/dmod.patch in the shared folder. Waiting for: gates, a second reader, the owner's card.
