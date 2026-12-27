---
$schema: folio-memory/v1
id: x-aut-x-silently-loses-the-group-structure
label: trap
summary: "`(x : Aut X)` silently loses the group structure"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`CategoryTheory.Aut X` is a plain `def` for `X ≅ X`, so a type ascription
UNFOLDS it and you lose the `Group` instance:

```lean
(β_ V V : Aut (V ⊗ V)) ^ 2     -- failed to synthesize OfNat (V ⊗ V ≅ V ⊗ V) 1
show Aut (V ⊗ V) from β_ V V   -- works
```

Useful once you are there: `(f * g).hom = g.hom ≫ f.hom` and
`(1 : Aut X).hom = 𝟙 X` are both `rfl` (confirmed by `exact?`), so a
categorical equation and its group form are interchangeable by
`congrArg Iso.hom` after `pow_two`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
