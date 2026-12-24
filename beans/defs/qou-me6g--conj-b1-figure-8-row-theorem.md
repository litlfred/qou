---
# qou-me6g
$schema: bean/1.0.0
title: 'Prove or refute conj:b1-figure-8-row-theorem (figure-8 row of the depth correspondence)'
status: completed
type: task
tags:
    - result-completeness
    - conjecture-tracking
created_at: 2026-12-08T00:45:00Z
updated_at: 2026-12-22T15:11:57Z
parent: qou-vwtg
---

folio/quantum-observable-universe/appendix-surreals/b1-figure-8-row-theorem.ts was demoted from prop: to conj: on 2026-12-08 (owner card 2026-12-08, 'Fix all 16 in one math PR'). Its Lean (QOU.AppendixSurreals.B1Figure8RowTheorem.b1_figure_8_row) only returns fields of an uninstantiated context class.

The claim rests on three inputs that this paper does not prove: (1) conj:depth-2-identification-bloch-suslin (tracked by qou-d61q); (2) the trace evaluation: the Markov-trace pairing of the central idempotent e_(2,2) of H_4(q) with Li_2^q(zeta_6), through the Hoefsmit seminormal form, equals 2 D(zeta_6); (3) a formal model of tau_arch and of the quotient P_2/P_1 in which 'generates [Vol(4_1)]' can be stated.

## Done when
Either a Lean proof states and proves the generation statement (with only cited external theorems -- Bloch, Suslin, Borel, Thurston, Murakami--Murakami -- as class hypotheses, and the trace evaluation either proved or named as the conjecture's hypothesis), after which the block is restored to prop: with an agreement review; or a counter-example to the trace evaluation is recorded and the conjecture is refuted.

## Drain note 2026-12-15

Grouped on theme card B (Lean de-vacuification and gaps) for the owner. (thread "Draw the nine paper figures".)

## Re-check 2026-12-15

Re-checked 2026-12-15 and handed to the Lean foundations work, rank 5 of 6 (owner card "Re-check, hand to Lean foundations"). Status and next step: /mnt/project-files/milestone-drain-2026-12-15/batch-figures-followup/lean-gaps-handoff.md.

## 2026-12-15: re-check (Lean-gaps drain, thread "Strengthen seven QOU-chapter Lean proofs")
Unchanged. Still blocked on qou-d61q, which is todo.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math. Verdict: open; card M. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-22T10:58:56Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

PR #17180 open (issue #17179), checks clean, waiting for the owner's merge card.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

PR #17180 merged as 029e481fd3: the restatement and its Lean are on main. Done.
