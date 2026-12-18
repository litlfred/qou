---
# qou-uea1
$schema: bean/1.0.0
title: 'Cite 2304.12545v1.pdf at conj:borromean-bloch-group-element'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:13Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

conj:borromean-bloch-group-element asserts a nontrivial Bloch-group / K_3(C) class with regulator 8G; the extended-Bloch-group construction it relies on has no citation in the block.

**From the source**
- Sect. 3 (The Bloch group and the extended Bloch group) — Construction of the extended Bloch group and the chain complex in which it sits, as the home of the complex-volume invariant.
  Use here: The natural citation for the corpus's 8G regulator claim and for the group in which the corpus's fraktur-V = Vol + i CS analogy actually lives; conj:borromean-bloch-group-element currently asserts a K_3(C) class without pointing at the extended-Bloch construction.

Source: `library/arxiv-2304.12545v1/2304.12545v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2304.12545v1/  ->  [arxiv-2304.12545v1]
  HYPERBOLIC 3-MANIFOLDS, THE BLOCH GROUP, AND THE WORK OF WALTER NEUMANN

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [arxiv-2304.12545v1] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
