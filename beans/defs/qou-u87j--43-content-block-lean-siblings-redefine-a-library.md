---
# qou-u87j
$schema: bean/1.0.0
title: 46 content-block .lean siblings mirror a library structure with a different field set, and all 46 mask its lean.ref
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-23T07:55:37Z
updated_at: 2026-12-22T21:15:04Z
parent: qou-6qbv
---


## Measured 2026-08-23, branch `claude/n1dj-volume-iso-reading-2026-08-22`

> **Every count in this section is superseded.** Read §Final figures at the
> bottom, not this one: on `main` it is 147 / 101 / **46** / 39, and on the
> `qou-n1dj` branch 148 / 103 / **45** / 38. The middle §Correction section is
> also one revision behind. The filename still carries the old `43-` slug
> because a beans title change does not rename the file; resolve this bean by
> `ls .beans/ | grep u87j`, never by slugifying the title.

Found while doing `qou-n1dj` item 3, where **one** instance of this appeared:
`quantum-observable-universes/quantum-observable-universe.lean` turned out to be
a second definition of `QuantumObservableUniverse`, not a stub importing the
library one — and its field set had drifted, carrying a `volumeForm_epi` the
library never had. That looked like a one-off. It is not.

### The population

Over `folio/quantum-observable-universe/**/*.lean`, comparing every
`structure`/`class` declared in a co-located sibling against a library
declaration of the **same name under the same namespace**:

| | count |
|---|---|
| same-namespace duplicate definitions (sibling mirrors library) | **167** |
| field lists identical — faithful mirrors | 117 |
| field lists **drifted** | **50** |
| distinct sibling *files* carrying at least one drifted mirror | **43** |
| of those, files that are a content-block sibling (`<stem>.ts` exists) | **43 — all of them** |

The last row is the finding. A co-located `<block>.lean` wins **candidate 1** of
`lean.ref` resolution in `walkBlocks`, unconditionally and before the Lake-tree
candidates. So for all 43, the block's checkers audit the drifted copy and never
look at the declaration `lake build` actually compiles.

### Mirroring is deliberate; drift is not

`su2-emergence.lean` states the reason in its own docstring: *"content-sibling
`.lean` files compile standalone and cannot import one another"*, so a sibling
that needs a library type restates it. 117 of the 167 do that faithfully. This
bean is about the 50 that no longer do.

### It is not cosmetic — worked example

`QOU.CRManifoldData`, library `lean/QOU/QuantumObservableUniverse/CRRealisation.lean`
vs siblings `c-quantum-observable-universe.lean` and `c-quantum-universe.lean`:

- **library only:** `n_pos : 0 < n`
- **sibling only:** `contact_nondeg : ∃ p, contactForm p ≠ 0`,
  `reeb_preserves_contact : ∀ p, contactForm (reebField p) = contactForm p`

Each side carries an anti-vacuity condition the other lacks. The library's
version admits a contact form that is identically zero; the sibling's admits
`n = 0`. Whichever one a reader or a checker happens to reach, it is not the
one the other half of the corpus is talking about.

Hand-verified against both files — this is not a parser artifact.

### Method and its limits

Regex scan (`structure|class` head, then indented `field :` lines until
dedent), namespace tracked via `namespace`/`end`. Limits, stated so the number
is not over-read:

- Fields whose type spans lines before the `:` are missed; a `where`-clause
  default on its own line is not counted as a field.
- Name+namespace collision is treated as "same declaration". Two genuinely
  unrelated declarations that happen to share a fully-qualified name would be
  counted as drift — but that is itself a defect worth the same bean.
- **117/167 identical is the control.** A parser that mis-read fields at random
  would not produce a 70 % exact-match rate, so the 50 are drift rather than
  noise.

### Notable entries

`quantum-universes/quantum-universe.lean` (`def:quantum-universe`),
`c-quantum-observable-universe.lean`, `c-quantum-universe.lean`,
`lifting-and-descent/motivic-galois-character.lean` (the class `qou-s0ip` is
about), `spin-labels.lean`, `substrate-parameter.lean`,
`quantum-observable-universes/quantum-gauge-group.lean`.

A **44th** existed on `main`: `quantum-observable-universes/quantum-observable-universe.lean`,
resynced by the `qou-n1dj` branch. Re-measure against `main` if that PR has not
landed.

### Relation to neighbouring beans

- **`cscb`** (epic, content-sibling compile breakage) and **`qou-lsib`** are
  about siblings that *do not compile*. These 43 compile fine. Different defect:
  a file can be green and still be the wrong definition.
- **`qou-cu0a`** / **`qou-2u26`** are about `lean.ref`s that resolve to the wrong
  place or nowhere. This is the inverse: the ref resolves *successfully*, to a
  file that disagrees with the library.

### Options, for an owner call

1. **Gate it.** A checker comparing each sibling mirror's field set against the
   same-named library declaration, erroring on drift. Cheapest durable fix, and
   it is the only one that stops the 117 faithful mirrors from becoming the next
   50. Belongs in folio-assistant next to `check-wall-side`.
2. **Reorder `lean.ref` resolution** so the Lake tree wins over a co-located
   sibling when both exist. Removes the masking outright, but changes resolution
   for every block in the corpus and would need its own measurement first.
3. **Resync the 50 by hand.** Fixes today and not tomorrow.
4. **Stop mirroring** — give siblings a way to import library modules. Addresses
   the root cause; much the largest change.

Options 1 and 2 are complementary, not alternatives. Not started.

## Correction 2026-08-23 — the figures above are from an ad-hoc scan; use the checker's

