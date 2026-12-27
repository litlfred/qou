---
$schema: folio-memory/v1
id: staleness-by-lake-s-own-source-hash-not-mtime-commit-time
label: stable
summary: "staleness by LAKE'S OWN SOURCE HASH, not mtime/commit time"
createdAt: 2026-10-05
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Every olean in the `a792c46d01b` seed has a `.trace` whose `inputs` holds
`["<abs path>.lean", "<Hash.ofText of the source>"]`. `import Lake` +
`(Lake.Hash.ofText (← IO.FS.readFile p)).val` reproduces it exactly
(KnotTheory: `10187092109162527967` both sides). Equal ⇒ own-fresh; then take the
import closure. Measured: 2540 fresh / 190 changed / 253 no-olean of 2983;
dirty closure 628; only **76** fell in the blocks' cone (rebuilt green in 3.5 min).
Driver: `scripts/lean-blocks-baseline/` (L3, bean `qou-1f1w`).

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
