---
# qou-qjkc
title: 'Escalate cited results: claim node, Lean named hypothesis, proof'
status: in-progress
type: task
priority: high
tags:
    - library-ingest
    - lean
    - cited-result
created_at: 2026-11-28T22:31:53Z
updated_at: 2026-11-28T22:33:56Z
parent: qou-1qhv
---

Owner, project thread "Deepen literature ingestion for cited results", 2026-11-28T22:10:58Z, verbatim: *"update processes for ingestion. math papers should get key results (i think already does) for paper KG. if an author acutally cites a particular result then fuller KG ingestion should start. including formalization of result statment in lean at a minimum and ideally proof to build out full KG. if paper builds on external result it should use / refernece it."* Card tap 22:30Z: *"Yes, open it with a bean"* (qou follow-up PR).

Harness side: litlfred/folio-assistant-sci#240 (issue #239): the math extractor records `evidence_location` / `external_refs`; Tool `cited-result-audit`; skill `cited-result-escalation`.

qou side (this bean):
- [ ] `scripts/library-claim-citation-audit.py` runs the new tool (it wrapped a cat-harness-tools script that does not exist).
- [ ] `skills/local/{paper-importer,document-intake,paper-relevance-triage,evidence-gathering-and-provenance}.md` follow the ladder: named hypothesis with `Cited result: <claim id>`, never `sorry`/`axiom`; build on the external result's node.
- [ ] Ingest requests for a cited result (`for-agy` beans included) name the result and locator; the ingest reports the claim id and rung.
- [ ] Ruling row in `docs/coordination/owner-rulings.md`.
- [ ] Re-pin folio-assistant-sci once #240 merges (separate re-pin train).

Baseline, `cited-result-audit --root .` on main 4ce2dfd: not-held 567, unknown-reference 74, paper-only 230, not-extracted 94, extracted 49, stated 0, proved 0.


2026-11-28T22:45Z: qou draft PR litlfred/qou#10206 (script + skills + ruling row); platform PR litlfred/folio-assistant-sci#240. Waiting on owner merge of #240, then re-pin.
