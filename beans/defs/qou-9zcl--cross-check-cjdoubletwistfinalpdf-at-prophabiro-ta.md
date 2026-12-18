---
# qou-9zcl
$schema: bean/1.0.0
title: 'Cross-check cJdoubletwistfinal.pdf at prop:habiro-tail-archimedean-action'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:16Z
updated_at: 2026-11-24T13:58:30Z
parent: qou-mukd
---

Run the corpus's tail machinery (bar-parity of the tail, optimal-truncation resurgent action) on one or two members of the double-twist family beyond 4_1, to test whether the pi^2/5 action is a 4_1 accident or a family pattern. Cross-check only: any agreement is evidence about the construction, not a value to wire.

**From the source**
- Theorem 1.1 and the (-m,-p) case — An explicit formula for the colored Jones polynomial of the double twist knots K(-m,-p) and K(-m,p), yielding new q-hypergeometric families generalising the Kontsevich-Zagier series, with m = 1 recovering the usual twist knots.
  Use here: Extends the corpus's single-knot Habiro-tail computation to a two-parameter family, giving cross-check targets for the tail's bar-parity and resurgent-action machinery beyond 4_1.
- the duality section (comparison with the cyclotomic expansion of J_N(K(m,p))) — A generalisation of the duality at roots of unity between the Kontsevich-Zagier function and the generating function for strongly unimodal sequences.
  Use here: A root-of-unity duality on the same objects the corpus evaluates at roots of unity in the Habiro/zeta-fibre work; a candidate structural identity to test rather than a number to adopt.

Source: `library/cjdoubletwistfinal/cJdoubletwistfinal.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/cjdoubletwistfinal/  ->  [lovejoy-osburn]
  The colored Jones polynomial and Kontsevich-Zagier series for double twist knots

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [lovejoy-osburn] as the citation key when you do it.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8335, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

Closed post-merge: landed on origin/main in PR #9346 (f40b4a133f1).
