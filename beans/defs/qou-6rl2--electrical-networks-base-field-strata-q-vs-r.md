---
# qou-6rl2
$schema: bean/1.0.0
title: 'Electrical networks: which stratum each result needs (ordered field, Q-cuts, R)'
status: completed
type: task
priority: normal
created_at: 2026-11-29T18:20:00Z
updated_at: 2026-12-02T02:09:25Z
parent: qou-ifwe
---

Owner 2026-11-29: must the 1-forms (potentials, currents, conductances) be Q-valued, or can they be R-valued? Answer from PR #10391 (MathlibExt/Electrical/): every finite-network theorem (Kirchhoff, Thomson, Foster, Kron, Rayleigh, star-mesh, Royden split) is stated over an arbitrary ordered field K, so R, Q, Q(sqrt 5), real algebraic numbers and Q((t)) all work with no change. Only the limit statements (Exhaustion.wiredLimit / freeLimit) are specialised to Q, as Dedekind cuts, to stay on the algebraic side; over R they become sSup / sInf and need completeness, i.e. the archimedean stratum.
Constructive content: `effRes`, `hext` and `exists_potential` use Classical choice (choose of an existence proof). They could be made computable by Gaussian elimination over a decidable field.
## Done when
(1) Each Electrical declaration is tagged with its stratum in the strata census (qou-a4r0); (2) an R-instance file shows the Q-cut limits agree with the real limits (archimedean stratum, kept separate); (3) either a computable effRes via linear solve, or a recorded decision to keep choice in data (qou-b18u).


- **2026-12-02T02:09Z (`merge-steward`):** Completed and landed on `origin/main` via **`PR #10830`** (`3e8d885757e7` -> **`864ff2754ed927c4b31cb3291b569a58c3764109`**).
