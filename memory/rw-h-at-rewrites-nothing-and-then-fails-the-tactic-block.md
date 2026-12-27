---
$schema: folio-memory/v1
id: rw-h-at-rewrites-nothing-and-then-fails-the-tactic-block
label: trap
summary: "`rw [h] at *` rewrites nothing and then fails the tactic block"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Same file, same run:

```
Tactic `rewrite` failed: Did not find an occurrence of the pattern
⊢ (1 - x)⁻¹ < C
```

The pattern was `tail_eq`'s LHS `(1-x)⁻¹ - (1+x)`, which occurs in **no**
hypothesis and not in the goal — the goal has `(1-x)⁻¹` alone. `at *` reads as
"apply wherever it fits" but is "apply everywhere, and fail if it fits nowhere".

The fix is not a better rewrite target — it is to stop rewriting. Build the
equation you actually want with `have`, then finish linearly:

```lean
have hinv : (1 - x)⁻¹ = (1 + x) + x ^ 2 / (1 - x) := by
  have h := tail_eq (x := x) (ne_of_lt h1); linarith
```

`linarith` treats `(1-x)⁻¹` and `x^2/(1-x)` as atoms, so re-arranging an
identity into the shape you need is free.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
