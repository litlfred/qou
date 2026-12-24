---
# qou-qpzc
$schema: bean/1.0.0
title: Formalise macdonald1995 in Lean (prop:lr-coefficient-hecke, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T11:34:53Z
parent: qou-pcit
---

`prop:lr-coefficient-hecke` (`folio/quantum-observable-universe/mass-theory/lr-coefficient-hecke.ts`) is provedIn **macdonald1995**: Ch. I, §9 (Littlewood–Richardson rule and Yamanouchi skew-tableau count); q-invariance of parabolic restriction multiplicities for semisimple H_n(q) via Tits's deformation theorem in geckpfeiffer2000, Ch. 7.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.LRCoefficientHecke`

## Done when

Lean proves the statement macdonald1995 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Checked, still open: for general shapes only the vanishing laws and the commuting embeddings are proved; the restriction multiplicity is compared with the tableau count only for H_3.

## 2026-12-22 — closed as a duplicate (thread "Probe lattice stiffness and anisotropy")
Same block `prop:lr-coefficient-hecke` and same source as qou-kolg, which is completed. On main 25651c4f38 the block's lean.ref is ref: "qou:QOU.MassTheory.HeckeBranchingLR.hecke_littlewood_richardson_branching" with validation "leanok". Nothing left for this twin.
