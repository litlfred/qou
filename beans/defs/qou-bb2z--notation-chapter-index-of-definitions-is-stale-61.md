---
# qou-bb2z
$schema: bean/1.0.0
title: 'Notation chapter: index of definitions is stale (61 undefined references)'
status: todo
type: bug
created_at: 2026-12-22T22:53:12Z
updated_at: 2026-12-22T22:53:12Z
---

notation/definition-index.md is never regenerated: folio-assistant-sci pipeline/generate-index.ts writes index-of-definitions/definition-index.md instead. On main e279a1d it has 92 rows naming labels no block has; regenerated it would have 1,945 rows, all resolving. Owner card pending (thread Catch unresolved value tokens in rendering). Remaining 4 undefined refs: conj:gravitational-coupling and named-choice-n43 in the introduction; 2 orphan blocks in the index.
