---
# qou-e81b
$schema: bean/1.0.0
title: 'Ingest Kuniba-Maruyama-Okado (multispecies TASEP / tetrahedron eq / stochastic R) for nu_q B* (iv) d=3 test'
status: completed
type: task
priority: low
created_at: 2026-11-30T14:20:00Z
updated_at: 2026-11-30T17:50:00Z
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

## 17:45Z un-parked (owner "Un-park (Rec.)", relayed) and done on PR #10501 (head acba33ca2)
Sources read from library/ (#10507). Memo §11 pre-registration, §12 results. T1 n-TAZRP: top classes lump onto 1-species TAZRP, bottom classes do not; T1b 1-TAZRP uniform stationary, J = rho + rho^2 (1-D). T2a 3-D R (3.7) transcription verified (R^2 = 1, q = 0 bijection). T2b pre-registered 2-cycle prediction PARTLY FAILED (negative only for q > 1). T2c (post-registration): block (1,1) diagonal (q, -q), so the 3-D R is stochastic in no gauge for any real q != 0 (Lean KMOThreeDRGauge.lean). T3: no viscosity on u in physical space. Open (scope a): affine combinations a + bR; the 3-D L-operator. Awaiting review.

## 17:55Z 3-D L-operator (owner "Test the 3-D L-operator")
Pre-registered memo §13 (4abb8c7ef); results §14. Transcription checked against the tetrahedron equation (3.12) with a negative control. L and M blocks have diagonal (d, -d), so they are stochastic in no gauge for any real q != 0 (Lean lblock_no_stochastic_gauge); trace 0, det -1; permutation at q = 0. No viscosity on u. PR #10501 head ded02a8ef.

## 18:00Z owner closed item (iv) as a recorded negative ("Close as negative (Recommended)"). Work complete on PR #10501; awaiting owner review and merge (never self-merged). The bean closes on merge.

## 17:50Z completed
Owner closed item (iv) as a recorded negative ("Close as negative (Rec.)"). PR #10501 merged (9ce2f7ad7, at head 4abb8c7ef). The L-operator results and the closing ruling are in follow-up draft PR #10512 (head 367f549e7). Not pursued: the affine a*1 + b*R / b*L loophole (scope (a)).
