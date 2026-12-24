---
# qou-aos7
$schema: bean/1.0.0
title: 'QA-sidecar NEW criterion voice-probe-narrative: flag paper prose reading as an exploratory probe writeup (Model T/S, ''overshooting CODATA by N×'', inline *.witness.json refs, ''test.''/''Using full words gives'') — belongs in audit/probe docs'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-07T21:43:46Z
updated_at: 2026-12-20T11:20:00Z
parent: qou-mub3
---



## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: exposition. Verdict: open; card E (prose changes are owner-gated). Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.


## 2026-12-20 closed: the criterion has landed (thread "Plan the paper's illustrations", prose lane)

`voice-probe-narrative` exists and is automated: registry `cat-harness-tools/pipeline/qa-criteria-registry.ts`
(id `voice-probe-narrative`, domain voice, severity major), checker `checkProbeNarrative` in
`cat-harness-tools/pipeline/qa-checkers-voice.ts` (`PROBE_NARRATIVE_RE`), dispatched from the same file.
By design it does NOT key on `*.witness.json` / `(witness: ...)` (legitimate provenance, indistinguishable
by regex); qou's `folio/pipeline/paper-commentary-audit.ts` flags witness pointers as advisory instead.
Re-measured on origin/main 2026-12-20: 0 hits of the checker's pattern in folio/quantum-observable-universe/**/*.md.
Remaining probe-voice wording without those phrases is the one-voice lane's (owner-gated prose), not this bean's.
