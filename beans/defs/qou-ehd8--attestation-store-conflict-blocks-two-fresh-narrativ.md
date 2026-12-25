---
# qou-ehd8
$schema: bean/1.0.0
title: 'Attestation store conflict blocks two fresh narrative-proof verdicts'
status: completed
type: bug
priority: normal
tags:
    - qa
    - attestations
created_at: 2026-12-25T17:49:45Z
updated_at: 2026-12-25T20:05:00Z
---

Two fresh `proof-narrative-lean-equiv` verdicts from the 2026-12-25 referee pass (PR #19427) could not be recorded.

- `relational-quantum-pressure-gradient` (mechanics-of-the-aether): pass.
- `jones-mobius-diagonal` (climax-volume-mass): fail. Its evidence is in /mnt/project-files/main-health-2026-12-25/result-completeness-reviews.md.

**Symptom.** `bun run folio/pipeline/qa-agent-entry.ts --block <md> --criterion proof-narrative-lean-equiv ...` refuses both blocks with a store conflict. The prior judgement keyed `proof-narrative-lean-equiv|agent/agent:illustrations-thread-2026-12-22` disagrees with the layout of the block's `test/attestations/block-qa/folio/quantum-observable-universe/<chapter>/<stem>.attestations.json`. The tool's advice is `bun run cat qa:attestations:migrate`.

**Why it was not run.** `qa:attestations:migrate` rewrites the whole attestation store (thousands of files under `test/attestations/`), not only these two blocks. That is a wide store change outside the result-completeness work.

**What the fix touches.**
1. The two `.attestations.json` files above, and any other file holding an `illustrations-thread-2026-12-22` judgement in the old layout. To list them: `grep -rl "illustrations-thread-2026-12-22" test/attestations`.
2. Either a scoped migrate (only the files in step 1) or the full `qa:attestations:migrate` run with `qa:attestations:migrate:check` after it.
3. After the migration, record the two verdicts with `qa-agent-entry` (reviewer id `fresh-referee-2026-12-25`), then run `scripts/result-completeness-ratchet.py --check`.

Owner: whoever owns the attestation store; the strangler-closing thread if it does. Not part of the result-completeness fixes.

**Progress 2026-12-25 (attmig).** PR #19500 (branch `claude/attestation-migrate-illustrations-2026-12-25`): scoped block-qa migration of the 40 store files whose legacy `.qa.json` held an illustrations-thread-2026-12-22 judgement (59 verbatim entries added, none changed), then both verdicts recorded with `qa-agent-entry` (reviewer `fresh-referee-2026-12-25`: relational-quantum-pressure-gradient pass, jones-mobius-diagonal fail). KG check PASS; result-completeness ratchet unchanged from main (53). Store-wide migrate backlog (304 judgements in other files) left alone. Close when #19500 merges.

## Closed 2026-12-25

#19500 (merged 19:00Z) migrated the 40 attestation files holding the illustrations-thread 2026-12-22 judgements, with no entry lost, and recorded both verdicts (relational-quantum-pressure-gradient pass, jones-mobius-diagonal fail). The store-wide backlog (304 judgements; migrate:check exits 1 on main) is a separate wide change and is not this bean.
