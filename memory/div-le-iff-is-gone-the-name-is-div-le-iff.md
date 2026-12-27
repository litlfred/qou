---
$schema: folio-memory/v1
id: div-le-iff-is-gone-the-name-is-div-le-iff
label: stable
summary: "`div_le_iff` is GONE; the name is `div_le_iff₀`"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Measured 2026-09-05, `QOU/Hecke/GeometricTailBound.lean`:
`error(lean.unknownIdentifier): Unknown identifier 'div_le_iff'`. Not deprecated
— **absent**, with no alias to warn you. A `grep` of the whole Mathlib checkout
for a deprecation of the unprimed name returns nothing.

```
-- Mathlib/Algebra/Order/GroupWithZero/Unbundled/Basic.lean:1100
lemma div_le_iff₀ (hc : 0 < c) : b / c ≤ a ↔ b ≤ a * c
```

So `rw [div_le_iff hpos]` → `rw [div_le_iff₀ hpos]`. Expect the `₀` family
generally: these moved to the `GroupWithZero` hierarchy in this era.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
