---
$schema: folio-memory/v1
id: lean-library-sweep-py-measures-the-container-when-the-olean-tree-is-em
label: trap
summary: "`lean-library-sweep.py` measures the CONTAINER when the olean tree is empty"
createdAt: 2026-09-07
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
The sweep's value comes from its *dirty closure*: rebuild only modules whose olean
predates their source. In a container whose QOU olean tree was never populated, every
module is "never built (new)", so the closure is the **whole library** and the sweep
becomes a full from-source rebuild without Lake's ordering. Measured here:

```
library modules        2775
  source-changed          1
  never built (new)    2773
  DIRTY CLOSURE        2774
```

In the ~12 % it covered before being stopped it reported **195 RED / 147 ok**. That is
irreconcilable with the **0 red** whole-corpus result recorded on `main` on 2026-09-05
(261 content blocks + 74 dirty library modules), and the discriminator is the closure
size, not the code. **A high red rate from this script is a symptom of an empty olean
tree — do not report it as a corpus finding.**

Two further mechanics worth having:

- **Read the header before the verdicts.** `DIRTY CLOSURE` ≈ `library modules` means the
  run is a full rebuild and its runtime and reds are both about the container.
- **Do not pipe it through `tail`.** The per-module verdicts stream but the summary is at
  the TOP; `| tail -30` discards every verdict before the alphabetical tail and leaves
  only `SKIPPED … (red dependency: …)` lines, which read as a corpus-wide failure. Cost a
  15-minute re-run.

**What to do instead when the branch touches few files.** Verify the changed module's
actual import cone from source. `LEAN_PATH` with a scratch dir FIRST, rebuild each QOU
dependency from source into it, then compile the changed file against that. For a module
whose only QOU import was one file this was **55 s + 5 s** against an hour of sweep, and
it is the stronger claim — an `exit 0` against the restored cache is a statement about
the snapshot, this one is about the source. Mind the partial-overlay rule already in this
file: the scratch root captures the namespace it contains, so it must hold every
`QOU.<Ns>.*` module the file imports.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
