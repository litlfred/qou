---
# qou-vs34
$schema: bean/1.0.0
title: Formalise in Lean the cited result prop:macdonald-hook-telescope (provedIn wenzl1988)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T18:35:31Z
parent: qou-pcit
---

Block `prop:macdonald-hook-telescope` (folio/quantum-observable-universe/mass-theory/macdonald-hook-telescope.ts) is provedIn `wenzl1988` (Thm. 3.4 and Cor. 3.5 (two-variable hook-content closed form for Ocneanu–Markov trace weights y_λ(q,z); Schur principal specialisation and Frobenius identity p_1^n = Σ f^μ s_μ in macdonald1995, Ch. I, §3, Ex. 1–3 and stanley1999, Ch. 7)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-vs34"]`.

The block's lean.ref today is `qou:QOU.BraidsAndKnots.macdonald_hook_telescope`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed: the generic-X telescope by interpolation.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): proved for every X over any commutative ring with unit hook denominators: `BraidKnotOctonion/HookContentTelescope.lean`, `sum_dim_hookContent`, `ocneanuWeight_eq_hookContent`, `sum_dim_ocneanuWeight` (standard axioms only). Local branch lane2-cited-results, patch in /mnt/project-files/cited-results-2026-12-22/; waiting for the owner's card before a PR.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): the owner tapped "Open it" (DR-1163), issue #17098. The PR opens after #17092 merges.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:macdonald-hook-telescope is `QOU.SchurWeyl.HookContentTelescope.sum_dim_hookContent`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
