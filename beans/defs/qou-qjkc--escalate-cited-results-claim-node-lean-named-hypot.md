---
# qou-qjkc
$schema: bean/1.0.0
title: 'Escalate cited results: claim node, Lean named hypothesis, proof'
status: completed
type: task
priority: high
tags:
    - library-ingest
    - lean
    - cited-result
created_at: 2026-11-28T22:31:53Z
updated_at: 2026-11-28T22:43:20Z
parent: qou-1qhv
---

Owner, project thread "Deepen literature ingestion for cited results", 2026-11-28T22:10:58Z, verbatim: *"update processes for ingestion. math papers should get key results (i think already does) for paper KG. if an author acutally cites a particular result then fuller KG ingestion should start. including formalization of result statment in lean at a minimum and ideally proof to build out full KG. if paper builds on external result it should use / refernece it."* Card tap 22:30Z: *"Yes, open it with a bean"* (qou follow-up PR).

Harness side: litlfred/folio-assistant-sci#240 (issue #239): the math extractor records `evidence_location` / `external_refs`; Tool `cited-result-audit`; skill `cited-result-escalation`.

qou side (this bean):
- [x] `scripts/library-claim-citation-audit.py` runs the new tool (it wrapped a cat-harness-tools script that does not exist).
- [x] `skills/local/{paper-importer,document-intake,paper-relevance-triage,evidence-gathering-and-provenance}.md` follow the ladder: named hypothesis with `Cited result: <claim id>`, never `sorry`/`axiom`; build on the external result's node.
- [x] Ingest requests for a cited result (`for-agy` beans included) name the result and locator; the ingest reports the claim id and rung.
- [x] Ruling row in `docs/coordination/owner-rulings.md`.
- [x] Re-pin folio-assistant-sci once #240 merges (separate re-pin train).

Baseline, `cited-result-audit --root .` on main 4ce2dfd: not-held 567, unknown-reference 74, paper-only 230, not-extracted 94, extracted 49, stated 0, proved 0.


2026-11-28T22:45Z: qou draft PR litlfred/qou#10206 (script + skills + ruling row); platform PR litlfred/folio-assistant-sci#240. Waiting on owner merge of #240, then re-pin.


2026-11-28T22:55Z: merged folio-assistant-sci#240 (cf3f442) and qou#10206 (3f683ec, merge commit: rebase refused because main was merged into the branch). Re-pin of folio-assistant-sci rode on #10206. Pre-merge gate: gen-block-jsonld --check, 3947 siblings up to date.
