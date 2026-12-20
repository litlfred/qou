---
# qou-uipl
$schema: bean/1.0.0
title: 'Per-paper Lean overview pages for every ingested library paper (mockup, then staging URL)'
status: completed
type: feature
priority: normal
tags:
    - site
    - library
    - lean
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-20T16:05:00Z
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

## 2026-12-18: merged; publish blocked

Owner chose "Add it to each library page" (card 12:43Z) and "Merge both and re-pin" (12:46Z). Merged folio-assistant-sci#316, cat-harness-tools#2688, qou#15155 (eeaff40e), qou#15440 re-pin (0348316c). Built main locally: 633 overview files, the Bring's-curve library page draws the overview (screenshot /mnt/project-files/lean-overview-2026-12-18/bring-library-page.png). The gh-pages push from the cloud session was refused: assets/js/search/cat-harness.idx.json is 103 MB (GitHub limit 100 MB), not this bean's change. Also arxiv.org is blocked from cloud sessions, so a cloud build crops 0 statement snapshots (gh-pages has 13); publish from a host that reaches arXiv. Done when the site is republished and the owner has looked.

## 2026-12-20: done

gh-pages now serves the overview: assets/library/realisations/ holds 633 files with `overview` (s40879-023-00706-0: proved 3, ingest-linked 5, paper-cited 18, none 1) and the 13 statement snapshots kept. Every library entry page with extracted results draws "This paper's Lean" with the status bar, filterable results table and citing places, e.g. https://litlfred.github.io/qou/en/cat-harness/library/qou/s40879-023-00706-0/ .
