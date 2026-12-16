---
# qou-uipl
$schema: bean/1.0.0
title: 'Per-paper Lean overview pages for every ingested library paper (mockup, then staging URL)'
status: in-progress
type: feature
priority: normal
tags:
    - site
    - library
    - lean
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-16T11:20:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

Owner, 2026-12-04 11:55-11:57 AM: every ingested paper gets Lean for its results via the ingest skills, plus a per-paper "this paper's Lean" overview page, built from paper summaries and the KG snapshot. Fair use only: no full paper text, proper attribution, links back to the source. The owner asked for mockups and staging URLs.

gh-pages has `en/lean/fothleitner2003`, `en/lean/leitner2005`, `en/lean/ugb`; no general per-paper page exists. Done when: a mockup goes to the owner on a card, then one page per library entry renders from the KG (summary, result list, Lean status per result, citation, source link) and has a preview URL.

## 2026-12-16: claimed, mockup on a card

Claimed by session_01Qmmkt6GEAEu4ENEGPk63mQ (project thread "Build per-paper Lean overview pages"). Mockup with real data for library/s40879-023-00706-0 (Braden and Disney-Hogg, Bring's curve): https://claude.ai/artifact/XAufjHqv594fteXmBfUYkZ . Card asks: all 899 entries (recommended), only cited papers, or change the layout first.

Data sources for the build: library/<doc>/manifest.jsonld (title, brief, DOI/arXiv), library/<doc>/blocks/*.jsonld (`meta.source_number`, `meta.lean_status`), references.bib (authors, venue), and `scripts/library-claim-citation-audit.py --json` (claim -> Lean declaration, rung, citing sites). Finding: block `lean_status: proved-here` is set on results that no Lean declaration names (5 in this paper); the page shows them as "marked proved, no Lean link", never as proved.

## 2026-12-16: PRs open

Placement found while building: every library entry already has a page (en/cat-harness/library/qou/<doc>/) whose "This paper's Lean" section showed only cited results with a Lean form (53 entries). The overview goes there (card recommends this; owner's answer pending).
- litlfred/folio-assistant-sci#316: cited-result-audit.py --overview (producer; 633 qou entries).
- litlfred/cat-harness-tools#2688: schema `overview` + entry-page view (status bar, filterable results table, citing places).
- litlfred/qou#15155: site-step passes --overview (no-op until re-pin).
Next: merge the two platform PRs, re-pin qou through the merge steward, staging preview URL to the owner.
