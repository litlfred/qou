---
# qou-q6jg
$schema: bean/1.0.0
title: 'Cite 0305275v1.pdf at rem:knot-complement-group'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:12:40Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

rem:knot-complement-group makes an unsourced claim ('the image of rho characterises the geometric structure') that the rigidity theorem states precisely.

**From the source**
- Thm 4.9 + Thm 4.10 — For a cusped orientable 3-manifold M and any rho: pi_1(M) -> Isom^+(H^3), all pseudo-developing maps give the same volume (so vol(rho) is well-defined), and vol(rho) equals the straightened volume — i.e. it can be computed by straightening ANY ideal triangulation of M and summing tetrahedron volumes.
  Use here: prop:thurston-volume-additivity asserts triangulation-independent additivity of volume over an ideal triangulation; Thm 4.10 is the theorem that licenses 'any triangulation' in the cusped, representation-valued setting rather than only for the complete structure.
- Rigidity theorem (§ following Thm 5.1) — If M is hyperbolic and vol(rho) = vol(M), then rho is discrete and faithful.
  Use here: This is the precise form of rem:knot-complement-group's unsourced claim that 'the image of rho characterises the geometric structure': volume maximality singles out the geometric representation. Also the sharp statement behind the corpus's repeated 'Mostow rigidity locks the volume' framing.

Source: `library/arxiv-math-0305275v1/0305275v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-math-0305275v1/  ->  [francaviglia2003]
  Hyperbolic volume of representations of fundamental groups of cusped 3-manifolds

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [francaviglia2003] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
