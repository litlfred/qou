---
$schema: folio-memory/v1
id: mathlib-oleans-split-across-the-two-trees-object-file-does-not-exist-a
label: trap
summary: "MATHLIB oleans split across the two trees; \"object file does not exist\" ≠ absent"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Generalises §2/§6(a) from `QOU/` to **`Mathlib/`**. 2026-09-04: root held
`Mathlib/{Tactic,Data/Real/Sqrt}.olean` but NOT `Algebra/Order/Chebyshev.olean`;
the per-paper tree held Chebyshev but not `Mathlib.Tactic`. Both roots contain a
`Mathlib/` dir, so the **first one on `LEAN_PATH` resolves every `Mathlib.*`
module** and the rest are reported missing. A sibling agent read that error as
*"this Mathlib module is absent from the restored set"*, rewrote a working proof
to route around it, and wrote the false claim into a **source comment and a
commit message** (`67128df5dd`) — the §11 mistake, one library over.
**Fix: `cp -aln` a hardlink UNION mirror of every `.lake/build/lib/lean` from
both trees** (harness §13) — ~0 disk, and both proof routes then compile.
Check the manifests agree on the mathlib rev first; here both were `f897ebcf72cd`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
