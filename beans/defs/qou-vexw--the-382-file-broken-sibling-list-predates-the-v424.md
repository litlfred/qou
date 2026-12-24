---
# qou-vexw
$schema: bean/1.0.0
title: The 382-file broken-sibling list predates the v4.24 lambda reservation, so it undercounts
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T11:50:38Z
updated_at: 2026-12-22T15:11:51Z
parent: qou-trd0
---

Found while trying to verify an appended section in
`folio/quantum-observable-universe/mass-theory/frobenius-codim-universal.lean`
(PR on branch claude/agent-discussions-queue-gibk4e).

That file does not parse under the pinned toolchain, on `main`, unmodified:

```
main-fcu.lean:37:19: error: unexpected token 'λ'; expected '(', '[', '_', '{', '⦃' or identifier
main-fcu.lean:38:42: error: unexpected identifier; expected 'lemma'
main-fcu.lean:46:63: error: unexpected token 'λ'; ...
main-fcu.lean:112:60: error: failed to synthesize OfNat ℝ 0
```

Reproduced by `git show origin/main:<path>` into a temp file and running
lean-direct against the restored oleans — byte-identical first errors to the
working copy, so it is not branch drift.

**But it is NOT on the genuine-breakage list.**
`docs/audits/2026-06-28-content-sibling-compile-sweep.genuine.txt` has exactly
382 entries and `frobenius-codim-universal` is not among them. So the file was
green when that sweep ran and is red now.

**The cause is almost certainly the toolchain bump, not authoring drift.**
Bean `5wld` records that v4.24 made `λ` a reserved token and that
`SkewSYT.lean` uses it as the partition variable in 213 places. Same class
here: `∀ λ, …` and `(λ : Λ)` binders. The sweep was taken 2026-06-28, before
the repo moved to `lean-v4.24.0` (`lean-toolchain`), so **the 382 number is a
pre-bump census and understates today's breakage by an unmeasured amount.**

Two things to do, in order:

1. **Re-run the sweep under the current toolchain** and regenerate
   `*.genuine.txt`. Until that happens, every downstream statement keyed to
   "382" — bean `2ti7`'s attack order, the per-chapter density counts
   (mass-theory 72, quantum-observable-universes 63), and any claim that a
   given file is *not* known-broken — is reasoning from a stale census. Note
   `2ti7` is `completed`, so nobody is watching this number.
2. **Then decide the λ class as one decision, not per file.** It is mechanical
   (rename the binder) and hits an unknown number of files; `5wld` already
   scoped the identical fix for one 922-line file. Batch it.

**Why CI did not catch it:** `lean-content-siblings.yml` is diff-scoped — it
gates siblings a PR *touches*, so a toolchain bump that reddens files nobody
edits passes silently. And under the 2026-06-30 Actions-billing directive the
workflow is `workflow_dispatch`-only anyway.

**Cheap repro** (~2 s once oleans are restored; the whole-file run needs no
`lake build`):

```bash
export PATH="$HOME/.elan/bin:$PATH"; export ELAN_TOOLCHAIN=lean-v4.24.0
export LEAN_PATH=$(ls -d $PWD/.lake/packages/*/.lake/build/lib/lean | tr '\n' ':')
lean folio/quantum-observable-universe/mass-theory/frobenius-codim-universal.lean
```

Note the olean dirs end in `.lake/build/lib/lean`, not `.lake/build/lib` — the
shorter path is what `AGENTS.md` implies and it silently yields
`unknown module prefix 'Mathlib'`.

**Scope note (a):** this is "the census is stale", not "the corpus is more
broken than believed" — the delta is unmeasured, and step 1 is what measures
it. It could be small.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8411, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Re-measured 2026-12-19 (main 07510cc4c, scripts/lean-content-sweep.sh -j 3)

Full sweep: 1080 content-block .lean files, **1060 green, 20 red**. The library cone (1148 modules) rebuilt into the shadow with no failures. Before the run, 139 Mathlib modules that content files import were missing from the local cache; they were built from source with lean-direct (untraced, so a `lake build` would evict them).

Against the 382-entry list (docs/audits/2026-06-28-content-sibling-compile-sweep.genuine.txt, paths content/ -> folio/): **4 are still red**, 378 are green or gone (135 of those files no longer exist). 16 reds are new since that list.

The 20, by class:

