---
# qou-033d
$schema: bean/1.0.0
title: 'Cite 0604057v2.pdf at rem:quantum-bloch-group-framework-connection'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:12:52Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

The remark's regulator sentence is currently unsourced; Thm 3.3 sources it.

**From the source**
- Thm 3.3 (i)-(ii) — The closed real 1-form eta(l,m) = log|l| d arg m - log|m| d arg l is EXACT on Y_h; and for any loop gamma in Y_h, (1/4pi^2) times the integral of (log|m| d log|l| + arg l d arg m) equals k/N where N is the ORDER of the symbol {l,m} in K_2(C(Y)).
  Use here: Makes rigorous the corpus's 'regulator sends algebraic volume to hyperbolic volume' assertion, and supplies the quantization statement that docs/scope/2026-07-12-mq0-unified-boundary-selection.md gestures at ('a quantization condition' on the Im V = 0 locus) with no source. The torsion order N is a concrete arithmetic invariant of the A-polynomial curve that the folio's regulator language currently lacks.

Source: `library/arxiv-math-0604057v2/0604057v2.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-math-0604057v2/  ->  [li-wang2006]
  Volume conjecture, regulator and SL2(C)-character variety of a knot

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [li-wang2006] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
