---
# qou-ue8e
$schema: bean/1.0.0
title: 'Cite 2203.17029v1.pdf at conj:qdifference-kernel-prolongation-symbol'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:18Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

conj:qdifference-kernel-prolongation-symbol reasons about q-Borel normalisation, connection matrices and Newton-polygon slopes with no reference for the q-difference-module framework.

**From the source**
- Thm 1.6(a) and Thm 1.7(a) (Sec 1.5) — For the Chern-Simons q-holonomic modules the monodromy matrix M(t,lambda,mu,q)=V^{-1}U is unipotent (resp. -1/1 diagonal) with the single non-trivial entry M_{2,1} an explicit ratio/product of Jacobi theta functions theta(qt;q)theta(t*lambda;q)....
  Use here: Gives a closed-form theta-function expression for the connection/monodromy matrix entries in exactly the class the qlift Route-B probe measured numerically as 'connection-matrix theta-growth q^{m^2/4}'. The probe's empirical growth exponent can be checked against these theta entries instead of being left as a numeric observation.
- Sec 2.2 (algorithm for a fundamental matrix), Sec 2.3 (q-Borel and q-Laplace transforms), Sec 2.5 (duality) — An effective construction of fundamental solution matrices at 0 and infinity for modular q-holonomic modules, with q-Borel/q-Laplace resummation and a duality theory for the module.
  Use here: The authorNotes on conj:qdifference-kernel-prolongation-symbol record that the surviving well-posed form of the kernel lives on the q-Borel (Gevrey-normalised) transform with predicted depth 2. This section is the citable source for that transform and for the fundamental-matrix construction the Door-i..Door-v analysis manipulates.

Source: `library/arxiv-2203.17029v1/2203.17029v1.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2203.17029v1/  ->  [garoufalidis-wheeler-modular]
  Modular q-holonomic modules

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [garoufalidis-wheeler-modular] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
