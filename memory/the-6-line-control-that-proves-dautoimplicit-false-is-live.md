---
$schema: folio-memory/v1
id: the-6-line-control-that-proves-dautoimplicit-false-is-live
label: stable
summary: "the 6-line control that PROVES `-DautoImplicit=false` is live"
createdAt: 2026-09-13
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
A bare `lean` is a **weaker** check than `lake build`: it does not read the
lakefile, so `autoImplicit` stays at Lean's default `true` while both lakefiles
set it `false`, and an unbound identifier is silently auto-bound instead of
erroring. Don't take that on trust in a new container — it is a 10-second
two-sided control, and `scripts/lean-direct-env.sh` does **not** set the flag
for you:

```lean
import Mathlib.Algebra.Ring.Defs
theorem ctl (x : Unbound) : x = x := rfl   -- `Unbound` declared nowhere
```

Measured here: bare `lean` **exit 0**; `lean -DautoImplicit=false` **exit 1,
`Unknown identifier `Unbound``**. Always pass `-DautoImplicit=false -s 65536`
(the `-s` mirrors the paper lakefile's `moreLeanArgs`; one generated module
overflows the default stack and aborts as a bare exit 134 with no source error).

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
