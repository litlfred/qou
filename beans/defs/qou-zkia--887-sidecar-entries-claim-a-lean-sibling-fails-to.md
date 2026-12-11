---
# qou-zkia
$schema: bean/1.0.0
title: 887 sidecar entries claim a Lean sibling fails to compile; measured ~86% false
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-23T10:39:37Z
updated_at: 2026-11-28T15:29:32Z
parent: qou-5vkl
---

## Measured

`887` criteria entries across `258` blocks assert that a block's Lean sibling
fails to compile. Found while deleting three shadowing stubs (`qou-lo1t`,
PR #5533) whose sidecars made this claim — I checked out all three and built
them, and **all three compiled clean, exit 0**.

By criterion:

| criterion | entries |
|---|---|
| `da-reproducibility` | 254 |
| `da-lean-narrative-divergence` | 236 |
| `da-referee-verdict` | 188 |
| `da-overclaim` | 146 |
| `da-vacuous` | 52 |
| `wall-side-statement` | 11 |

**Random sample of 14 of those blocks, compiled with `lean`-direct against a
built import cone: 12 compile, 2 fail.** With my three that is 15 of 17, so
the claim is false roughly 86% of the time.

## Not stale — presenting as current

This is the part that matters. The sidecar staleness mechanism keys on
`source_hashes.lean`, and for **241 of the 258** the recorded hash still
matches the file on disk. Only 14 have drifted, and 3 have no sibling. So
these are not stale entries awaiting a routine re-sweep — they are
fresh-looking entries that a reader, a watcher, or an agent has no signal to
distrust. 188 of them have already hardened into `da-referee-verdict`
"open-objection".

## Cause: two environment artifacts, neither about the Lean

Of the 413 entries carrying error text:

- **83** record `object file '/Users/litlfred/space_cats/qou/.lake/packages/…'
  does not exist` — a **missing-olean** error, from the author's own laptop
  path. The checker ran without a built import cone, so every sibling that
  imports anything failed.
- **83** record `unexpected token 'section'; expected 'lemma'` — a **parse**
  error, not a compile error. It is what a statement-extractor produces when
  it expects a `lemma` and meets `noncomputable section`. The sidecars carry a
  `source_hashes.lean_statement` field, so such an extraction step exists.

The remaining 474 carry no error text at all.

## What would close it

Fix the checker to build the import cone (or skip rather than fail when it
cannot), and to distinguish extractor-parse failure from sibling-compile
failure. Then invalidate and re-sweep the affected criteria across the 258
blocks — `/integration-audit` is the mechanism. The checker lives on the
folio-assistant side, so this is not a qou-only change.

## Do not confuse with

Two of the fourteen genuinely fail (`qou-exists-axiom-2.lean`,
`neutrino-knot.lean`). The claim is wrong at scale, not always wrong; each
block still needs checking rather than a blanket clear.


## CORRECTION to my own numbers above (2026-08-23)

The "887 entries across 258 blocks" and "241 of 258 present as current" figures
are **wrong as a statement of impact**, and I am striking them rather than
leaving them to be quoted.

887 is entries-ever-written. Only **82 are the latest entry for their
criterion** — the live verdict. 805 were already superseded by a later entry.
So the live blast radius was **82 entries across 34 blocks**, not 887 across
258. I measured sidecar lean-hash freshness and read it as "this verdict is in
force"; those are different questions, and conflating them inflated the finding
roughly tenfold.

Also not new: the 2026-06-22 batch from the same `qa-agent-drain` procedure did
this on the `proof-*` axis (~76–86 % FP, drained in PR #2775). This is a
**recurrence**, which is the part that justified acting.

## Measured

255 siblings compiled `lean`-direct against a built import cone, 3-way parallel:
**225 clean (88.2 %), 27 genuine failures, 3 inconclusive** (missing olean in my
environment — the same artifact the batch hit, so neither corrected nor
confirmed).

## Done (PR #5533)

- [`scripts/reaudit-da-compile-claims.py`](../scripts/reaudit-da-compile-claims.py)
  — invalidated **95 entries across 46 blocks** to `n/a` pending re-review.
  Follows #2775's policy: append never rewrite, `n/a` never `pass` (a false
  ground leaves a judgment verdict unsupported, not disproven), genuine failures
  untouched (4 kept).
- [`scripts/qa-evidence-provenance-gate.py`](../scripts/qa-evidence-provenance-gate.py)
  — deterministic, compiles nothing, flags three signatures that cannot bear on
  this repo: a path under another machine's checkout, a missing olean, a
  statement-extractor parse error. Live findings **24 → 2**; both remaining are
  `frobenius-codim-universal`, which genuinely fails.
- `local/devils-advocate-watcher` §"The Lean sibling does not compile" is a
  claim about YOUR MACHINE — the procedure gap that let it recur.

My first drain pass keyed on the prose "fails to compile" and missed twelve
entries that pasted the raw error instead; the gate caught them, and the drain
now keys on the gate's signatures rather than on wording.

## Still open

- **95 invalidated verdicts need genuine re-review.** They are `n/a`, not
  cleared — the blocks may well be defective for reasons the false ground
  obscured. That is a `qa-sweep` / agent re-audit job.
- **4 genuine compile failures** need fixing on their merits:
  `frobenius-codim-universal`, `hadron-half-life`, `q-value-transition`,
  `local-q-zeta-function`.
- **1 inconclusive**: `crossing-energy-decomposition.lean` — needs its cone built.
- The gate is not wired into any workflow. CI is `workflow_dispatch`-only under
  the Actions-billing directive, so it is a hand-run preflight like
  `precision-gates.sh`.

- **2026-11-28 (merge-steward)**: Landed PR `#10043` (`claude/drain-zufe-zzwm-zkia-precision-and-sidecar-qa-20261128` @ `3da1373c284e`) onto `origin/main` at `740a99bd6058f78f9afa99c782c3057755a3d148` (`MISSING: 0`, fixed dead `content/**/*.qa.json` glob across `3,611` sidecars). Marked `completed`.
