---
# qou-xx66
$schema: bean/1.0.0
title: Formalise in Lean the cited result lem:nucleon-borromean-topology (provedIn thurston1978)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T17:27:50Z
parent: qou-pcit
---

Block `lem:nucleon-borromean-topology` (folio/quantum-observable-universe/mass-theory/nucleon-borromean-topology.ts) is provedIn `thurston1978` (Ch. 6: the Gromov norm, hence the hyperbolic volume, of a Seifert-fibred link complement such as the Hopf link's is 0). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-xx66"]`.

The block's lean.ref today is `qou:QOU.MassTheory.nucleon_borromean_topology`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.


## Plan (owner card 2026-12-22 17:26Z 'Torsion PR, then Thurston')
Layers, each its own module: (a) S³ ∖ Hopf ≃ₜ Circle × Circle × Ioo 0 1, (z,w) ↦ (z/|z|, w/|w|, |z|²); (b) z ↦ z^d on Circle is a d-sheeted IsCoveringMap. Mathlib (pinned 2025-10-14) has no covering-map constructions at all, so (b) needs the general fact that the quotient by a free action of a finite group on a Hausdorff space is a covering, plus Circle/μ_d ≃ Circle; (c) hypothesis class CoverMultiplicativeVolume (Gromov–Thurston, cited) and Vol(S³∖Hopf) = 0 from V = d·V for d = 2.

## Closed 2026-12-22
Evidence: PR #17506 merged into litlfred/qou (owner card taps in docs/coordination/owner-rulings.md).
