---
# qou-iakc
$schema: bean/1.0.0
title: 'Cite 1304.2705v1.pdf at conj:stokes-dt-bps-bridge'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:09Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

conj:stokes-dt-bps-bridge invokes Kontsevich-Soibelman DT data for the knot's q-difference structure; Cor. 1.6(b) is the published statement that these knot q-series are KS-admissible.

**From the source**
- Cor. 1.6(b), eq. (12) — F is an admissible power series in the sense of Kontsevich-Soibelman [KS11, §6]; the limit omega(x) = lim_{q->1} omega(q,x) exists and satisfies the Nahm/gluing equation (1 - omega)^B = (-1)^A x·omega^A.
  Use here: Bridges the 4_1 q-series to the Kontsevich-Soibelman wall-crossing framework that conj:stokes-dt-bps-bridge invokes when it identifies the Stokes constant with Omega_DT — a named, published link between the knot's q-series and the DT machinery, rather than an asserted one.

Source: `library/arxiv-1304.2705v1/1304.2705v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1304.2705v1/  ->  [garoufalidis2013]
  FROM STATE INTEGRALS TO q-SERIES

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [garoufalidis2013] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
