---
# qou-r9ih
$schema: bean/1.0.0
title: 'Dilog conjecture: cusp closure + Part B toolkit + Part A convergence'
status: completed
type: epic
priority: normal
created_at: 2026-07-18T14:57:00Z
updated_at: 2026-12-22T22:31:00Z
parent: b9cj
---

## 2026-07-24 reconciliation

Children: brick 1 (`qou-60ga`) ✅, brick 2 (`qou-4utw`) ✅, brick 3 reflection
(`qou-er3g`) ✅ — landed on main as `LiTwo_reflection'` + `hasDerivAt_LiTwo`
(the dilog derivative Mathlib lacked) via sibling sessions; brick 4 Tauberian
(`qou-jbd5`) ⏳ OPEN.

**Cusp closure** ✅ (`LiTwo 1 = π²/6`). **Part B toolkit** ✅ (pole-subtraction
`log_neg_factor_split`; numerics in `docs/audits/2026-07-17-dilog-archimedean-
limit-partB-pole-cancellation.md`). **Dilog algebra** ✅ (special values,
reflection, duplication, integral rep, Clausen — all sorry-free on main).

The milestone's remaining scope collapses to a SINGLE open item: **Part A
Tauberian/DCT convergence** `(1−q)·log Φ_n(x;q) → Li₂(x)` for `x∈(0,1)` —
tracked in `qou-jbd5`, in-flight on `claude/dilog-litwo-neg-one-2026-07-18`.
This is also the wall the alpha-em 1/π thread reduces to. Keep milestone open
until `ArchimedeanLimit x` is inhabited off `x=0`.



## Reorganisation 2026-10-04

Now the epic for P2.DILOG under UMBRELLA: open conjectures (formal mathematics only).

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**APPLIES.** epic; children reviewed individually this pass.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Paper text to update, needs the owner: `mass-theory/dilogarithm-archimedean-limit.md` still says the limit above x = 1 off the resonances is open; PR #17226 proved it. On the merge card the owner chose the option without paper text.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

All regimes of conj:dilogarithm-archimedean-limit are proved in Lean: `dilogarithm_limit` (`QOU/Transcendental/MassTheory/DilogarithmLimitTheorem.lean`) states them together. Owner card posted 2026-12-22 on turning the block into a theorem; draft text in /mnt/project-files/open-conjectures-lane/dilogarithm-limit-block/.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved (card tap 17:51:27Z 2026-12-22, "Open it, make it a theorem"). The PR is prepared (patch: /mnt/project-files/open-conjectures-lane/pr2-dilogarithm-theorem.patch) and opens when #17444 merges, because both use the same branch. Complete this bean when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17630 open (issue #17545), owner approved; complete when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: PR #17630 merged 2026-12-22T22:20Z (merge commit 5de19e5b9c).
