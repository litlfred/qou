---
# qou-ypge
$schema: bean/1.0.0
title: 'Cite 1611.03697v5.pdf at conj:stokes-dt-bps-bridge'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:13Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

conj:stokes-dt-bps-bridge names Omega_DT without a source that defines it as Stokes/RH data; Defn 2.1-2.3 supplies that, and Thm 3.2 supplies the solvable-case precedent.

**From the source**
- Defn 2.1-2.3 + §2.5 eq. (8), §2.7 — A BPS structure (Z, Gamma, Omega) has active rays with DT(l) = -sum_{Z(gamma) in l} DT(gamma)·x^gamma and an associated BPS automorphism S(l) in Aut(T); 'integral' BPS structures are those with all Omega(gamma) in Z.
  Use here: The precise mathematical definition of the Omega_DT that conj:stokes-dt-bps-bridge equates with the Stokes constant, including the integrality that the folio's A_omega route relies on when it reads the Stokes matrix entry as a count.
- Thm 3.2 + Thm 3.4 — For an uncoupled finite BPS structure the associated Riemann-Hilbert problem has a unique solution, written explicitly as products of gamma functions; the resulting tau-function is given explicitly by the Barnes G-function.
  Use here: A worked case where DT data determines Stokes data uniquely — the strongest available precedent for the direction the folio's bridge conjecture asserts. Cite as the mathematical status of the bridge in the solvable case; the folio's knot BPS structures are not shown to be uncoupled, so this is context, not a discharge.

Source: `library/arxiv-1611.03697v5/1611.03697v5.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1611.03697v5/  ->  [bridgeland2016]
  RIEMANN-HILBERT PROBLEMS FROM DONALDSON-THOMAS THEORY

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [bridgeland2016] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
