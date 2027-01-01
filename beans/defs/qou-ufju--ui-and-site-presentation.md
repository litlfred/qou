---
# qou-ufju
$schema: bean/1.0.0
title: UI and site presentation
status: in-progress
type: epic
priority: high
created_at: 2026-12-03T13:45:00Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-lpep
---

Owner, 2026-12-03 (relayed by the coordinator), verbatim: "there are also some UI issues that needed to be take care of. maybe collected into new milestone".

One place for the site and paper presentation items the owner raised from screenshots: the 2026-11-30 abstract/TOC rows and the 2026-12-01 row "Site and paper presentation feedback (screenshots)" in docs/coordination/owner-rulings.md, plus qou-tocm.

Platform items (CSS, navbar, contents card) go to the platform repo that owns them, as PRs, then a re-pin of qou. Content items (titles, prose, section placement) are the owner's to approve; each child bean says what is asked.

Inventory: /mnt/project-files/ui-milestone/inventory.md (project files, ui-milestone/).
Built by session_0151ZZJy1AVkFZ7kVUxgipSw.

## 2026-12-11: scope widened to the whole qou site

Owner card tap (2026-12-11 14:25Z, project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". The milestone now covers navigation, block and KG pages, the Lean viewer, paper pages, previews and the PDF, not only the Dec 1 screenshot items.

Still open from the first round: qou-nnct ("not proved here" -> pending + link), qou-wwb2 (intro jargon), qou-xjkq (SM comparison as narrative). qou-lcr2 (lean-cache-restore) is tooling, not UI; it stays listed here only until it closes.

New children, in suggested order:
1. qou-uist: site and PDF status on the site (PDF red since 13:48Z Dec 11; root cause in qou-h0v1).
2. qou-uivm: navigation by MEQOU volumes, README contents generated (after #13378 and SM-1).
3. qou-uiln: Lean viewer status chips, human statement beside Lean, two-way links.
4. qou-uipv: previews used for every content PR the owner reviews.
5. qou-uimb: phone layout.
6. qou-uirq: render QA ratchet on the built site (absorbs qou-k8q6, qou-h59j checks).
7. qou-uipl: per-paper Lean overview pages (mockup to the owner first).


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-lpep; children unchanged.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Merged completed 5-paper split epic `qou-mvsp` (PR `#21664` landed the five `meqou-*` paper folders): remaining per-paper site/PDF/intro/link checklist tracked in `qou-mv01`.
- Merged completed public-release session `qou-5bkr` (PR `#9194` rebase-merged 2026-11-23): 2 owner-deferred release drafts (`qou-1o0d`, `qou-hdgf`) preserved here.
