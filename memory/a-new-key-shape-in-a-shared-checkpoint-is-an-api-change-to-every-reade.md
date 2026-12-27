---
$schema: folio-memory/v1
id: a-new-key-shape-in-a-shared-checkpoint-is-an-api-change-to-every-reade
label: trap
summary: "a new key shape in a shared checkpoint is an API change to every reader of it"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
**Established 2026-09-04, PR #6581, by breaking two probes with my own change.**

Making `bpp_higher_a_resumable_driver` resumable meant banking an in-flight row
cursor into the checkpoint it already used for completed terms, under a new key
suffix `|partial` whose value is a **dict** where every other value is a numeric
string. I excluded those keys in the driver and stopped there. Two sibling
probes read the **same file**, and both die:

    TypeError: cannot create mpf from
      {'next_row': 867, 'acc': '2069.9658...', 'dim': 1638}

Two things generalise:

- **`str.split(sep, maxsplit)` does not raise on an extra field.** The consumers
  do `a, w, lam = k.split("|", 2)`; the fourth field lands inside `lam`, the
  unpack succeeds, and the failure surfaces one line later as a type error that
  names neither the key nor the producer that wrote it. A malformed-key guard
  written as "the unpack will catch it" catches nothing.
- **Find the readers before writing the key, not after.** `grep -rln <basename
  of the state file>` is the whole audit and takes one command. Here it returns
  three files and the producer is one of them.

A shared checkpoint / cache / bank file is an interface. Adding a key namespace
to it is a breaking change to every consumer, exactly like adding a field to a
witness schema.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
