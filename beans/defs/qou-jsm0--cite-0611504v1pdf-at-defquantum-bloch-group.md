---
# qou-jsm0
$schema: bean/1.0.0
title: 'Cite 0611504v1.pdf at def:quantum-bloch-group'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:12:53Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

def:quantum-bloch-group describes the state-sum/Kashaev construction in prose with primary-source citations only; this is the framework it sits in.

**From the source**
- Section 2.1 'Building blocks' + section 5.2 'Amplitudes' — For each odd N >= 1, a QHFT assigns to a marked bordism (Y, L_F, rho) with an arbitrary PSL(2,C)-character a tensor built from matrix dilogarithms, holomorphic in the boundary parameters.
  Use here: The functorial, character-parametrized home for the folio's 'traced volumes V-hat_i(q) satisfy the pentagon identity, so their product lives in the quantum Bloch group' argument. Cite as the framework reference where def:quantum-bloch-group introduces the state-sum/Kashaev invariant.

Source: `library/arxiv-math-0611504v1/0611504v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-math-0611504v1/  ->  [baseilhac-benedetti2007]
  Quantum hyperbolic geometry

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [baseilhac-benedetti2007] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
