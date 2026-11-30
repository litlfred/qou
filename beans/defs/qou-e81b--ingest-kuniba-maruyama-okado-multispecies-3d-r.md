---
# qou-e81b
title: 'Ingest Kuniba-Maruyama-Okado (multispecies TASEP / tetrahedron eq / stochastic R) for nu_q B* (iv) d=3 test'
status: todo
type: task
priority: low
created_at: 2026-11-30T14:20:00Z
updated_at: 2026-11-30T14:20:00Z
parent: qou-ff5v
---

Parked by the owner (card tap "Park it", 2026-11-30). Sources unreachable from session
session_01EucfRn1kiBwRDhYd5QQjgD (arXiv + paper search empty). Ingest under
skills/local/document-intake.md: KMO "Multispecies TASEP and the tetrahedron equation"
(arXiv 1509.09018), Kuniba-Mangazeev-Maruyama-Okado "Stochastic R matrix for U_q(A_n^(1))"
(Nucl. Phys. B 913, 2016), or Kuniba's book "Quantum Groups in Three-Dimensional Integrability" (2022).
Then test exactly (memo docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md §8):
(1) threshold lumpability for the KMO multi-species zero-range processes;
(2) whether a stochastic process on a genuinely 3-D lattice can be built from the 3-D R.
No fitting; scope (a)/(b) per corpus-grep-checklist.

## Source route (relayed by nu_q lead, 2026-11-30 ~13:41Z)
export.arxiv.org serves PDFs: https://export.arxiv.org/pdf/<id>. Ids: 1506.04490, 1509.09018, 1511.09168, 1602.04574, 1602.00764, 1604.08304. Ingest: cat-harness-tools/scripts/pdf-structure.py <pdf> --outdir library; licence.json by hand from the abs page; PDFs stay out of the repo. Still parked (owner "Park it"); do not start without an owner un-park.
