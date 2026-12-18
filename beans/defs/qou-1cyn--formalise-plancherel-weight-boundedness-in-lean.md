---
# qou-1cyn
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:plancherel-weight-boundedness (provedIn geckpfeiffer2000)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-15T13:36:00Z
---

Block `prop:plancherel-weight-boundedness` (folio/quantum-observable-universe/mass-theory/plancherel-weight-boundedness.ts) is provedIn `geckpfeiffer2000` (Tits deformation theorem: split semisimple H_n has irreducibles V_λ with Σ_λ (dim V_λ)² = dim H_n = n!). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-1cyn"]`.

The block's lean.ref today is `qou:QOU.BraidKnot.plancherel_weight_boundedness`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-15: PR #14722

The old ref was a wrapper (PlancherelDistribution carries the bounds). PR #14722 proves `QOU.SchurWeyl.plancherel_weight_boundedness_hecke` from main's ring Wedderburn split and RSK–Burnside: bijective block map with blocks of size d_λ, d_λ² ≤ n!, Σ d_λ² = n! (n!-multiplied form for the divided-power ratchet). Issue #14721. Closes when #14722 merges.

## 2026-12-15 13:35Z: done

PR #14722 merged.