- **11 source errors (real):**
  - `folio/quantum-observable-universe/eightfold-way/meson-octet-decomposition.lean` — 69:48: error: typeclass instance problem is stuck, it is often due to metavariables
  - `folio/quantum-observable-universe/knots-particles-confinement/colour-factor-nucleon-blind.lean` — 31:23: error: Application type mismatch: The argument
  - `folio/quantum-observable-universe/knots-particles-confinement/magic-shell-coupling-kappa.lean` — 81:2: error: unsolved goals
  - `folio/quantum-observable-universe/mass-theory/crystal-r-matrix-sub-lemma.lean` — 80:5: error: unknown tactic
  - `folio/quantum-observable-universe/mass-theory/unified-iterative-correction.lean` — 54:4: error: Tactic `rfl` failed: The left-hand side
  - `folio/quantum-observable-universe/mass-theory/wedderburn-bratteli-recursion.lean` — 156:58: error: Application type mismatch: The argument
  - `folio/quantum-observable-universe/mechanics-of-the-aether/quantum-volume.lean` — 46:6: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern
  - `folio/quantum-observable-universe/nuclear-interactions/bar-involution-invariance.lean` — 61:47: error: unsolved goals
  - `folio/quantum-observable-universe/predicted-spectra/cs-gram-determinant-ratio.lean` — 31:31: error: Application type mismatch: The argument
  - `folio/quantum-observable-universe/predicted-spectra/weak-kms-passivity-and-neutron-lifetime-proof.lean` — 35:49: error: Application type mismatch: The argument
  - `folio/quantum-observable-universe/predicted-spectra/weak-kms-passivity-and-neutron-lifetime.lean` — 59:5: error: Invalid projection: Projections cannot be used on functions
- **6 unverifiable here — `unknown module prefix 'MassEndomorphism'`:** these import other content blocks as modules (e.g. `import MassEndomorphism.MarkovTraceHeckeFunctional`, the `MassEndomorphism.+` glob library in the paper lakefile). The sweep does not build content-block modules into its shadow, so these cannot be checked by it; not evidence of a source defect.
  - `folio/quantum-observable-universe/mass-endomorphism/light-nuclei-a2-bond-tail.lean`
  - `folio/quantum-observable-universe/mass-endomorphism/markov-trace-axiomatic-closed-form.lean`
  - `folio/quantum-observable-universe/mass-endomorphism/markov-trace-hecke-functional.lean`
  - `folio/quantum-observable-universe/mass-endomorphism/q-hecke-seminormal-character-closure.lean`
  - `folio/quantum-observable-universe/mass-endomorphism/sequential-capture-variance-factor.lean`
  - `folio/quantum-observable-universe/mass-theory/writhe-normalised-markov-invariance.lean`
- **3 unverifiable here — UGB olean missing:** the sweep does not build the UGB package.
  - `folio/unital-groebner-bases/unital-groebner-bases-chapter/division-algorithm.lean`
  - `folio/unital-groebner-bases/unital-groebner-bases-chapter/s-polynomial-decomposition.lean`
  - `folio/unital-groebner-bases/unital-groebner-bases-chapter/s-polynomial.lean`

Measurement only, no source changed. Status stays todo: the 11 source errors are the live list; the 9 unverifiable need the sweep to build content-block libraries (MassEndomorphism.+) and the UGB package first.

## 2026-12-19 (later): the 9 unverifiable are green; sweep fixed

- The 11 source errors are fixed in PR #16036.
- The 9 unverifiable files all compile clean once their imports are built. None has a source defect.
- PR #16050 teaches `scripts/lean-shadow-verify.sh` to rebuild content-block modules (MassEndomorphism.+) and UGB modules into the shadow. Run on the 9 files, the sweep reports `swept 9, RED 0`.
- Once both PRs merge, nothing on this list is left red. The remaining step is to close this bean after a full re-sweep on main.

## 2026-12-22 — closed: the census was re-run and is zero-red (thread "Drain the stability backlog chores")

Both steps this item asks for are done on main (25651c4f38):
1. **Re-run the sweep under the current toolchain.** `docs/audits/2026-09-13-every-content-sibling-compiles-zero-red.md` re-ran `scripts/lean-content-sweep.sh` over every content sibling: "=== swept 938, RED 0 ===". Its TSV (`docs/audits/2026-09-13-content-sibling-compile-sweep.tsv`, 938 rows) lists `content/quantum-observable-universe/mass-theory/frobenius-codim-universal.lean` as `0 0` (exit 0, no errors). The toolchain at that commit is `leanprover/lean4:v4.24.0`, the same as main's today. So the 382-entry 2026-06-28 list is superseded, not undercounting.
2. **The λ class.** The trigger file now has no `∀ λ` or `(λ :` binder (grep on main finds none), and the 938/0 sweep shows no file left red by the reserved token.

Downstream numbers keyed to "382" are stale history; the live census is the 2026-09-13 one.
