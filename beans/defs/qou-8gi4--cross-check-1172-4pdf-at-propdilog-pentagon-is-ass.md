---
# qou-8gi4
$schema: bean/1.0.0
title: Cross-check 1172-4.pdf at prop:dilog-pentagon-is-associator
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:46Z
updated_at: 2026-12-19T03:31:53Z
parent: qou-mukd
---

Both documents seeded as faddeev_kashaev1994 are by a different author, so no local copy of the work that key names exists and its 9 citation sites are unverified. Also reconcile the DOI carried at QOU/LiftingDescent/tm_dilogarithm_evaluation.lean:71 and :84 against the registered one.

Source: `library/1172-4/1172-4.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/1172-4/  ->  [1172-4]
  Notes on Construction of the Knot Invariant from Quantum Dilogarithm Function

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [1172-4] as the citation key when you do it.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8335, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: citation/library. Verdict: open; citation or cross-check queue; each check is a content read, not a chore. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.


## 2026-12-19T03:31:52Z — done, PR https://github.com/litlfred/qou/pull/15767
The premise 'both documents seeded as faddeev_kashaev1994 are by a different author' is stale: the key now points at hep-th/9310070, Faddeev–Kashaev's own paper. The DOI lines at tm_dilogarithm_evaluation.lean:71/:84 no longer exist (the file was rewritten; no DOI is carried there). Cross-check of [1172-4] (Hikami): §4 eq. (4.10) S23 S12 = S12 S13 S23 and §6 eq. (6.7) the 2-3 tetrahedral reading; verdict SUPPORTING, not load-bearing for the descent. Found on the way: the block attributed 'the shuffle–associator identification' to faddeev_kashaev1994, which that paper does not make (no associator or shuffle in it). Fixed in the PR; descent kept as the open step (conjecture bean qou-61dc stays open).

## 2026-12-19 — independent confirmation (thread "Finish library ingests and translations", qou-nr6r)
Re-checked on origin/main: `faddeev_kashaev1994` links `library/arxiv-hep-th-9310070v1/`, its attestation confirms identity, and `git grep` finds the old DOI `10.1142/S0217732394002446` in no `.lean` file. Agrees with the PR 15767 close above; no further change.
