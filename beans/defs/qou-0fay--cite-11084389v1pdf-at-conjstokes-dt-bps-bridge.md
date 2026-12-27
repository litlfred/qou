---
# qou-0fay
$schema: bean/1.0.0
title: 'Cite 1108.4389v1.pdf at conj:stokes-dt-bps-bridge'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:29Z
updated_at: 2026-12-27T18:05:00Z
---

conj:stokes-dt-bps-bridge's .md says 'the 3d-3d dictionary is [dimofte-gaiotto-gukov2013]'; that entry is the 3d-index paper. The dictionary and the construction of T[K] belong to this one. The attribution should be corrected or split.

**From the source**
- sec. 4.1 ("Definition") and sec. 4.6 — A 3d N=2 theory T_M is assigned to an ideally-triangulated 3-manifold, with the figure-eight knot complement worked out explicitly; triangulation-independence corresponds to mirror symmetry of the resulting theories.
  Use here: Defines T[K], the object conj:stokes-dt-bps-bridge quantifies over; fixes the attribution of 'the 3d-3d dictionary' that the block currently assigns to the 3d-index paper.
- sec. 6.3 — The S_b^3 partition function of T_M is assembled from tetrahedron factors and computed for the figure-eight knot.
  Use here: This is the state integral whose resurgent Stokes constants the corpus's bridge conjecture identifies with DT/BPS counts; the corpus currently has no citation for the state integral's construction.

Source: `library/arxiv-1108.4389v1/1108.4389v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1108.4389v1/  ->  [dimofte-gaiotto2011]
  Gauge theories labelled by three-manifolds

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [dimofte-gaiotto2011] as the citation key when you do it.

2026-09-06: DONE (mechanical citation split). stokes-dt-bps-bridge.md now attributes the 3d–3d dictionary + T[M] construction + S³_b state integral to [dimofte-gaiotto2011] §4.1/§4.6/§6.3 and keeps the 3d index on [dimofte-gaiotto-gukov2013]; key added to .ts cites. Completed because the task is purely bibliographic; the conjecture it cites stays open (owner rule 2026-09-06, AGENTS.md 13a).

## 2026-12-27 — 13a sweep (qou-7sin)

Stays completed: bibliographic task; the conjecture it touches is tracked elsewhere. Ledger: docs/audits/2026-12-27-13a-completed-bean-sweep.md.
