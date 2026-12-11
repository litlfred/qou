---
# qou-l5kl
$schema: bean/1.0.0
title: Remark interpreting 0906.1500v4.pdf at folio/quantum-observable-universe/lean/QOU/OneLoopEdgeLa…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:01Z
updated_at: 2026-11-24T13:03:55Z
parent: qou-aqfj
---

Record why the refutation in qou-fl4t is a defect of the |det J| route and not of the torsion itself: the adjoint torsion is a well-defined invariant with an independent CW-level computation, so the negative is scope-(a) (this construction, as computed, is not invariant) and not scope-(b) (the quantity does not exist). Prevents the refutation from over-narrowing the search.

**From the source**
- Theorem 14 + eq. (32), §8, p.23 — Duality with sign: Delta^{phi (x) Ad.rho}_{E_L}(t^{-1}) = (-1)^b * Delta^{phi (x) Ad.rho}_{E_L}(t) for a link exterior with b boundary components (sign term epsilon = (-1)^{b(b-1)/2} computed in Prop. 16).
  Use here: A proved bar-involution (t -> t^{-1}) parity law for the torsion polynomial, with the parity set by the component count b. QOU's bar-even/bar-odd bookkeeping is currently asserted per-object; this is an external, proved instance of exactly that symmetry on an object the corpus already computes, and it is a falsifiable constraint on any candidate torsion polynomial the corpus produces.

Source: `library/arxiv-0906.1500v4/0906.1500v4.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-0906.1500v4/  ->  [dubois-yamaguchi2012]
  Twisted Alexander invariant and non-abelian Reidemeister torsion for hyperbolic three-manifolds

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [dubois-yamaguchi2012] as the citation key when you do it.


## 2026-11-22 — remark drafted, PR #9127

Remark block written on branch claude/library-remarks-2026-11-22, draft PR https://github.com/litlfred/qou/pull/9127 (issue #9121). Locators read from the held PDF. Stays open until the PR merges.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): adjoint-torsion-derivative-duality-prior-art.{md,ts} (Dubois-Yamaguchi derivative & signed duality scope) landed in mass-theory in merged PR #9184 (0e24284364a / dc8919ec7a3).
