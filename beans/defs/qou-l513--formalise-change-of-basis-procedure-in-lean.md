---
# qou-l513
$schema: bean/1.0.0
title: Formalise in Lean the cited change-of-basis reduction procedure prop:change-of-basis (provedIn dieudonne1973)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-15T18:00:00Z
updated_at: 2026-12-22T18:35:31Z
parent: qou-pcit
---

Block `prop:change-of-basis` (folio/leitner2005-formal-groups/deformations-and-ga/change-of-basis.ts) is provedIn `dieudonne1973` (Ch. II, §2) as cited in Proposition 5.1.3 of `leitner2005`. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block carries `tracking: ["qou-l513"]`.

The block's `lean.ref` (`leitner2005:Leitner2005.Thesis.DistMultBasis.multiplicativeBasis`) already proves over any commutative ring of characteristic $p$ that the ordered products $\delta^I_<$ form a $k$-basis of $\mathrm{Dist}(G)$ via triangularity (`mulBasis_hasLead` with leading coefficient $J!_p$ matching settled Erratum E5.5); the explicit iterative reduction procedure in lines 5–14 of `change-of-basis.md` is not yet formalised as an executable/terminating function.

## Done when

A sorry-free ring-first Lean declaration (`-DautoImplicit=false`, exit 0) formalises the iterative basis-conversion procedure of Proposition 5.1.3 (with the settled Erratum E5.5 divisor $J!_p$) alongside `DistMultBasis.multiplicativeBasis`, and `prop:change-of-basis` points its `lean.ref` at the combined theorem with a passing `proof-narrative-lean-equiv` review; or the owner rules the existing `multiplicativeBasis` + citation sufficient.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed; formalising the reduction as a terminating Lean procedure beside `multiplicativeBasis`.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): proved: `Leitner2005.Thesis.ChangeOfBasis.change_of_basis` (standard axioms only). Also found: the thesis Lean files that opened `QOU.FormalGroups` had not compiled since the namespace rename of 2026-12-05 (6592ea867); repaired in the same local branch lane2-change-of-basis, patch in /mnt/project-files/change-of-basis-2026-12-22/. Needs an owner card before a PR.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:change-of-basis is `Leitner2005.Thesis.ChangeOfBasis.change_of_basis`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
