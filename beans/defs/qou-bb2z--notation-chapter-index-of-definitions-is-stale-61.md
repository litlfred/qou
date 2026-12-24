---
# qou-bb2z
$schema: bean/1.0.0
title: 'Notation chapter: index of definitions is stale (61 undefined references)'
status: completed
type: bug
created_at: 2026-12-22T22:53:12Z
updated_at: 2026-12-24T11:41:00Z
---

notation/definition-index.md is never regenerated: folio-assistant-sci pipeline/generate-index.ts writes index-of-definitions/definition-index.md instead. On main e279a1d it has 92 rows naming labels no block has; regenerated it would have 1,945 rows, all resolving. Owner card pending (thread Catch unresolved value tokens in rendering). Remaining 4 undefined refs: conj:gravitational-coupling and named-choice-n43 in the introduction; 2 orphan blocks in the index.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PRs #17770 (`b7b8dc177b0`, closes #17769) and #17880 (`923d52f0e23`, closes #17879): `folio/quantum-observable-universe/notation/definition-index.md` is regenerated (2,061 lines / 1,945 rows) and all 4 remaining broken references are fixed (0 undefined refs).
