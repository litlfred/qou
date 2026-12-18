---
# qou-ssly
$schema: bean/1.0.0
title: 'Cite 2203.17029v1.pdf at prop:habiro-tail-archimedean-action'
status: completed
pr: 8397
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:19Z
updated_at: 2026-11-21T13:32:29Z
parent: qou-ysb7
---

prop:habiro-tail-archimedean-action contrasts the Faddeev state-integral face of 4_1 with the real-q Habiro tail; Sec 5 is the published treatment of the state-integral/q-difference face.

**From the source**
- Sec 5 (5.1-5.9), in particular 5.2 monodromy, 5.3 residues, 5.4 determinants, 5.8 analytic lift of the coloured Jones — The q-difference equation of the 4_1 knot is worked out completely: solutions, monodromy, residues, determinants, state integral, x-deformation, and an analytic lift of the coloured Jones polynomial.
  Use here: The 4_1 Habiro tail S(q) and its two archimedean faces (state-integral Faddeev vs real-q Habiro) are the subject of prop:habiro-tail-archimedean-action; this section supplies the published q-difference/state-integral side of that comparison, which the block currently asserts without a source.

Source: `library/arxiv-2203.17029v1/2203.17029v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2203.17029v1/  ->  [garoufalidis-wheeler-modular]
  Modular q-holonomic modules

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [garoufalidis-wheeler-modular] as the citation key when you do it.

In-progress in PR #8397 (`feat/qou-r6ki-sf0s-spds-ssly-t579-round67`, `QOU.QBeta.ModularDoubleSkeinRibbonRound67`, 80-dps probe `round67_modular_double_skein_ribbon_probe.py`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8397, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — cite-remarks bean drain (thread "Interpret citation remarks", issue litlfred/qou#8806)

prop:habiro-tail-archimedean-action: paragraph citing garoufalidis-wheeler-modular (= arXiv:2203.17029, already an alternate of that key) §1.5 Thm 1.7 and §§5.1-5.8 for the 4_1 q-difference equation.

Done on branch `claude/cite-remarks-2026-11-21` at 3b2491716; status stays in-progress until that branch merges.
Owner-ruling check (docs/coordination/owner-rulings.md, main 2ae54ab40): no superseded premise found; this is a citation item and touches none of the photon, electron, trace, convention, chi or T(2,n_s) rulings.

PR #8828 merged 2026-11-21 (rebased onto main as a8b394e108). Completed.
