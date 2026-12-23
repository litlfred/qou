---
# qou-pasb
$schema: bean/1.0.0
title: '[REST S-REST-6] Legacy derived indexes'
status: completed
type: feature
priority: normal
tags:
    - migration
    - rest
    - needs-owner
created_at: 2026-10-04T16:36:00Z
updated_at: 2026-12-23T04:41:16Z
parent: qou-5lsb
---

From the REST migration analysis (2026-10-04), story S-REST-6. Full report: docs/audits/2026-10-04-workplan-and-migration/REST_report.md.

6. S-REST-6: Legacy derived indexes. - Scope: proof-objects, glossary, mapping, references.bib and the two `.tex` compilations. - Done when: each of the 106 proof-object labels, 23 glossary terms and every table/definition either resolves in `folio/` or is listed for the owner; only then retire. - Size M.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

## 2026-12-15 — owner card M re-check (batch D)

Owner tapped "Move files, keep :val, re-scope rest" (2026-12-15). Not a plain move: live readers main.tex (240 code references), references.bib (26), glossary.json (7). The story's own precondition (106 proof-object labels and 23 glossary terms resolve in folio/ or are listed for the owner) must pass first. Left for a scoped PR.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: tooling/migration. Verdict: open; platform migration or owner-gated architecture; nothing on main settles it. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-22 — claimed for the first scoped PR (thread "Drain the stability backlog chores", session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Scope of this PR: the two legacy .tex compilations, under the owner ruling of 2026-12-15 ("Move files, keep :val, re-scope rest", the recycle-bin consent for these moves). proof-objects, glossary, mapping and references.bib still have live readers and come after.

## 2026-12-22 — progress (thread "Drain the stability backlog chores")

PR #17380 merged: the two legacy .tex compilations are in the bin. Owner card 17:28:44Z ("Retire both to the bin"): PR #17418 moves proof-objects.json and mapping.json to the bin. Still left in this story: glossary.json and references.bib, which have live readers.

## 2026-12-23 — last two pieces

- Root glossary.json: PR #17961 (issue #17960) retires it to the bin (fsh-guts cac94af443, retired-legacy-indexes/april-2026). Its one reader, prose-mention-ref-audit.py, had a title-parsing bug that cut titles at an apostrophe; with that fixed, the audit's findings are identical without the file (1,345 = 1,345). Of its 23 labels, 21 are definition blocks; def:descartes-condition and def:q-value-transition name no block.
- references.bib is no longer a legacy index: it is generated from folio/references by pipeline/export-bibtex.ts, and paper-preflight check 1 fails when it drifts. On main 2026-12-23 it differs only by its generated-at timestamp, so it stays as a rendering target.

Close this item once #17961 merges.

## 2026-12-23 — completed

PR #17961 merged 2026-12-23T03:52:10Z as ed81dfa2c0: root glossary.json retired to fsh-guts (retired-legacy-indexes/april-2026); prose-mention audit parity 1345 = 1345.
