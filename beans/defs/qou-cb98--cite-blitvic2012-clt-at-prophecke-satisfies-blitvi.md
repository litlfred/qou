---
# qou-cb98
$schema: bean/1.0.0
title: 'Cite [blitvic2012-clt] at prop:hecke-satisfies-blitvic-hypothesis'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:12Z
updated_at: 2026-11-28T22:00:00Z
parent: qou-mub3
---

hecke-satisfies-blitvic-hypothesis-proof.md:82 cites '[blitvic2012], eq. (1.2)', a locator that does not exist in the uploaded Blitvic document and cannot be checked against the un-uploaded one. Cite blitvic2012-clt Thm 2 eq. (12) at t=1, which the corpus can verify from its own uploads.

**From the source**
- Thm 2, eq. (12) — For a sequence satisfying the generalised commutation relation with E(mu)=q t^{-1}, E(mu^2)=1, the limiting mixed *-moments of the normalised partial sums are sum over pair partitions V of P_2(2n) of q^{cross(V)} t^{nest(V)} times the product term; odd moments vanish.
  Use here: At t = 1 this is exactly the moment formula the Hecke-Blitvic proof block needs, with a locator that actually exists. It is also the literature statement the conditional q-CLT class in QCltNonCommutative.lean should cite, since that class is about a CLT and the currently-cited key is not the CLT paper.

Source: `blitvic2012-clt` (bib key; PDF not committed to this repo)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8486, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


2026-11-21 (expo-chapter): BLOCKED on source. blitvic2012-clt (arXiv:1205.4003) is not in library/ (no INDEX row, no directory) and arxiv.org is refused by this session egress proxy, so Thm 2 eq. (12) cannot be checked. The json note says library/blitvic2012.pdf holds this paper; that file does not exist on main. Next step: ingest the PDF (uploads/ -> library/), then swap the locator at hecke-satisfies-blitvic-hypothesis-proof.md:82.

## Literature Handoff (2026-11-28)
- **OA Literature Handoff (`qou-oahk`, 2026-11-28, PR #10169 `161bf9431664`):** Ingested `arxiv-1205.4003v1` (`blitvic2012-clt`) and `arxiv-1111.6565v4` (`blitvic2012`) on `origin/main` — inspect `library/arxiv-1205.4003v1/sections/sec-001-11-main-results.md:70-158` for Theorem 2 / eq. (12).

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T21:55:00Z)
- **Holder:** Sibling 11 (`e98f8bcc`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws7-braid-readout`
- **Branch:** `claude/drain-cb98-2u6r-blitvic-hitchin-cites-20261128`

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10177 (`[blitvic2012-clt]` Thm 2 eqs. 12-13) (`a2150ad0bce39c82db7a462bc1dcf78ba0a2ca94`).
