---
# qou-ghg3
$schema: bean/1.0.0
title: 'Cite cspaper.pdf at conj:binding-qbeta-complex-volume'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:21Z
updated_at: 2026-10-10T07:26:04Z
parent: qou-19m0
---

conj:binding-qbeta-complex-volume and the notation register both present fraktur-V as the analogue of the Neumann-Zagier complex volume; the simplicial Rogers-dilogarithm formula that makes that object computable comes from here and is uncited.

**From the source**
- Theorem 1 — For any solution of the combinatorial system, the complex volume V(M) = Vol(M) + i CS(M) of an ideally triangulated hyperbolic 3-manifold is a sum of Rogers dilogarithms of the tetrahedron parameters, up to a constant alpha depending on the solution.
  Use here: The simplicial formula the corpus's complex-volume analogy is modelled on, and the concrete link between the folio's Rogers face and its hyperbolic-volume face; currently the analogy is stated with only neumann-zagier1985 behind it.

Source: `library/cspaper/cspaper.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/cspaper/  ->  [neumann-cspaper]
  Combinatorics of triangulations and the Chern-Simons invariant for hyperbolic 3-manifolds

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [neumann-cspaper] as the citation key when you do it.


## 2026-10-10 — pointer

Tracked under carrier M14 (qou-9w2m) of epic `qou-d8c7` "Mass endomorphism" (issue litlfred/qou#7547). Parent and status unchanged; the epic body lists what is still open for this item and where it sits in the attack-vector catalogue.

## 2026-10-10 — Done in issue litlfred/qou#7552: `binding-qbeta-complex-volume.md` now cites `\cite{neumann-zagier1985}` for V(K)=Vol+iCS and `\cite[Thm.~1]{neumann-cspaper}` for the simplicial Rogers-dilogarithm formula (source: library/cspaper sec-001, p. 245). Key added to the .ts cites.
