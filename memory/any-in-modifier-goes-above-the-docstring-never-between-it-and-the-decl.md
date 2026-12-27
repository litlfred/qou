---
$schema: folio-memory/v1
id: any-in-modifier-goes-above-the-docstring-never-between-it-and-the-decl
label: trap
summary: "ANY `… in` modifier goes ABOVE the docstring, never between it and the declaration"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Third instance this sweep, once each for `set_option … in`, `open … in`, and
`omit … in`. All three produce the same shape of parse error naming whatever
token follows:

```
error: unexpected token 'omit'; expected 'lemma'
error: unexpected token '/--'; expected 'lemma'
```

Correct:

```lean
omit [CommRing R] in
/-- docstring -/
theorem foo …
```

The second spelling of the error is the one that misleads — `unexpected token
'/--'` reads as a broken docstring, and the actual defect is a modifier placed
after it. Same root cause when a docstring is left orphaned by a deleted
declaration; check what precedes the docstring, not just the docstring.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
