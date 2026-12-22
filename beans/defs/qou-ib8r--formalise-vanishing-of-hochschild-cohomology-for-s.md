---
# qou-ib8r
$schema: bean/1.0.0
title: Formalise vanishing of Hochschild cohomology for separable algebras in Lean (prop:gb-spectral-sequence, provedIn weibel1994)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T15:18:38Z
updated_at: 2026-12-22T20:49:22Z
parent: qou-pcit
---

prop:gb-spectral-sequence (folio/quantum-observable-universe/mass-endomorphism/gb-spectral-sequence.ts): after qou-qek8 and qou-6ks0 the pages, convergence and the first page are proved (QOU.BraidKnot.gb_spectral_sequence_converges). Only HH^k(A) = 0 for k >= 1 when A is separable stays cited (weibel1994 §9). Found 2026-12-22, round-5 lane cited-blocks-not-checked (log qou-sfms): no open bean covered it. Size: moderate. The block already has the Hochschild cochain complex, and a separability idempotent gives a contracting homotopy in positive degrees, ring-first, with no quotients. Estimate a few hundred lines.

## Done when

A ring-first Lean theorem proves that the Hochschild cohomology of an algebra with a separability idempotent vanishes in degrees k >= 1, in the complex the block uses, the block's lean.ref covers it, and validation is leanok.

## 2026-12-22 — claimed by "Reconcile the compute and accuracy backlog"; owner card posted (recommended: prove it now).

## 2026-12-22T17:33:31Z — superseded: already on main
MathlibExt/HochschildSeparableVanishing.lean (separable_hochschild) proved this before the bean was filed; my coordinate version duplicated it and was dropped. PR #17426 points prop:gb-spectral-sequence at it and adds hecke_hhCohom_succ_subsingleton for H_{n+1}(q). Completed when #17426 merges.

## 2026-12-22 — completed
PR https://github.com/litlfred/qou/pull/17426 merged 20:48Z: HH_n(H_n(q)) = 0 for n ≥ 1 over a commutative ring (hecke_hh_succ_subsingleton), and gb-spectral-sequence repointed at the cohomology proof. (session_01Qmmkt5ZMWZazqDu6gwQaua)
