---
$schema: folio-memory/v1
id: set-image-subset-is-deprecated-at-mathlib-f897ebcf72cd
label: stable
summary: "`Set.image_subset` is deprecated at mathlib `f897ebcf72cd`"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
→ **`Set.image_mono`**, and the signature changed shape: `f` went from an
**explicit** argument to an **implicit** one.

```lean
Set.image_subset : ∀ {α β} {a b : Set α} (f : α → β), a ⊆ b → f '' a ⊆ f '' b   -- old
Set.image_mono   : ∀ {α β} {f : α → β} {s t : Set α}, s ⊆ t → f '' s ⊆ f '' t   -- new
```

So the migration is not a rename alone — **drop the explicit `_` placeholder**:
`Set.image_subset _ hsub` becomes `Set.image_mono hsub`. Leaving the `_` in
gives a confusing arity error rather than a deprecation notice. The deprecation
itself is a **warning**, so it passes `lake build` and only fails a
zero-warnings gate.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
