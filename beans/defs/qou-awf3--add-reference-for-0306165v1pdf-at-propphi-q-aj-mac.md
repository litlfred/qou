---
# qou-awf3
$schema: bean/1.0.0
title: 'Add reference for 0306165v1.pdf at prop:phi-q-aj-machinery-identification'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:26Z
updated_at: 2026-08-21T17:03:26Z
---

No ref() entry; the corpus has gukov-stosic2012, gorsky-gukov-stosic2013 and gukov-pei-putrov-vafa2017 but not this, which is the origin of the quantum-A-polynomial/Chern-Simons reading it relies on.

**From the source**
- sec. 3.1 + sec. 5.2, eq. (5.12) — The classical A-polynomial's zero locus is the Lagrangian of the SL(2,C) Chern-Simons phase space, and its quantisation governs a one-parameter family of colored-Jones asymptotics (Vol(l,m) + i 2 pi^2 CS(l,m)) that contains the volume conjecture at m = 1.
  Use here: Supplies the Chern-Simons saddle-point reading of the AJ operator that prop:phi-q-aj-machinery-identification asserts but sources only on the algebraic side.

Source: `library/arxiv-hep-th-0306165v1/0306165v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-hep-th-0306165v1/  ->  [arxiv-hep-th-0306165v1]
  Three-Dimensional Quantum Gravity, Chern-Simons Theory, and the A-Polynomial

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
