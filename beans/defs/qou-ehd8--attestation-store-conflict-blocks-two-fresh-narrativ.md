---
# qou-ehd8
$schema: bean/1.0.0
title: 'Attestation store conflict blocks two fresh narrative-proof verdicts'
status: todo
type: bug
priority: normal
tags:
    - qa
    - attestations
created_at: 2026-12-25T17:49:45Z
updated_at: 2026-12-25T17:49:45Z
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
