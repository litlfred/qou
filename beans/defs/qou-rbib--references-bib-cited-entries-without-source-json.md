---
# qou-rbib
$schema: bean/1.0.0
title: 'references.bib: 4 cited entries have no source JSON; check-references-bib --write cannot reproduce main'
status: completed
type: task
priority: normal
parent: qou-pcit
tags:
    - bibliography
    - generated-files
created_at: 2026-12-11T14:10:00Z
updated_at: 2026-12-22T16:52:00Z
related: [qou-h0v1]
---

Found by the merge steward on 2026-12-11 while resolving #13377 (issue #13427).

`bun run scripts/check-references-bib.ts --write` cannot reproduce main's `references.bib`. Four entries that blocks cite have no CSL-JSON source under `folio/references/` and no line in the `folio/schema/references.ts` ORDER list: `kauffman-lins1994` (6 citing files), `difrancesco-golinelli-guitter1997` (2), `biedenharn1953` (2), `elliott1953` (2). A full regeneration drops them. (#13377 also added the two ben-zvi-brochier-jordan2018 sources that main was missing from ORDER.)

Next: add verified CSL-JSON sources for the four entries, list them in ORDER where the bib places them, and confirm that `check-references-bib.ts --write` is a no-op on main.

- 2026-12-15 15:47Z (round 3 slice 04, carriers thread, relayed by manager):
- qou-rbib: The original four entries are resolved; each now has a source JSON and an ORDER entry. Two new problems turned up:
  - check-references-bib.ts can no longer regenerate. 50 extracted references, folio/references/arxiv-1805.06739v2.sec-*.json, were added by PR #14633 (da2c22657) and are not in ORDER.
  - Even with those set aside, references.bib has drifted from the sources. jackson1999 and matheron1975 differ. lawler-limic2010, spitzer1976 and dlmf-ch10 are in the bib with no source and no citer.
  Left to the lanes that are editing these files. The bean stays open.

- 2026-12-22 16:52Z (lattice-stiffness thread): done on main 63191e01e9. `bun scripts/check-references-bib.ts` prints "✓ references.bib matches folio/schema/references.ts", and `--write` changes only the `% Generated:` timestamp line (1 insertion, 1 deletion). The four original entries, the 50 arXiv section extracts and the drift entries are all resolved. Closed.
