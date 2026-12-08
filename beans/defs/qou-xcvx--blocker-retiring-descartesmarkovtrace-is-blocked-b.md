---
# qou-xcvx
$schema: bean/1.0.0
title: 'RETRACTED: the ''universe blocker'' was a stale olean cache — and it hid a red main'
status: completed
type: task
priority: high
created_at: 2026-09-05T06:21:29Z
updated_at: 2026-09-05T07:09:03Z
---

Opened after attempting the refactor `qou-ah2l` scoped. The refactor is NOT
the mechanical job it looked like; it is blocked on one specific error, and
that error is the whole cost.

## The blocker, verbatim

    (kernel) incorrect number of universe levels parameters for
    'QOU.SchurWeyl.SeminormalRep.seminormalRep', #1 expected, #0 provided

Naming `seminormalRep` from
`content/quantum-observable-universe/brings-surface/descartes-knot-eigenbasis.lean`
at `K := ℝ` **elaborates**, and the **kernel** then rejects the definition.

## What was tried

| attempt | result |
|---|---|
| both implicits inferred | kernel universe error on the def; term-mode proof also fails |
| `(μ := ν.1)` | same |
| `(μ := ν.1) (K := ℝ)` | **worse** — supplying `K` explicitly is what drives the universe count to 0 |
| tactic mode, `rw [wtrace_apply]` then `rfl` | `rw` closes the shape; `rfl` fails on two sums printing identically apart from elided proof terms |

## Why §7d does not apply

`seminormalRep` is universe-polymorphic in its field:
`{μ : YoungDiagram} → {K : Type u_1} → [Field K] → …`. This is the
universe-carrying problem of AGENTS.md §7d, but **across a package boundary**
rather than inside one file, so §7d's remedy (name the universes, tie them at
each use site) does not reach it — the parameter belongs to a declaration
elsewhere.

## What this changes about the refactor's cost

`qou-ah2l` closed with "the remaining work is wiring, not derivation", and
listed the element type (`ℝ` vs `Hecke ℝ q q⁻¹ n`) and the summand indexing
(`Fin (n/2+1)` vs Young diagrams) as the two changes. Both of those ARE
mechanical. **This is not**, and it gates them: without naming
`seminormalRep` from the content-block file there is no per-summand component
to replace `trSummand` with.

## What already works and is merged

`descartesWtrace`, `descartesWtrace_markov` (the Markov property at
`z_D = q³/(q²+1)`), `descartesWtrace_one`, and `descartes_notRootOfUnity` —
all off the library, all sorry-free (#6684). Those name `wtrace`, which is
NOT universe-polymorphic in the offending way (`wtrace : (q : ℝ) → …`), which
is exactly why they compile and the per-summand version does not.

**That is the likely route to a fix**: get a monomorphic-at-`ℝ` accessor for
the per-summand component into the library, beside `wtrace`, rather than
naming `seminormalRep` from the content tree. Not attempted.


---

## RETRACTED 2026-09-05 — the blocker does not exist

Everything above is withdrawn. The claim that naming `seminormalRep` from
`descartes-knot-eigenbasis.lean` at `K := ℝ` is rejected by the kernel **does
not reproduce**. Written into that same file, inside `namespace
QOU.Archimedean`, against the real `DescartesData` and `descartes_notRootOfUnity`:

    noncomputable def descartesWtraceSummand (D : DescartesData) (n : ℕ)
        (ν : {ν : YoungDiagram // ν.cells.card = n + 1})
        (x : QOU.SchurWeyl.Hecke ℝ D.q D.q⁻¹ n) : ℝ :=
      QOU.SchurWeyl.ocneanuWeight D.q (D.q ^ 3 / (D.q ^ 2 + 1)) ν.1 *
        ((QOU.SchurWeyl.SeminormalRep.seminormalRep D.q D.q_ne_zero
          (descartes_notRootOfUnity D) n ν.2) x).trace

compiles, `exit 0`, sorry-free, `[propext, Classical.choice, Quot.sound]`. So
does `descartesWtrace_eq_sum`, the decomposition the note said could not be
proved from `wtrace_apply` — it is `wtrace_apply` applied, one term, no tactic.

**Also withdrawn: the §7d explanation.** "Universe-carrying across a package
boundary, so §7d’s remedy does not reach it" was constructed from the error
text and never tested. Two isolation probes (`seminormalRep` at ℝ with plain
parameters; the same behind a `DescartesData`-shaped structure) both compile.

## What was actually wrong: the VERIFICATION, not the mathematics

The restored `lake-cache/qou-v4-24-0` olean tree was built **2026-08-30**. In
that snapshot `SeminormalRep.wtrace` takes `hq2 : q ^ 2 ≠ 1`. Commit
`794c34897d7` (2026-09-03, "port the NotRootOfUnity retype to its 7 downstream
consumers") retyped it to `GenericParameter.NotRootOfUnity q`. Those seven
consumers are all library files; `descartes-knot-eigenbasis.lean` is a
content-block sibling and was not among them.

So `descartesWtrace` (#6684, 2026-09-05) and `descartesWtrace_markov` passed
`descartes_sq_ne_one D : q ^ 2 ≠ 1`, matched the **snapshot** signature,
recorded `lean`-direct `exit 0`, and **landed on main red against the library
source they call.**

Measured, not inferred. Rebuilding the 27-module dirty cone from source into a
shadow tree first on `LEAN_PATH` and recompiling gives exactly:

    descartes-knot-eigenbasis.lean:398:53: error: Application type mismatch
    descartes-knot-eigenbasis.lean:413:60: error: Application type mismatch

and nothing else. Passing `descartes_notRootOfUnity D` clears both; the file
is then `exit 0` with the two new declarations added.

## Why the universe error was seen at all

Not established, and I am not going to invent a second explanation for it. The
snapshot/source split is sufficient to explain the *false green*; the
transient kernel error is unreproduced and undiagnosed. What is settled is
that it is **not** a property of naming `seminormalRep` from a content block,
because that is now done and compiles.

## Carried forward

* Fix + retraction note: PR opened from
  `claude/retract-universe-blocker-stale-cache-2026-09-05`.
* The blind spot itself — 305 QOU modules have both a prebuilt olean and a
  source change since the snapshot — is bean `qou-56qy`, with
  `scripts/lean-shadow-verify.sh` as the remedy.
* `qou-ah2l`’s original scope stands after all: the remaining work on
  `DescartesMarkovTrace` is wiring. Its “blocked” status from this bean is void.
