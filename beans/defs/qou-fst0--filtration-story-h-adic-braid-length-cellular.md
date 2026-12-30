---
# qou-fst0
$schema: bean/1.0.0
title: 'Filtration story: disconnected pieces that come together at higher filtration (h-adic, braid-length, cellular)'
status: in-progress
type: epic
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-17T13:37:44Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-stm0
---

Owner, 2026-12-17, verbatim: "work filtration story. keep chipping away"; idea: "we may have disconnected graphs that come together at higher filtration"; follow-up: "can we prove iteratively all L?"

Audit: docs/audits/2026-12-17-filtration-story.md. Worker session_01EucfRq5DQ2E9WYR3PV4nNj; coordinator session_01EucfRmMzrEARLFNgZfhwsQ. Split with the N-table worker: N18 and the Cal_q register rows stay there.

Precise statement: in the Hecke algebra filtered by powers of h = q - q^-1, degree 0 is the permutation, degree 1 the pairwise linking numbers, degree 2 the Milnor triple linking number; the Borromean braid is 1 at degrees 0 and 1 and first differs at degree 2; a trace first sees it at h^4.

Children: qou-fst1 (first PR), qou-fst2 (census b0/Brunnian predicates), qou-fst3 (degree 1 = linking numbers, all L), qou-fst4 (h^4 quadratic law, all L), qou-fst5 (TL5 wall-number filtration), qou-fst6 (braid relation for the transfer step), qou-fst7 (four strands).

## 2026-12-25 — epic goal re-checked, stays open (thread "Drain work items on epics")
All listed children are closed. The owner's directive is open-ended ("keep chipping away", "can we prove iteratively all L?"), so this is not done just because no children are left. The next step is a child bean for the all-L statements that are still open.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).
