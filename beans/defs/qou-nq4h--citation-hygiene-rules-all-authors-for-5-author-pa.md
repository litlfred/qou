---
# qou-nq4h
$schema: bean/1.0.0
title: 'Citation hygiene rules: all authors for ≤5-author papers; verify before adding'
status: completed
type: task
priority: normal
created_at: 2026-11-23T16:24:49Z
updated_at: 2026-12-02T06:41:05Z
parent: qou-tt2u
---

Proposed rules for the repo (owner to approve wording; would go in the bibliography skill): (1) first prose mention of a paper with ≤5 authors lists all names, no 'et al.' (92 md files use 'et al.' - measure which are ≤5-author before any sweep). (2) No bib entry is added from an AI-generated list without a DOI or arXiv check - this audit had at least 4 wrong citations. (3) Known fix: finkelstein2008 has no container-title/volume. Sweep needs owner go per ASK THE OWNER rule.


- **2026-12-02T06:41Z (`merge-steward`):** Landed **`PR #10843`** (`S06`, `bef0fa0fc2de` -> **`653da60476a9ef429f38eeed89201ded6f9f4828`**, `merge`): `QOU/MassTheory/QTetrahedronAlgebraBridge.lean` (`0 sorry`, `0` `ℝ`/`ℂ` imports) + `q-tetrahedron-algebra-leonard-hinge-bridge` monograph blocks + 85-dps $K_4$ Onsager hinge probe (`3/3` assertions) + `hartwig-terwilliger2007`, `ito-terwilliger2007`, `ito-rosengren-terwilliger2014` (`outside boundary: 0`, `26` scorecard witnesses, `.jsonld`, and `QOUBlocks` `100%` green on `origin/main`).