The counts in the previous section (167 / 117 / 50 / 43) came from a throwaway
script written to test whether the `QuantumObservableUniverse` case was isolated.
It answered that question and should not be quoted further. There is now a real
checker — **folio-assistant `scripts/check-mirror-drift.ts`** — and its numbers
supersede them:

| | ad-hoc scan | `check-mirror-drift.ts` |
|---|---|---|
| declarations, Lake trees / block siblings | — | 1214 / 841 |
| same-FQN pairs | 167 | **148** |
| identical (faithful mirrors) | 117 | **102** |
| **drifted** | 50 | **46** |
| distinct sibling files carrying drift | 43 | **39** |
| drifted pairs that mask a block's `lean.ref` | 43 (= all) | **46 (= all)** |
| duplicate FQNs inside the Lake tree | not measured | **0** |

Four mistakes the ad-hoc scan made, each now a test case in
`scripts/tests/check-mirror-drift.test.ts`:

1. **Named sections.** `section Foo … end Foo` is indistinguishable from a
   namespace at the regex level. The old scan only popped on `end <name>` and
   kept one stack for namespaces alone, so every declaration after the first
   named section got the wrong namespace — inventing collisions and hiding real
   ones. An anonymous `section` did the same damage through a bare `end`. The
   checker keeps namespaces and sections on one stack and pops whichever is on
   top.
2. **Docstrings and comments.** The old scan read `field :` lines inside `/-- … -/`
   as fields. The checker tracks docstring state.
3. **`extends`.** Not parsed before, so a pair differing only in whether it
   inherits or inlines a parent looked like field drift; a clause wrapped onto
   its own line was dropped entirely. Now compared separately and reported as
   `extends differs` (1 case).
4. **A lowercase-only field pattern.** `M : Type*`, `C : Type u` and
   `Target : Place → Type*` are all real fields here, and both scans dropped
   them at first — so a pair differing *only* in such a field read as
   "identical". This one moved the count **up**, 45 → 46, and it is the reason
   the first run of the checker was still slightly wrong.

Three of those four surfaced only because the tests were written; the checker's
first run reported 45 / 103 / 38. Numbers from a parser nobody tested are worth
about what the ad-hoc scan's were.

**What does not change** is the finding. `46 / 46` of the drifted pairs sit in a
file that is a content-block sibling, so every one of them masks a `lean.ref`.
The faithful-mirror rate is 69 %, essentially unchanged, and that ratio remains
the parser's control. The `QOU.CRManifoldData` example is reproduced verbatim by the checker,
including both anti-vacuity fields.

**Reproduce:** `bun run <folio-assistant>/scripts/check-mirror-drift.ts --package qou`
from the qou repo root. `--tsv` for one row per pair, `--json` for the totals.

### Option 1 is now built, not proposed

`check-mirror-drift.ts` exists on folio-assistant branch
`claude/gracious-dijkstra-0ijp2l`. It exits 0 by default — a gate that fails CI
on a 46-item backlog only teaches people to pass `--warn-only`. Wire it as
`--baseline 46` so it fires on *growth*, which is what keeps the 102 faithful
mirrors from becoming the next 46. `--max 0` is the end state once the backlog
is drained.

Verified: exit 2 over `--max`, exit 3 over `--baseline`, 0 with `--warn-only`,
64 on an unknown package, and 0 with an all-zero report when run from the
platform repo with no content injected. `eslint` clean.

Options 2–4 are untouched.

## Final figures 2026-08-23 — measured on `origin/main`, in a worktree

An eighth parser bug turned up while checking the baseline, and it is the one
that matters most for reading this bean: `EXTENDS` split its clause on commas
**before** stripping `.{u, v}`, so `extends B.{u, v} R` became the two entries
`B.{u` and `v} R` and compared unequal against a plain `extends B R`. Every
mirror that spells its universes explicitly was reported as drift.

That is a false positive, and it had swallowed a real result: it hid the fact
that the `qou-n1dj` branch actually *fixes* one of these. Corrected numbers,
each measured by running the checker against the tree named:

| | `origin/main` | `claude/n1dj-volume-iso-reading-2026-08-22` |
|---|---|---|
| same-FQN pairs | 147 | 148 |
| identical (faithful mirrors) | 101 | 103 |
| **drifted** | **46** | **45** |
| distinct files | 39 | 38 |
| drifted pairs masking a `lean.ref` | 46 (= all) | 45 (= all) |

`QOU.QuantumObservableUniverse` is the difference. On `main` the sibling carries
a `volumeForm_epi` field the library never had; the `qou-n1dj` branch resyncs
it, and with universes normalised the pair is now genuinely identical rather
than "identical except `.{u, v}`". So the earlier note in §Notable entries about
"a 44th on main" was right in substance and wrong in count — it is one of the
46, not an extra one.

Baseline to use: **46 on `main` today, 45 once #5498 lands.**

### Option 1 is wired, not just built

`.claude/commands/prepare-merge.md` **§4a. Mirror-drift gate (BLOCKING on
growth)** runs it at `--baseline 46`. It sits in `prepare-merge` rather than
`.github/workflows/` because every workflow in this repo is
`workflow_dispatch`-only under the 2026-06-30 Actions-billing directive — §4b
already says the same thing about the precision gates. Treat the baseline as a
ratchet: lower it as the backlog drains, or the next regressions go unnoticed.

Options 2–4 remain open, and option 2 (reorder `lean.ref` resolution so the
Lake tree wins) would make most of option 3's hand-resync moot — worth deciding
before anyone spends a day on the 46.

