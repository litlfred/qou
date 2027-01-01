---
# qou-xugx
$schema: bean/1.0.0
title: Cross-check cor-ma1.pdf at QOU.QBeta.StageC
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-08T23:34:51Z
updated_at: 2026-12-27T18:01:39Z
parent: qou-8hur
---

gasper-rahman-2004 is cited at QOU/QBeta/StageCSigma3LiftObligation.lean:54 with a specific section locator for the three-term-recurrence / Casoratian-sign fact the sigma3 lift-kill test depends on, and no copy of the monograph is in library/. Confirm the section number in the edition the entry records before the kill test is relied on.

Source: `library/cor-ma1/cor-ma1.pdf` — no `references.ts` entry yet
Relevance: **tangential** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/cor-ma1/  ->  [corteel-mallet2006]
  Overpartitions, lattice paths and Rogers-Ramanujan identities

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [corteel-mallet2006] as the citation key when you do it.

## 2026-11-21 — expo-cite-xcheck drain

Blocked: Gasper–Rahman is not in library/, so the section locator in StageCSigma3LiftObligation.lean:54 cannot be checked here. Superseded-premise check against docs/coordination/owner-rulings.md (2026-11-21): none.

Evidence: branch `claude/expo-cite-xcheck-2026-11-21` (issue #8802); findings in docs/audits/2026-11-21-expo-cite-xcheck-findings.md.


## 2026-12-27 cite-queue check (branch claude/cite-queue-2026-12-27-b)

Cambridge Core (book page, DOI 10.1017/CBO9780511526251) confirms chapter 7 of the 2nd edition is 'Applications to orthogonal polynomials', pp. 175–216, so a §7.x locator for three-term recurrences is in the right chapter. The section number §7.7 and its 'Askey–Wilson' gloss could NOT be checked: no section-level contents were reachable (Cambridge pages list chapters only; doi.org and crossref are blocked here). Still needs a copy of the book. Nothing edited.


PR: https://github.com/litlfred/qou/pull/20913
