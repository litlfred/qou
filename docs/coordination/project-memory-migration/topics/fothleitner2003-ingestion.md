---
name: fothleitner2003-ingestion
description: Foth–Leitner 2003 (math/0104104) paper-to-Lean ingestion: package, issue, proposed errata awaiting author
metadata:
  type: project
  modified: 2026-12-04T12:00:00.000Z
---

Foth–Leitner, "Geometry of four-vector fields on quaternionic flag manifolds", CMP 238 (2003), arXiv math/0104104v3. Ingested 2026-12-04, issue litlfred/qou#11246, branch claude/project-thread-uitjhr, PR litlfred/qou#11251 (open, not merged).

- PDF restored to public qou with the author's (user's) permission: library/arxiv-math-0104104v3/AUTHOR-PERMISSION.md.
- Lake package fothleitner2003 at folio/fothleitner2003-quaternionic-flags/lean (lib FothLeitner2003), registered in root lakefile, lake-manifest, schemas/lean-packages.ts, qou.json subgraph lean-fothleitner2003.
- Only sorries: FothLeitner2003/Cited.lean (Bruhat normal form [draxl1983], Iwasawa uncited in paper).
- Folio fothleitner2003-quaternionic-flags (in folio.ts) with Errata chapter, done the leitner2005 way (2026-12-04).
- Errata: E3.1 SETTLED by author 2026-12-04, Lemma 3.6 (not 3.4; I miscounted on the card) false, counterexample on R^8. Checked: E4.1 two sp(2) signs; E2.1 ℍ*/[ℍ*,ℍ*]; E-R.1 Draxl 1983. E4.2 SETTLED by author 2026-12-04: Prop 4.2 right, printed g(rho) corrected to (1+rho^2)(1+3rho^4).
- Upstream extractor defects (other repos): pdf-structure.py first-byline-only; math-environments.py misses TeX \newtheorem envs.
- Erratum-pair process (user, 2026-12-04): each erratum is a Lean pair, `<name>_as_printed` (sorry + -- Ref: + -- Erratum:) and `<name>_corrected`/`_false` (proved). The sci side is commit a0491e5 on sci branch claude/project-thread-uitjhr: BPMN paper-erratum-formalisation, paper-importer Phase 4b, checker adapters/paper/lean/erratum-pairs.ts, and the req math-sci-discipline#erratum-pair. It is NOT pushed yet, and waits for sci PR 268 to merge. The Leitner2005 thesis errata are still unpaired (the checker reports them).
- Lean store lean-docs re-rendered 2026-12-04 by merging shards (4643 modules). lean-kg-publish REPLACES the route, so for a partial re-render use lean-kg-ingest into a temp dir, then merge the index and names.
