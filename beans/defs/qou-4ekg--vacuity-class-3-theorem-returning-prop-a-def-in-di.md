---
# qou-4ekg
$schema: bean/1.0.0
title: 'VACUITY class 3: theorem-returning-Prop — a def in disguise that proves nothing'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T11:54:19Z
updated_at: 2026-12-15T12:45:06Z
parent: qou-6qbv
---


## Finding

Two declarations were written as

```lean
theorem electron_shell_capacity_2n2 (n : ℕ) : Prop :=
  ∃ capacity : ℕ → ℕ, capacity n = 2 * n^2

theorem dispersion_suppression_scale (q : ℝ) (E_QG : ℝ) : Prop :=
  ∃ fractional_variation : ℝ → ℝ, ∀ E : ℝ, E > 0 → fractional_variation E ≤ E / E_QG
```

Two *independent* defects in each:

1. **The declaration proves nothing.** Its *type* is `Prop`, so the term is a
   proposition, not a proof of one. Calling it `theorem` claims a proof that
   does not exist — AGENTS.md §1a. This is a `def` wearing a `theorem` label,
   the mirror image of the `def`-disguised-`True` case the vacuity audit
   already catches.
2. **The proposition it named was content-free.** Both existentials are
   outright provable — `capacity := fun k => 2 * k ^ 2` witnesses the first for
   every `n`; any negative constant witnesses the second. Quantifying the
   *subject* of the claim existentially is what destroyed the content. `q` was
   unused in the second.

Both carried the docstring marker "**Pattern C — named proposition**", so
naming a proposition *was* the intent — the `theorem` kind and the existential
wrapper were the errors.

## Scope

**Two instances corpus-wide** (`grep -rn "^theorem .*: Prop :="`), both fixed.
Contained, not systemic. Recording it anyway because the shape is invisible to
every existing checker and cheap to re-introduce.

## Resolution

Restated as content-bearing predicates on the subject, quantified properly:

```lean
def dispersion_suppression_scale (fractionalVariation : ℝ → ℝ) (E_QG : ℝ) : Prop :=
  ∀ E : ℝ, 0 < E → fractionalVariation E ≤ E / E_QG

def electron_shell_capacity_2n2 (capacity : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, capacity n = 2 * n ^ 2
```

Names preserved: `dispersion_suppression_scale` is the `lean.ref` target of the
`conj:dispersion-suppression-scale` content block, so renaming would break the
manifest. `electron_shell_capacity_2n2` had **no** references anywhere in the
corpus (the substantive treatment is `electron-shell-braid-capacity.lean`).

Imports narrowed from `import Mathlib` to `Mathlib.Data.Real.Basic` /
`Mathlib.Algebra.Group.Nat.Defs` — which also closes bean `qou-iww3`: these were
the two modules that could not be verified from the olean cache at all, because
the cache carries per-module oleans but not the aggregate `Mathlib.olean`.
Both now verify. Narrowing was the preferred fix regardless (AGENTS.md §8).

## Follow-up worth considering

`conj:dispersion-suppression-scale` is a **`conjecture`** block. Per §3b-tax the
fully-compliant carrier is a content-bearing `class` with no instance, not a
bare predicate `def`. A predicate is strictly better than what was there and is
non-controversial; promoting it to a class interacts with the block's `uses[]`
and is an owner-facing design call, so it is left open here rather than decided
unilaterally.

Also: add `^theorem .* : Prop :=` to the vacuity audit's detector set. One
regex, and it is a hard error rather than a heuristic — a theorem whose type is
`Prop` is *always* miskinded.

- **Round 55 update (in-progress):** De-vacuified in PR `litlfred/qou#8259` (HEAD `1be723e4c3e702d48db833cb3bedc75e89004822`), verified with Lean 4.24.0 (`0` `sorry`, `0` vacuity hits) and 80-dps `mpmath` witness.

## 2026-11-22 — wave-2 drain (lean-devacuify), re-measured on main 3c4c98fcc (not closed)
Session https://claude.ai/code/session_01Qmmkt5vgAD2YAm4VcqJgrF.

Both decls are now `def`s on main, so the instances are fixed. The detector half is not done: no audit flags `theorem … : Prop :=` yet.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Both instances are still defs on main. A scan of the qou folio finds 0 `theorem … : Prop :=`. The detector half is still not done.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-19 — detector half done in PR litlfred/qou#15877 (issue #15876)
Pattern `theorem-returning-prop` (criterion `proof-no-trivial-type-mismatch`) in folio/pipeline/lean-vacuity-axiom-audit.ts, with a calibration test. 0 hits on main. Bean can complete when the PR merges; the class-promotion follow-up for conj:dispersion-suppression-scale stays an owner call.

## 2026-12-22 closed (lane 1 of 3, evening)
The closing condition recorded on 2026-12-19 is met: PR litlfred/qou#15877 ("Vacuity audit: flag a theorem whose type is Prop") is merged. Both instances are defs, 0 hits on main. The class promotion for conj:dispersion-suppression-scale stays an owner call, as recorded.