## Option 2 measured 2026-08-23 — and it has to be split in two

Option 2 was written as one thing ("reorder `lean.ref` resolution so the Lake
tree wins"). Measured, it is two, and only one of them is viable.

Classification of every block `walkBlocks` yields under
`folio/quantum-observable-universe`, with candidates 2–3 resolved through the
**canonical resolver** (`resolveCanonicalLean`, with a `LakeTreeCache`) rather
than a hand-rolled matcher — the `qou-2u26` lesson:

| | blocks |
|---|---|
| sibling **and** Lake candidate, resolving to **different** files | **338** |
| sibling and Lake candidate, same file (reorder is a no-op) | 0 |
| **sibling only** — no Lake candidate at all | **569** |
| Lake only, no sibling (unaffected either way) | 353 |
| neither | 2226 |
| total walked | 3486 |

- **2a — reorder, sibling demoted to last resort.** The 338 start being audited
  against the library declaration instead of the sibling; the 569 keep
  resolving, because the sibling is still in the chain. Viable.
- **2b — drop candidate 1 outright.** The same 338 move, *and* **569 blocks go
  unresolved**. Not viable, and worth stating plainly because "the Lake tree
  wins" reads like 2b.

**338 is the review surface, not 46.** The drift checker only compares
`structure`/`class` declarations that appear on both sides under the same
fully-qualified name; 46 of those disagree. The other ~292 of the 338 change
which file is audited without a *known* disagreement — and "no known
disagreement" here means "no same-FQN structure pair was found", which is not
the same as "the two files agree". Several of the 338 point at a Lake file that
is plainly not a mirror at all: `def:so3-generators`, `def:su2-basis` and
`prf:knot-eigenbasis-complete` all resolve to `lean/QOU/PathIntegrals.lean`, a
large multi-declaration module, via the basename/decl-name fallback.

So 2a is not a free win either: it would repoint 338 blocks' audits at files
nobody has checked are the right target. It fixes the masking and inherits a
different question.

**Do not read 2226 as a backlog.** `walkBlocks` yields every block kind, and
prose, remarks, tables and algorithms are not expected to carry Lean. That row
is "has no Lean on either route", not "is missing Lean it owes".

Reproduce: `scripts/` has no home for this yet — the measurement script is
`measure-option2.ts` in the session scratchpad. If option 2 goes anywhere it
should be re-run and committed alongside the change.

### One documentation bug found on the way

`BlockPaths.root` in `content/pipeline/qa-utils.ts` is documented as
*"Root name shared by all sibling files (e.g. `carbon-valence`)"*. The value is
the **full path stem** — `/abs/path/to/carbon-valence`. Joining it onto
`dirname(b.ts)`, as the docstring invites, doubles the path and matches nothing:
the first run of this measurement reported **0 siblings across 3486 blocks** and
looked plausible enough to nearly publish. Worth a one-line docstring fix in
folio-assistant.

## Option 2a graded 2026-08-23 — **the evidence does not support it. Recommendation withdrawn.**

I wrote above that 2a was "viable" and said in session that it was the one I'd
take. Grading the 338 says otherwise, and I am withdrawing that.

Two independent gradings of the 338 blocks whose audited file 2a would change:

**Which candidate produced the Lake target.** Candidate 2 is the direct module
path spelled in `lean.ref` — an author's deliberate pointer. Candidate 3 is the
basename / decl-name fallback the resolver reaches for when that module path
does not exist — a guess.

**The label test.** Does the file carry the block's `\label{…}` in a docstring?
This is the test that found four broken refs earlier in this batch when no
name-based index could. Presence is strong evidence; absence is weak, because
plenty of library files carry no labels at all.

| | both | lake-only | sib-only | neither | total |
|---|---|---|---|---|---|
| **cand 2** — deliberate module path | 2 | **4** | **4** | 24 | **34** |
| **cand 3** — basename guess | 33 | 24 | 44 | 203 | **304** |
| total | 35 | **28** | **48** | 227 | 338 |

Three things follow, and they point the same way:

1. **304 of 338 are candidate-3 guesses.** 2a would repoint nine out of ten of
   these audits at a file the resolver picked by basename, not at a target
   anyone chose.
2. **Where the label test speaks at all, it favours the sibling: 48 to 28.**
   Those 48 are blocks whose `\label` appears *only* in the sibling — 2a would
   move the audit off the one file demonstrably about that block.
3. **Even the strongest subset is a tie.** Among the 34 deliberate candidate-2
   refs, lake-only and sib-only are **4 and 4**, with 24 silent. There is no
   subgroup here where the evidence favours the Lake target — not even the one
   built out of the author's own pointers.

`cand3 / neither` alone is **203 blocks, 60 % of the population**: a guessed
target, and no label anywhere to adjudicate it.

### So what should happen

**Not a resolution reorder, in any global form.** The masking is real — 46
drifted pairs, all masking a `lean.ref` — but reordering treats 338 blocks to
fix 46, and on the only available evidence it would regress more of them than it
improves.

- **Option 1 (the gate) is the right primary fix** and is done: `prepare-merge`
  §4a, `--baseline 46`. It stops the population growing without touching
  resolution at all.
- **Option 3 (resync the 46) is now the natural follow-up**, not the fallback it
  was written as. It is bounded, it is exactly the defect, and it needs no
  decision about resolution order.
- **Option 4 (stop mirroring)** remains the root-cause fix and remains the
  largest.

The `cand3 / neither` 203 are worth their own look — a block whose `lean.ref`
resolves only by basename guess, to a file carrying nobody's label, is a
different defect from drift and is adjacent to `qou-2u26` / `qou-cu0a`. Not
opened as a bean here; measured and recorded so whoever wants it has the number.

Scripts: `measure-option2.ts` and `sample-338.ts` in the session scratchpad.
Both use the canonical resolver; re-run before quoting.

## Option 3 characterised 2026-08-23 — **there is no clerical subset. Do not batch this.**

Option 3 reads as the boring one: copy the right field set across, 46 times.
Started it, on the `quantum-observable-universes/` seven where this session
already had context, and stopped after two. It is not clerical, and the reason
generalises.

### Direction of drift is not readable from the field diff

Classifying the 45 pairs on this branch by which side has fields the other lacks:

| | pairs |
|---|---|
| **both** sides have fields the other lacks | **28** |
| library-only fields — *looks* like the sibling is behind | 12 |
| sibling-only fields — *looks* like the library is behind | 4 |
| order / rename only | 1 |

The 12 look like the clerical bucket. **They are not**, and
`QOU.SubstrateParameter` — two of them — shows why.

### Worked case: `QOU.SubstrateParameter`, where the library is the stale side

| | fields |
|---|---|
| library `lean/QOU/QuantumObservableUniverse/SubstrateParameter.lean:23` | `field : M → ℝ`, `field_pos`, `field_ge_one`, `not_root_of_unity` |
| siblings `substrate-parameter.lean:72`, `quantum-gauge-group.lean:44` | `field : M → R_q` |

The field diff says "library-only: `field_pos field_ge_one not_root_of_unity`",
i.e. sibling behind, add three fields. **The opposite is true.** The sibling's
own docstring:

> the archimedean properties (`q(p) > 0`, `q(p) ≥ 1`, not a root of unity) live
> on `ArchimedeanSubstrateField` below, **after the substrate→archimedean wall
> (AGENTS.md §7c)**.

The siblings have been migrated to the two-layer §7c shape — categorical
`SubstrateParameter` over the un-ordered `R_q`, archimedean properties on a
separate `ArchimedeanSubstrateField`. The library never was. And the **block is
the authority**: `substrate-parameter.md` defines
`q ∈ End(𝟙)` — categorical, no ordering, no `q ≥ 1`. The siblings match the
block; the library does not.

So "resync the sibling to the library" here would **undo a §7c migration**.

Note the checkers do not catch it: `check-wall-side` and `check-base-ring` both
**PASS** on the library file, because it is *wholly* archimedean rather than
mixed. Passing the wall gate means "not mixed", not "on the right side of the
wall".

### What doing it properly costs

The same split as `MassIdentity` → `ArchimedeanMassIdentity` (PR #5458), on a
much bigger object: **22 library files mention `SubstrateParameter`, with 85
field-access sites**, and it is the carrier of `q₀` — every mass number in the
corpus is downstream. Not started. It wants its own bean, its own branch, and a
numerical no-change check.

### Consequence for planning

- **No batch pass.** Every one of the 45 needs a judgement about which side is
  right, and the field-set diff does not supply it. The block's `.md` does, and
  reading it is the per-case work.
- **The 12 "library-only" are the trap, not the quick win** — that is precisely
  the bucket the `SubstrateParameter` pair sits in.
- **Sequence it as: block prose → decide the correct shape → fix whichever side
  is wrong.** Sometimes that is the library, and then it is not a resync at all.
- Option 1's gate stands regardless, and is the reason none of this is urgent:
  the population cannot grow while the baseline holds.

## New axis 2026-08-23 — §7c regime, and 7 pairs the field comparison called faithful

`check-mirror-drift.ts` now also compares which **side of the §7c wall** each
copy sits on, judged by the corpus's own `ARCHIMEDEAN_TYPE_RE` applied to field
*types*. Two mirrors can agree on every field **name** and still be on opposite
sides. Before this, the checker scored those as faithful mirrors.

On `main`: 147 pairs, **94** faithful (was 101), **46** drifted, plus

| | count |
|---|---|
| **`regime`-only** — same fields, opposite sides of the wall | **7** across 5 files |
| drifted pairs that **also** cross the wall | **10** |
| **total pairs with a §7c disagreement** | **17** |

Counted on its own axis, not folded into `drifted`, so the `--baseline 46` gate
in `prepare-merge` §4a is unchanged and a §7c figure will not move when someone
drains the drift backlog.

### The 7 that were invisible

| declaration | sibling | library | direction |
|---|---|---|---|
| `QOU.ArchimedeanObservation` | `quantum-observable-universes/observation.lean:74` | `…/GaugeTheory.lean:250` | lib archimedean |
| `QOU.QReebFlow` | `…/q-torsion-leaf.lean:55` | `…/Particles.lean:93` | lib archimedean |
| `QOU.QReebFlow` | `…/q-reeb-flow.lean:44` | `…/Particles.lean:93` | lib archimedean |
| `QOU.QTorsionLeaf` | `…/q-torsion-leaf.lean:65` | `…/Particles.lean:102` | lib archimedean |
| `QOU.ReebDecomposition` | `models-of-qous/reeb-decomposition.lean:46` | `…/Particles.lean:18` | lib archimedean |
| `QOU.BraidKnot.GBResidueSpectralSum` | `mass-theory/gb-residue-spectral-sum.lean:74` | `…/GBResidueSpectralSum.lean:67` | **sib** archimedean |
| `QOU.BraidKnot.RootOfUnity` | `mass-theory/gb-residue-spectral-sum.lean:49` | `…/GBResidueSpectralSum.lean:52` | **sib** archimedean |

**Five have the library on the archimedean side and the sibling algebraic** —
the `qou-6ome` shape, where the §7c migration reached the siblings and not the
library. Two go the other way. Direction is per-case; do not assume.

### The 10 drifted pairs that also cross the wall

`QOU.BraidsKnots.FibreFunctor`, `QOU.CRManifoldData` ×2, `QOU.CategoricalMobiusEnergy`,
`QOU.CategoricalQExtDeriv`, `QOU.ClassicalMobiusEnergy`, `QOU.KnotEmbedding`,
`QOU.SubstrateParameter` ×2, `QOU.Torsion.VacuumState`.

For these a field resync is not the fix, and the checker now says so in the
finding: *"a field resync will not fix this, a wall split will."* That is the
trap from §Option 3, made machine-visible.

### The good news: 17 pairs, ~9 library files

They cluster hard:

| library file | pairs |
|---|---|
| `QuantumObservableUniverse/Particles.lean` | 4 |
| `MobiusEnergy.lean` | 3 |
| `QuantumObservableUniverse/SubstrateParameter.lean` | 2 (`qou-6ome`) |
| `QuantumObservableUniverse/CRRealisation.lean` | 2 |
| `BraidKnot/GBResidueSpectralSum.lean` | 2 |
| `GaugeTheory.lean`, `MotivesArchimedean.lean`, `Instanton.lean`, `Torsion/BraneTower.lean` | 1 each |

So the §7c backlog is a **file-sized** job, not a pair-sized one — and
`Particles.lean` alone accounts for four. `SubstrateParameter.lean` is the one
with 22 downstream files behind it; the others are much smaller and are the
sensible place to learn the pattern before touching q₀.

### Why this axis had to be added rather than assumed covered

`check-wall-side` and `check-base-ring` **PASS** on every one of these files.
They fire on a file that *mixes* regimes; a declaration wholly on the wrong side
is not mixed. Passing the wall gate means "not mixed", not "on the right side of
the wall". Recorded at length on `qou-6ome`.

## Drain begun 2026-08-23 — 6 pairs closed, and each needed a different verdict

Six of the §7c pairs are fixed on `claude/n1dj-volume-iso-reading-2026-08-22`.
Every one was decided by reading the **block's `.md`**, and no two were decided
the same way — which is the §Option 3 finding demonstrated rather than argued.

| # | pairs | verdict | the tell |
|---|---|---|---|
| `QReebFlow` ×2, `QTorsionLeaf` | 3 | **library right**, sibling over-generalised into `R_q` | the sibling's `flow_invariant` docstring said `t ∈ ℝ` while its binder said `t : R_q`; another docstring recorded the divergence with the library outright and left it standing |
| Möbius energy (`KnotEmbedding`, `ClassicalMobiusEnergy`, `CategoricalMobiusEnergy`) | 3 drifted+crossing | **library right**, and the migration had *deleted content* | four conditions commented out as "(archimedean; not meaningful over `R_q`)" — including Freedman–He–Wang non-negativity, which the structure cites |
| `CRManifoldData` ×3 | 3 | **neither** — union of both | library had `n_pos`; siblings had `contact_nondeg`, `reeb_preserves_contact`, `C(M, M)` |

Running totals, `main` → this branch:

| | main | branch |
|---|---|---|
| drifted | 46 | **42** |
| across files | 39 | 36 |
| drifted **and** crossing the wall | 10 | **5** |
| §7c regime-only | 7 | **4** |
| faithful mirrors | 94 | 102 |

### The sharpest single piece of evidence

`c-quantum-universe.lean` carried, commented out:

```lean
  -- n_pos : 0 < n  -- (archimedean; not meaningful over R_q)
```

`n` is a **natural number** — the CR dimension. `0 < n` says nothing about `R_q`
in either direction. A §7c sweep deleted an anti-vacuity condition it had
misread, and left a justification that does not apply to the thing it deleted.
Quote this one when explaining why the migration cannot be trusted file by file.

### Two method notes for whoever continues

- **Strengthening a library declaration surfaces new mirrors.** Adding
  `contact_nondeg` and `reeb_preserves_contact` to the library made a *third*
  `CRManifoldData` mirror (`models-of-qous/instanton.lean`) drift, because it
  had matched the old weaker version. Fixed in the same change. Expect the count
  to move both ways during a drain; that is the ratchet working, not a
  regression.
- **Check for library consumers before strengthening.** `CRManifoldData` was
  safe — zero field-access sites, and the one apparent construction
  (`BraneTower.baseLevel`) is a projection. `SubstrateParameter` is not: 22
  files, 85 sites, and q₀ downstream. See `qou-6ome`.

### What is left

**42 drifted + 4 regime-only.** The remaining §7c cluster is
`GBResidueSpectralSum.lean` (2, sibling archimedean / library algebraic —
the *other* direction), `GaugeTheory.lean` (1), `MotivesArchimedean.lean` (1),
`Instanton.lean` (1), `BraneTower.lean` (1), and `SubstrateParameter.lean` (2,
`qou-6ome`, the expensive one). The plain-drift 42 are unclassified beyond the
§Option 3 breakdown.

## `CategoricalQExtDeriv` — verdict reached, fix blocked

Fifth direction, and the second where the **sibling is ahead**:

| | |
|---|---|
| library `QuantumObservableUniverse/Instanton.lean:27` | `q : ℝ`, `q_ne_zero : q ≠ 0` |
| sibling `categorical-q-ext-deriv.lean:49` | `q : R_q`, `qinv : R_q`, `q_mul_qinv : q * qinv = 1` |

The sibling is right, and argues it in its own docstring:

> `R_q = ℤ[q, q⁻¹]` is a ring, not a field: it has no `Inv` instance, so `q⁻¹`
> cannot be *written* even though `q` is invertible in it. Carrying the inverse
> explicitly … is **strictly stronger** than the `q ≠ 0` it replaces — over a
> ring, invertible is not implied by nonzero.

The block agrees: `def:categorical-q-ext-deriv` is `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d`,
which needs `q⁻¹` to **exist**, not merely `q ≠ 0`. And `def:substrate-parameter`
puts `q ∈ End(𝟙)`, i.e. `R_q`, not `ℝ`. The sibling has already carried the
consequence through `proj_H`, `dq` and `dq_classical`, including replacing
`inv_one` with a derivation from `q_mul_qinv`.

**Not fixed.** Porting it needs an `R_q` in `Instanton.lean`, and there is no
canonical one to import: five library declarations across three namespaces, two
of which disagree about the ring. Filed as
[`qou-kfcl`](qou-kfcl--38-defabbrev-fqns-are-declared-in-two-library-modu.md) —
38 `def`/`abbrev` FQNs declared in two modules each, verified by compiling
(`environment already contains 'QOU.q_param'`). This pair is parked there.

### Running tally

| | main | branch |
|---|---|---|
| drifted | 46 | **42** |
| §7c regime-only | 7 | **0** |
| drifted **and** crossing the wall | 10 | **5** |
| faithful mirrors | 94 | **106** |

The 5 remaining crossers: `SubstrateParameter` ×2 (`qou-6ome`),
`CategoricalQExtDeriv` (blocked on `qou-kfcl`), `BraidsKnots.FibreFunctor`,
`Torsion.VacuumState`.

Ten pairs closed, and the **five** directions seen so far are:

1. library never made a §7c split — `SubstrateParameter`
2. sibling over-generalised into `R_q` — `QReebFlow`
3. sibling over-generalised **and deleted content** — Möbius energy
4. sibling never picked up a generalisation — `GBResidueSpectralSum`
5. sibling correctly generalised, library never followed — `CategoricalQExtDeriv`

plus one where **neither** side was right and the answer was the union
(`CRManifoldData`). Six shapes, ten pairs. The field diff predicted the correct
side in none of them; the block's `.md` decided every one.

## 2026-08-23 — `CategoricalQExtDeriv` closed; both §7c counters reach 0

The pair this bean parked on `qou-kfcl` is done (`b9e05bde21`).
`QOU/GroundRingCore.lean` gave the library one canonical `R_q`, so
`Instanton.lean` could take the sibling's shape: `q : ℝ` + `q_ne_zero` →
`q qinv : R_q` + `q_mul_qinv : q * qinv = 1`, and all five `[Linear ℝ C]`
binders across `Instanton.lean` and `CategoricalDqSquared.lean` →
`[Linear R_q C]`. Two proofs that reached `q⁻¹ = 1` via `inv_one` now reach
`qinv = 1` off the relation.

Direction 5 confirmed once more: the **sibling was ahead**, and its docstring
had the argument the library lacked — `R_q` is a ring, not a field, so `q⁻¹`
cannot be *written*; carrying the inverse as data is strictly stronger than
`q ≠ 0`, because over a ring invertible is not implied by nonzero. The block
needs the stronger form, since `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d` requires
`q⁻¹` to exist.

### Tally, re-measured against **current** `origin/main` (797db0ebf7)

The earlier table compared against the merge-base. `main` has since moved 1206
commits, so both columns are re-measured with the current parser:

| | main @797db0ebf7 | this branch |
|---|---|---|
| pairs | 141 | 148 |
| faithful mirrors | 91 | **111** |
| drifted | 43 | **37** |
| drifted **and** crossing the wall | 7 | **0** |
| §7c regime-only | 7 | **0** |
| duplicated FQNs | 66 | **56** |
| un-importable module pairs | 65 | **61** |

`pairs = faithful + regime-only + drifted` holds in both columns (91+7+43=141,
111+0+37=148). Note the two 7s on main are **different sets**: `regimeOnly` is
same-fields-opposite-wall and is *excluded* from `drifted`, while
`driftedRegime` is the subset of `drifted` that also crosses. Equal by
coincidence, and easy to double-count.

**Both §7c counters are now 0 on this branch.** What remains under this bean is
37 pairs of plain field drift with no wall component — a different and much
less urgent problem than the one it was opened for.

## 2026-08-23 — after merging `main` (659 commits)

Re-measured on the merged tree. `main` had been draining the same population
from the other end: it deleted 11 content siblings that shadowed the library,
so the pair count falls rather than the drift alone.

| | `main` @797db0ebf7 | this branch, pre-merge | merged |
|---|---|---|---|
| same-FQN pairs | 141 | 148 | 141 |
| faithful mirrors | 91 | 111 | 106 |
| drifted | 43 | 37 | **35** |
| drifted **and** crossing the §7c wall | 7 | 0 | **0** |
| §7c regime-only | 7 | 0 | **0** |

Both §7c counters hold at 0 through the merge. `prepare-merge` §4a baseline
lowered 37 → 35.

One of the 11 deletions was ours to adjudicate: `mobius-energy-proof.lean`
conflicted (we had modified it, `main` deleted it). Accepted the deletion after
checking the library rather than trusting the screen — `QOU/MobiusEnergy.lean`
carries `unknot_iff`, `energyUnderMobius` and `mobiusInvariant`, none of which
the sibling had, and hardcodes `1/4` in `classicalLimit` where the sibling had
a free `classicalLimitCoeff`, which is a weakening rather than a
generalisation. Our §7c fix there — reverting a migration that had deleted four
archimedean conditions — is subsumed: the library was always `ℝ` on this
material, so deleting the wrongly-migrated copy removes the defect outright.

Worth recording, because it is the seventh direction-shape and the first that
resolves by deletion: **sibling wrong, library right, and the sibling should
not exist at all.** The previous six all ended with two copies in agreement.


## JOINED with qou-kfcl 2026-08-30 — the uncovered cell is bigger than this one

`check-mirror-drift.ts` reads `structure`/`class` heads only (its own
docstring says so), so **every `def` and `abbrev` is invisible to it**.
`lean-duplicate-fqn-audit.py` covers library-vs-library for `def`/`abbrev`.
Nobody covered sibling-vs-library for `def`/`abbrev`.

Measured with `scripts/lean-name-surface-audit.py` (shares the calibrated
parser):

| collision | identical | DRIFTED |
|---|---|---|
| library ~ library | 0 (was 8, drained) | 7 (was 16) |
| **library ~ sibling** | 74 | **54** |
| sibling ~ sibling | 37 | 27 |

Live `check-mirror-drift --package qou` on the same tree: 136 pairs / 103
identical / **33 drifted** — so the population this bean tracks is **33**,
and the uncovered `def`/`abbrev` population is **54**. It also reports
`duplicatesInLibrary: 0`, which is true for structures and classes and
was 26 for defs and abbrevs.

Three of the 54 are not merely drift:

- **`QOU.Archimedean.R_q` is declared in ELEVEN places**, and two siblings
  (`climax-volume-mass/q-angular-momentum`, `q-energy`) say
  `abbrev R_q := ℝ` where every other says `LaurentPolynomial ℤ`. One name,
  two base rings, across the §7c wall.
- **Two siblings are `:= trivial` stubs shadowing a real library definition**
  — `signSequenceOfBraid` and `staircasePartition`. The first says so in its
  own header ("Sibling stub … the compiled formalisation lives in
  `QOU/AppendixSurreals/SignSequence.lean`"), which is exactly what
  AGENTS.md §0a "No shadowing stubs (STRICT)" forbids: the block's `lean.ref`
  resolves to the stub, not to the five-binder definition Lake compiles.
- **`T_pp` / `T_nn` / `T_mix`** carry three different formulas across the two
  library copies and the sibling.

Note the checker lives on unmerged folio-assistant branch
`claude/gracious-dijkstra-0ijp2l` and is NOT on `main`; running it needs a
worktree of that branch (one file will not do — it imports
`ARCHIMEDEAN_TYPE_RE` from `qa-checkers-voice.ts`, which main lacks).


## RESOLVED: `R_q` — 11 sites, two rings, now one (2026-08-30)

Owner direction: *"keep it as a general commutative ring as far as possible."*

`QOU.Archimedean.R_q` was declared in **11** places — nine
`LaurentPolynomial ℤ`, two `ℝ` (`climax-volume-mass/q-angular-momentum`,
`q-energy`), all in the same namespace. Two further canonical names of that
namespace were overloaded the same way in the **same two files**:
`q_param` (the indeterminate `T 1` vs a numeric `1.1097`) and `hbar_q` (the
ring element `1 - q_inv` vs a function of `q`).

**Resolved by acting on what those two files' own docstrings already
claimed** — *"the underlying combinatorial content stays generic to any
commutative ring"* — and had never acted on:

| layer | contents | ground |
|---|---|---|
| generic | the Casimir `[j]_q·[j+1]_q`, the energy total, the rest-energy theorem, `ℏ_q`, both crossing energies | `{R : Type*} [CommRing R]` / `[Field R]`, q-number carried as **data** on the structure |
| archimedean | the real-exponent bracket (`q ^ n` at real `n` is `Real.rpow`) and the crossing asymmetry (an ordering claim) | `ℝ`, written as `ℝ` |

So `abbrev R_q := ℝ` and `def q_param := 1.1097` are **gone, not renamed**:
the generic layer carries no ground ring at all. Helpers moved into each
block's own `QEnergy` / `QAngularMomentum` namespace, which cannot collide
with the library's. Both `lean.ref` targets keep their names.

**Measured after:** `R_q` **11 → 9 sites, all one ring**; `q_param` **8 → 6,
all one meaning**. Verified: three files `lean`-direct exit 0; `#print
axioms` on all six theorems gives the standard three and **no `sorryAx`**,
and the generic `qCasimir_zero_of_qNumber_zero` **depends on no axioms at
all**.

Two facts the split had been hiding, now stated where they belong: the
translational term needs no non-vanishing side condition on `[n]_q`, because
`0 / x = 0` in any `DivisionRing`; and `1.1097` is a rounded illustration,
not the substrate anchor (live pin `1.1099785827513808`), which
`def q_param : R_q := 1.1097` read as.

**Residual on this bean:** `hbar_q` still has **three bodies across three
files** — the library's `1 - q_inv : R_q` against `(q - 1) / q : ℝ → ℝ` in
`observations/eos-borromean-cfl` and
`predicted-spectra/quantum-dilogarithm-volume`. Same value, different type
and different form; a smaller version of the same defect.


### Correction: `hbar_q` is NOT "a smaller instance of exactly what `R_q` was"

I wrote that when recording the `R_q` fix. Measured, it is a different and
much milder defect, and the difference is the part that matters:

| | `R_q` | `hbar_q` |
|---|---|---|
| the two bodies denote | **two different rings** (`LaurentPolynomial ℤ`, `ℝ`) | **one quantity** — the library's own docstring reads "ℏ_q = (q − 1)/q = 1 − q⁻¹" |
| both elaborate at a use site? | **yes** — both are types, so a wrong resolution is silent | **no** — the library's takes no argument, the siblings' takes `(q : ℝ)`; misuse is a type error |
| named by a `.ts` `lean.ref`? | — | **no**; the two blocks ref `eos_borromean_cfl` and `quantum_dilogarithm_volume` |
| visible together in one compilation? | — | never: siblings cannot be imported |

Both sibling files (`observations/eos-borromean-cfl`,
`predicted-spectra/quantum-dilogarithm-volume`) are archimedean throughout
on their own merits — `3 ^ (2/3 : ℝ)` and `Real.log` respectively — so
`hbar_q (q : ℝ) : ℝ` is the right type there and there is nothing to
generalise.

**Left as-is deliberately**, not overlooked. Renaming two files to move a
count would be churn: nothing resolves to the wrong object, and no silent
failure is possible. What remains is a readability point — the corpus now
carries three spellings of one quantity (`1 - q_inv` in the ground ring,
`(q - 1) / q` at `ℝ`, and the generic `QEnergy.hbar := 1 - 1 / q` added by
the `R_q` fix) — worth a cross-reference if someone is in these files
anyway, not worth a pass of its own.


## 2026-08-30 — PR #6278: the drain's own two regressions, found and fixed

The def/abbrev half of this bean (#6191 hbarQ consolidation, #6257 the last
three collisions) landed **two live breakages on main**, both from checking
consumers one level deep and gating on `lean QOU.lean`:
`Archimedean/MassGapGm.lean` (7 sites) and `BraidKnot/KeystoneMcKayValueMap.lean`
(19 sites, reached via `open`). Both fixed in #6278, verified against a
79-module at-risk sweep (2 real, 2 environment gaps, 1 pre-existing timeout,
74 clean).

The missing guard is beaned separately as `qou-s63a` — it is not part of this
bean's scope and should not block it.

Also fixed in #6278, in the guards this arc produced: the duplicate-FQN
ratchet exited 0 without verifying when `--verify` was absent, and neither
audit understood `private` (the surface audit was calling a private/public
same-name pair a "hard import error", which it cannot be). Live instance was
`QOU.BraidKnot.qIntBal`. Recorded as TRAP 8 in
`.claude/agent-memory/lean-verifier/verification-harness.md`.


## 2026-08-30 — #6278 MERGED (862a98357aa); main verified green

Rebase-merged, 5 commits. Verified on the merged `main` with lean-direct:
`MassGapGm`, `KeystoneMcKayValueMap`, `TransferMatrix`,
`beta_decay_transfer_matrix` all **exit 0**; duplicate-FQN ratchet 0 proposed /
0 confirmed; name-surface `L~L` 0/0 with the one private pair reported as
excluded. The two live breakages this arc caused are gone from `main`.

**Leftover I introduced, found while verifying the merge:** the `hbar_q` ->
`hbarQ` rename in #6191 updated `MassGapGm`'s code and ONE docstring line but
left FOUR others (28, 35, 56, 65) writing `hbar_q`, one of them in backticks as
though it were an identifier. Partial, not absent — which is the harder kind to
notice. Fixed on `claude/hbarq-docstring-residue-2026-08-30`.

Note this is a class the guards cannot see: both audits parse `def`/`abbrev`
heads, so a stale identifier reference inside a docstring is invisible to them
and to the compiler alike. Not worth a detector; worth knowing that a rename's
prose half has no gate at all.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-30 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Round 86 Formalization (`litlfred/qou#8463`)
- Formalized in `QOU.Foundations.CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking` (`folio/quantum-observable-universe/lean/QOU/Foundations/CemeteryBoundaryExclusionCandidateResolutionAlignmentVacuityGateCompletenessDetectorSeededDisjointnessSiblingFieldDriftMasking.lean`).
- 80-dps `mpmath` probe & 2-commit witness (`8c2d0febf29bb89e22f415f36e99b433db4a6e8c` -> `7db0f2c21353c4c150810bb9822c963b3c0ed80d`, `scriptHash = scriptSha256 = c68b728f98350112bedd3f85302ce46d7d3318d556c2797c1bfab1197342b290`).
- PR: https://github.com/litlfred/qou/pull/8463



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. scripts/check-mirror-drift.ts is no longer on main, so the 46-mirror count can't be re-run with its tool; needs a fresh measure.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-22 re-measure and owner card (thread 'Prove Bragg spacing for crystals')
scripts/mirror-drift-audit.py on main: 117 shared FQNs, 80 faithful, 57 drifted, 9 live, of which 5 live DRIFT: QOU.Information.speedOfLight, gravitationalConstant, operationalEntropy (Core/MathConstants.lean), QOU.qReebVectorField (Core/Particles.lean), QOU.Interactions.AlgebraicPrimality.IsAlgebraicallyPrime (Confinement/AlgebraicPrimality.lean). In all 5 the block sibling is the ring-first (§7c) form and the library is ℝ. Owner card posted: library adopts the sibling form, ℝ versions renamed behind the wall. Claimed.

## 2026-12-22 (thread "Prove Bragg spacing for crystals")

PR #17501 (issue #17500): one ring-first definition, real form as theorem, for IsAlgebraicallyPrime, speedOfLight, operationalEntropy, gravitationalConstant, qReebVectorField. Live mirror drift 0. Owner card 2026-12-22 "One definition, R as theorem". Handed to merge steward.

Merged: PR #17501 (2026-12-22).
