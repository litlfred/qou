---
# qou-esvm
$schema: bean/1.0.0
title: 'SM gap (L1): graded Molien/Hilbert series with Weyl integration for SU(2), SU(3)'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:49Z
updated_at: 2026-12-16T16:28:06Z
parent: qou-4iop
---

## Gap
Only the torus slice is built. Missing: graded character of Sym^n, the Hilbert series as a power series, Weyl integration and character formulas for SU(2) and SU(3), the non-abelian invariant ring. PR 14063 adds Weyl integration on weight lists.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/MathlibExt/WeylSU3.lean (PR 14063); class CatalogueIsInvariantBasis

## What would discharge it
Finish the layer, compute one-generation counts (d = 5: 2, d = 6: 84 with conjugates and derivatives, arXiv:1512.03433) and compare with the catalogue. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Count SM operators by Hilbert series (Opus)](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuAAgohQm5yeWV2PU3xoYCcp)

## Source
PR 14055 §8 L1; PR 14063. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main (source PRs 14055/14058/14062/14063/14071 are open, not merged). Owner-gated math; grouped on a theme card in sm-closure-cards/.


- Closed via PR #15225 merged onto `origin/main @ 4c0a8491d8b` (2026-12-16T16:28:06Z).
