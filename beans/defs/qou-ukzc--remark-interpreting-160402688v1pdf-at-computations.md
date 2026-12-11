---
# qou-ukzc
$schema: bean/1.0.0
title: Remark interpreting 1604.02688v1.pdf at computations/probes/figure_eight_3d_index.py
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:23Z
updated_at: 2026-11-24T13:03:48Z
parent: qou-aqfj
---

Flag the near-collision: 2026-08-01-arrow-a-stateintegral-saddle-not-index-series.md writes 'GHRS arXiv:1604.02688 Rmk 1.13', mixing the GHHR author string of this paper with the acronym of the already-registered garoufalidis-hodgson-rubinstein-segerman2015 (arXiv:1303.5278). Two distinct papers, and the ambiguity should be resolved when the key is minted.

**From the source**
- Def. 8.1 / Cor. 8.2 — The 3D-index I^0_T(0) is a generating series summed over normal-surface classes of the ideal triangulation.
  Use here: The stated shape of the candidate collective binding term (idea B3) and the structure the corpus's Borromean/figure-eight index computations assume.
- Cor. 10.21 — For a 1-efficient ideal triangulation the index sum is a genuine power series (no negative powers of q).
  Use here: This is self-test (i) of the corpus's Borromean 3D-index validation gate, currently cited as 'GHHR Cor 10.21' with no bibliography entry.

Source: `library/arxiv-1604.02688v1/1604.02688v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1604.02688v1/  ->  [garoufalidis-hodgson-hoffman-rubinstein2016]
  The 3D-index and normal surfaces

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [garoufalidis-hodgson-hoffman-rubinstein2016] as the citation key when you do it.


## Implementation Progress (PR #8412)
- Formalized in `folio/quantum-observable-universe/lean/QOU/QBeta/ModularSixJNormalSurfaceTripleLinkingRound69.lean` (wired into `folio/quantum-observable-universe/lean/QOU.lean`).
- Verified at 80-dps precision in `computations/probes/round69_modular_sixj_normal_surface_triple_linking_probe.py` with 2-commit witness `computations/probes/round69-modular-sixj-normal-surface-triple-linking.witness.json`.
- PR: https://github.com/litlfred/qou/pull/8412 (`ready: 83afa66fc31cdd276e7404f29767f2f41edefe60`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8412, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-22 — fixed in PR #9116: Audit 2026-08-01 arrow-a: Rmk 1.13 attributed to GHRS arXiv:1303.5278, with a correction note.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): Rmk 1.13 attribution corrected to GHRS arXiv:1303.5278 in 2026-08-01 arrow-a audit in merged PR #9116 (beeaccf58dd / 3885f1e31ec).
