---
# qou-45cr
$schema: bean/1.0.0
title: Formalise the TL Bratteli walk as a process and its almost-sure infinite reversals
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T19:30:00Z
updated_at: 2026-12-14T23:38:54Z
parent: qou-rtxm
---

`prop:tl-bratteli-walk` item 4 says a path of the Temperley-Lieb Bratteli walk reverses infinitely often almost surely. Lean now proves the deterministic input, `p_down_ge`: for $q > 1$, $p_\downarrow(n) \ge 1/[2]^2$ for all $n \ge 1$ (bundled in `QOU.Core.QStepIdentities.tl_bratteli_walk`, branch `claude/lean-backing-stoch-fluid-1207`). The almost-sure step is cited to Mathlib's Levy Borel-Cantelli `MeasureTheory.ae_mem_limsup_atTop_iff`, not formalised for this walk.

## What is missing

Define the walk as a Markov chain on the two-row Bratteli diagram (a filtration and the down-step events), show the conditional probability of a down step at time $k$ is $p_\downarrow(n_k)$, and apply `ae_mem_limsup_atTop_iff` with the uniform bound.

## Done when

A sorry-free Lean theorem states that almost every path has infinitely many down steps, and the block's ref or narrative cites it.

## 2026-12-22: claimed
Thread "Work the backlog, lane 1 of 3 (evening)".

Closed 2026-12-22, met on main: `QOU.Core.QStepIdentities.BratteliProcess.tl_bratteli_walk_statement` (TLBratteliWalkReversals.lean, from bean qou-lkpr) proves the almost-sure statement and is the lean.ref of the block.
