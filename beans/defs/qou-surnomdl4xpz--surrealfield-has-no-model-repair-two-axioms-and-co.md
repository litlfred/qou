---
# qou-surnomdl4xpz
$schema: bean/1.0.0
title: 'SurrealField has no model: repair two axioms and construct Conway''s surreals'
status: completed
type: task
priority: high
created_at: 2026-12-23T05:38:49Z
updated_at: 2026-12-23T14:19:36Z
---

The class `SurrealField` (lean/QOU/Observations/Basic.lean) has no model: `isEmpty_surrealField` (Lean, axioms propext, Classical.choice, Quot.sound). So every theorem that assumes `[SurrealField K]` is empty.

Two of its axioms are false for Conway's surreal numbers, independently of each other:

1. `simplicity` compares older numbers on one side only (`y < x ↔ y < z`). At x = 1/2, z = 1 the hypothesis holds and the conclusion says that 1/2 is born before 1. Conway's axiom also needs `x < y ↔ z < y`.
2. `birthday_avg_le` (b((x+y)/2) ≤ b(x) ♯ b(y) + 1) fails at x = 0, y = ω: ω/2 = {n | ω − n} is born on day ω·2. With simplicity repaired, this axiom alone still makes the class empty.

`BirthdayField` without the last two axioms does have models (the flat and dyadic birthdays on ℝ*), so results over it are not affected.

## Done when

- [ ] Both axioms are replaced by true ones and the consumers build.
- [ ] The surreal numbers of Mathlib are an instance: field (Conway's inverse), embedding of ℝ, ω, birthday, simplicity.
- [ ] Conway–Gonshor: the value of a finite sign word is a dyadic rational born on day equal to its length, each dyadic arises once, and every other real is born on day ω.
- [ ] The surreals appendix states this and no longer takes Gonshor's theorem as an input (owner card for the text).


## 2026-12-23, backlog lane 2 (evening)

Issue #18015. Lean: conway_gonshor_sign_expansion proved (standard axioms only), axioms repaired, instance surrealFieldConway. Branch lane2-surreal (local, awaiting owner card). Independent reading 2026-12-23: mathematics right, six small defects, being fixed.


## 2026-12-23, backlog lane 2 (evening)

PR #18038 (https://github.com/litlfred/qou/pull/18038) merged into main at 2026-12-23T13:58:23Z, merge commit ad16360a258537b5e0560f2ca74ceba51cd7f9bf (card "Open and merge all", DR-1853). On its head 5199a75e75: 2,071 Lean modules compile with 0 errors, KG-UPDATE and paper-preflight pass, standard axioms only, independent reading done. Both axioms are repaired and the consumers build; the instance is surrealFieldConway; the sign-expansion theorem is conway_gonshor_sign_expansion with its own block, and the appendix no longer takes Gonshor's theorem as an input. All four items are done.
