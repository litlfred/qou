---
# qou-i8u9
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:q-gaussian-obstruction-at-q0 (provedIn bozejko-speicher1991)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-16T22:55:19Z
---

Block `prop:q-gaussian-obstruction-at-q0` (folio/quantum-observable-universe/quantum-observable-universes/q-gaussian-obstruction-at-q0.ts) is provedIn `bozejko-speicher1991` (Thm. 1–2 (Fock-space positivity of the q-commutation relations holds iff −1 ≤ q ≤ 1; Touchard crossing moments and q-Hermite three-term Jacobi coefficients [k]_q; Hamburger Hankel criterion in simon1998)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-i8u9"]`.

The block's lean.ref today is `qou:QOU.MassTheory.qGaussianObstructionAtQ0`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-16 — Closed in PR #15313
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15313`.
