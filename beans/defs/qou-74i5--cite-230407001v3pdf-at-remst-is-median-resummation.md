---
# qou-74i5
$schema: bean/1.0.0
title: 'Cite 2304.07001v3.pdf at rem:st-is-median-resummation'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:23Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

rem:st-is-median-resummation asserts median resummation is the unique real single-valued selection but cites only the general Ecalle theory; Thm 1.2 proves existence + radial limits on a named Habiro class.

**From the source**
- Thm 1.2 (1)-(3), p. 5, with the Borel transform computed at eq. (2.1) — For Phi_f in the Habiro ring with strange identity Phi_f 'equals' theta^{(1)}_{a,b,f} (f even, period M, mean zero), F_f(x) has a resurgent Borel transform, S^med_f is analytic on Re(x) > 0 with radial limits at (1/2 pi i)Q on its natural boundary, and those limits are given in closed form by eq. (1.17) as an integral of theta^{(0)} plus an explicit theta^{(1)} term.
  Use here: Upgrades rem:st-is-median-resummation from 'each side is the unique real single-valued value compatible with the asymptotics' (an appeal to Watson/Nevanlinna-Sokal uniqueness) to a cited theorem establishing existence and radial limits on a concrete class of Habiro elements, and supplies the exact vocabulary (median resummation, natural boundary, radial limit at rationals) that rem:ecalle-borel-resurgence-vocabulary fixes.

Source: `library/arxiv-2304.07001v3/2304.07001v3.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2304.07001v3/  ->  [crew2023]
  RESURGENCE, HABIRO ELEMENTS AND STRANGE IDENTITIES

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [crew2023] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
