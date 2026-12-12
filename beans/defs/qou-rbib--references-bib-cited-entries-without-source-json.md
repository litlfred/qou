---
# qou-rbib
$schema: bean/1.0.0
title: 'references.bib: 4 cited entries have no source JSON; check-references-bib --write cannot reproduce main'
status: todo
type: task
priority: normal
parent: qou-pcit
tags:
    - bibliography
    - generated-files
created_at: 2026-12-11T14:10:00Z
updated_at: 2026-12-11T14:10:00Z
related: [qou-h0v1]
---

Found by the merge steward on 2026-12-11 while resolving #13377 (issue #13427).

`bun run scripts/check-references-bib.ts --write` cannot reproduce main's `references.bib`. Four entries that blocks cite have no CSL-JSON source under `folio/references/` and no line in the `folio/schema/references.ts` ORDER list: `kauffman-lins1994` (6 citing files), `difrancesco-golinelli-guitter1997` (2), `biedenharn1953` (2), `elliott1953` (2). A full regeneration drops them. (#13377 also added the two ben-zvi-brochier-jordan2018 sources that main was missing from ORDER.)

Next: add verified CSL-JSON sources for the four entries, list them in ORDER where the bib places them, and confirm that `check-references-bib.ts --write` is a no-op on main.
