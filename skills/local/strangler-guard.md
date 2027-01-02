---
name: strangler-guard
description: >-
  Keep a finished strangler finished. Use when a commit or PR touches Lean or a
  ratchet baseline, when merging a qou PR, when a lean-qa ratchet goes red on
  main, or when starting or closing a strangler migration (transcendental
  boundary, per-theorem transcendental, generic base ring, MathlibExt namespace,
  divided powers, Coev routing, local classical use, pre-transcription functor
  boundaries T0..T5). Runs every strict lean-qa ratchet diff-scoped, so only crossings the
  change itself adds are reported, and refuses baseline growth.
---

# Strangler guard

qou drives several migrations strangler-style: a drain-only ratchet (script +
baseline JSON + `--check`) fences a line, the backlog is moved across it in
small PRs, and the baseline only shrinks. The ratchets are the `strict` rows of
`scripts/lean-qa.py` (`--fast`).

**Why this skill exists (2026-12-04).** Every strangler that reached zero
regrew. On main 673c10b84 three of four ratchets were red: 11 analytic modules
outside `QOU/Transcendental/` a week after the boundary hit 0, 21 new
`MathlibExt/Voltage*` files in a `QOU.*` namespace, and the base-ring check,
which was already red the day after its baseline was written. Cause: nothing
ran the ratchets when work landed. `lean-qa.py --fast` was a hand-run preflight
and a whole-tree `--check` cannot gate a PR while a backlog exists.

## The tool

`scripts/strangler-ratchet-diff.py` runs each strict ratchet on the working tree
and on the merge base and reports only findings that are new or larger here. It
also reports any `docs/audits/*baseline*.json` that gained an entry or a count.
A new ratchet registered in `lean-qa.py` as `strict` with `--check` is picked up
with no edit here.

| When | Command | Effect |
|---|---|---|
| Every `git commit` that stages `.lean` or a baseline | run by `scripts/pretooluse-bash-dispatch.sh` as `--base HEAD --warn --quiet` | warning in the session, never blocks (~40 s) |
| Before sending a PR to the merge thread | `LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 15 python3 scripts/strangler-ratchet-diff.py` (merge base with `origin/main`) | fix every line it prints |
| Merging agent, per PR | same, on the PR head | **blocks the merge** on exit 1 (see Gate status) |
| Post-merge sweep on main | `nice -n 15 python3 scripts/lean-qa.py --fast` | red row → bean + follow-up PR, or a sibling if a strangler reopened |

Exit codes: 0 clean, 1 crossing found, 3 merge base unavailable (UNKNOWN, never
PASS). In a shallow clone it deepens the fetch (`--no-tags`) to find the merge base; it never
compares against an origin/main that is ahead of HEAD.

Speed (2026-12-26). The ratchets run in a pool of `-j/--jobs` workers (default 4;
`--jobs 1` is serial), with the same output. `--fast` is **opt-in** until the
owner approves it as the default. It gives the same verdict in a few minutes: per-file ratchets run on
small base/head trees (scripts/, docs/audits/, the changed files), and cross-file
ratchets are skipped when no path they scan changed. Any ratchet whose script,
helper, `lean-qa.py` or config file changed falls back to the full trees.
The merge gate uses the default (`--full`) until then; a full run on main stays
the backstop either way.

### Scratch & refspec hygiene (`2026-12-16` — STRICT)

- **Automatic & manual `$TMPDIR` base-archive pruning:** Each extracted merge-base tree (`strangler-ratchet-base-v4-<sha>`) occupies `~587 MB`. `scripts/strangler-ratchet-diff.py` automatically garbage-collects stale `strangler-ratchet-base-*` directories untouched for `> 30` minutes before extracting a new base archive. During rapid swarm waves, coordinators/stewards may also sweep stale caches older than 20 minutes via `find "${TMPDIR:-/tmp}" /tmp -maxdepth 1 -name 'strangler-ratchet-base-*' -mmin +20 -exec rm -rf {} + 2>/dev/null || true` — **never** run an age-unbounded `rm -rf $TMPDIR/strangler-ratchet-base-*` while sibling workers are active, or an in-flight sibling ratchet run will lose its `.findings-*.json` memos mid-check. To isolate a single worker's run completely, set `TMPDIR=/tmp/w<slot>-ratchet-tmp` with an `EXIT` trap removing `/tmp/w<slot>-ratchet-tmp`.
- **Refspec-scoped `--no-tags` fetches & `zsh` `${branch}` quoting:** Before running `strangler-ratchet-diff.py --base "$(git merge-base HEAD origin/main)"`, fetch strictly with `nice -n 15 git fetch -q --no-tags origin "+refs/heads/${branch}:refs/remotes/origin/${branch}"` (or `'+refs/heads/main:refs/remotes/origin/main'`). **Never** run bare `git fetch origin` (which pulls multi-GB `lake-cache/*` objects and tags), and **always** brace `${branch}` in `zsh` (`"$branch:refs/..."` triggers `zsh`'s `:r` rootname history modifier and corrupts `:refs` into `efs`).
- **Rebase onto `origin/main` BEFORE running `strangler-ratchet-diff.py` across major folder moves & share `TMPDIR` (`2026-12-30`):** Across bulk directory splits or renames (such as `#21664`'s `34,726`-path split `folio/quantum-observable-universe/<chapter>/` → `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/<chapter>/`), running `strangler-ratchet-diff.py --base origin/main` from a pre-move merge-base triggers `N × git log --follow` rename-history lookups across tens of thousands of paths (multi-hour hangs), while per-worker private `TMPDIR`s extract duplicate `~587 MB–1.7 GB` merge-base trees (`N × 1.7 GB` disk exhaustion on shared `< 6 GB` hosts). **Always** `git rebase origin/main` onto post-move `origin/main` **first**, and on multi-worker hosts share `TMPDIR=/tmp/qou-ratchet-shared` under single-threaded throttling (`TMPDIR=/tmp/qou-ratchet-shared LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 15 python3 scripts/strangler-ratchet-diff.py --fast --jobs 1 --base origin/main`).

## Fixing a finding

- **transcendental-boundary:** move the analytic part to
  `QOU/Transcendental/<same path>.lean`; keep the algebraic statement outside
  over a generic ring or as a ring symbol with its cut (owner ruling
  2026-11-27). Repoint content-block siblings' imports.
- **base-ring:** restate over a generic `CommRing R` (units where you divided);
  if the file is typed over ℝ/ℂ in substance, it belongs behind the boundary.
  Ring first: a field-only step becomes a named hypothesis discharged in a
  separate instantiation lemma (`qou-lean-rules` §7c).
- **divided-power** (owner 2026-12-07, *"No fractions. Lots doing divided
  powers. Follow corpus"*): no rational constant enters a ring statement as
  `⅟n`, `Invertible n` or `Ring.inverse n`; clear the denominator or state it
  with divided powers, following the corpus's divided-power files
  (`qou-lean-rules` §7c).
- **mathlibext-namespace:** use the namespace Mathlib would use, or move the
  file out of `MathlibExt/` if it is QOU-specific.
- **transcendental-per-theorem** (owner 2026-12-04): move algebraic lemmas of the
  file to Core over a commutative ring (keep names with `export`), re-prove
  convenience proofs algebraically, keep one `Archimedean step: T1|T2|T3 <decl>`
  per module; a bridge-leak means a non-bridge imports `Transcendental/Bridges/`.
  See `qou-lean-rules` §7e. A statement is archimedean when it uses an analytic token,
  names an analytic definition, raises to a real or complex exponent (`x ^ y` with
  y : ℝ/ℂ, `Real.rpow`, `cpow`) or takes a norm `‖·‖` (owner card 2026-12-14, "Teach the
  audit real powers"); `x ^ n` with n : ℕ/ℤ and `|x|` stay algebraic. Debt is
  algebraic + analytic-proof + (archimedean − 1), so a module with several archimedean
  statements still owes the split. `--selftest` runs the fixtures.
  Grown modules (owner 2026-12-11, card "Core moves, then split per
  precedent"): after the Core moves, the leftover archimedean statements may be
  split one per module as in c32c2d784 (chain under `<File>/`, names unchanged,
  defs/private/classical items and algebra stay in the main file, importers keep
  the main import beside the chain end). Check `lean-duplicate-fqn-audit.py`
  and `strangler-ratchet-diff.py` before handing over. Example: #13564.
- **coev-routing** (once PR #11316 merges): route the non-constructive step
  through `Located` / `WithinResolution` / `AdicCut` / a named `[Coev]`
  conjecture.
- **saddle-exactness** (milestone qou-sdx0): give the saddle location in exact
  form (closed form over Q, Q(zeta), rational multiples of pi, radicals, or a
  named root of an explicit Z-polynomial with a root selector such as the sign of
  Im or a rational bracket) and prove the critical equation there. A decimal,
  `Float`, or a location known only by compactness / choice / IVT is a hit; so is
  a saddle docstring that says "numerically", "≈" or "truncated". If the point is
  pinned exactly later in the same declaration, list the marker with that reason
  in `scripts/saddle-exactness-exclusions.json`.
- **nonexact-compute** (milestone qou-sdx0): compute the value exactly (ℚ(q), ℤ[ζ],
  a named algebraic number, an exact rational) and only evaluate at the end as a
  closed-form cut. A new root finder, fit, PSLQ identification, quadrature, series
  truncation without a closed-form remainder, `mp.dps`, typed-in float with 4+
  digits, or `f64`/`Float` is a hit. Empirical inputs go in a labelled input table.
  A probe that only checks an already-proved exact value may be listed with that
  reason in `scripts/nonexact-compute-exclusions.json`.
- **local-classical** (epic qou-4ljd, owner card 2026-12-05 "Add Decidable
  hypotheses"): do not add the `classical` tactic, `open Classical` or a
  `Classical.*` / `Exists.choose` constant. If the proof decides an equality or
  membership, take `[DecidableEq α]` / `[DecidablePred p]` as a hypothesis; if a
  definition picks a witness, give it explicitly or search a finite set; use
  `Finset.cons_induction` instead of `classical` + `Finset.induction_on`; and
  write `exact absurd h (by omega)` rather than letting `omega` close a goal that
  is not arithmetic (that reaches `Classical.choice`). After a drop, lower the
  baseline with `scripts/local-classical-ratchet.py --shrink`.
- **result-completeness** (owner 2026-12-07, issue #13032): every result is
  proved here (statement, narrative proof, resolving `lean.ref`, a current
  agreeing QA verdict), a conjecture with a bean, or `provedIn` an external
  paper. The fix for each finding is in
  [`result-completeness`](result-completeness.md). After a drop, lower the
  baseline with `scripts/result-completeness-ratchet.py --update`.
- **pre-transcription** (owner 2026-12-08, milestone `qou-5vkl` / `qou-pt00` /
  `qou-pt01`): enforces the Bruguières–Bressler functor-boundary stratification
  `T0 -> T1 -> T2 -> T3 -> T4 (-> T5)` across `QOU/`. Files under
  `QOU/PreTranscription/T0*`, `T1*`, `T2*` must stay at or below their hard stage
  ceiling (`T0`: zero rings/linearity/modules/matrices; `T1`: ring-free
  `Setoid`/`Quotient`/`ObservableQuotient`; `T2`: `[CommRing R]` /
  `[Preadditive D] [Linear R D]` / `[Ring E] [Algebra R E]` with zero
  `Module`/`LinearMap`/`ModuleCat`/`TensorProduct`/`Matrix`/`[Field]`), and
  existing tracked modules in `docs/audits/pre-transcription-baseline.json`
  never regress to a higher stage (`GREW`). Fix a finding by uplifting the new
  material to `[Preadditive D] [Linear R D]` / `[CommRing R]` (`T2`) or keeping
  `ModuleCat` (`T3`) and `Matrix`/`[Field]` (`T4`) in post-transcription modules.
  After uplifting an existing module to a lower stage, lock in the gain with
  `python3 scripts/pre-transcription-audit.py --shrink`.
- **axiom-level** (owner 2026-12-29, *"what needs observability axioms?"*; epic
  `qou-x2v3`): `scripts/axiom-level-audit.py --check`. Every `def:` and `ident:`
  page is read once, and its entry in `docs/audits/definition-level-verdicts.json`
  says the level it is worded at, the earliest level it could live at, and the
  observability axiom it uses. A new or changed page prints `UNREAD` or
  `EXPIRED`: read it and write the entry (the levels are in the script's
  docstring). `axioms-not-in-lean` and `tau-not-in-lean` name pages that assume
  more than the Lean they cite; drop the assumption from the page (content, so
  it needs the owner's card) or cite the Lean that uses it. Warns only. After a
  drop, `--shrink`.
- **vacuum-aether** (epic `qou-dq3c`): `scripts/vacuum-aether-axiom-audit.py
  --check` counts over-hypotheses in Lean and on pages. Warns only.
- **matrix-use** (owner 2026-12-12, *"change all lean Matrix uses to End() uses
  where possible"*): restate structural statements over a `Monoid` / `Module.End`
  and keep entry literals in a thin concrete file. Technique, applicability test,
  shard procedure and inventory: [`matrix-to-end`](matrix-to-end.md). After a
  drop, lower the baseline with `scripts/matrix-use-ratchet.py --shrink`.
- **half-power** (owner 2026-12-11, *"where can restate w/o q^½ do so"*; bean
  qou-ewqp): a power of q or q₀ with an odd-over-2 exponent, a square root of q
  adjoined as data (`t ^ 2 = q`), or a name carrying one (`qHalf`), in Lean or
  in a content `.md`. Restate over ℤ[q^{±1}]: class (a) the parameter change
  q^½ ↦ q, class (b) clear the factor; keep class (c) (Jones/Kauffman
  comparison, framing, modular double, ramification). Each restatement is
  content, so it needs the owner's card. Survey:
  `docs/audits/2026-12-11-half-power-survey.md`. After a drop, lower the
  baseline with `scripts/half-power-audit.py --shrink`.
- **Choosing where to strangle** (owner 2026-12-12): rank shards with
  `scripts/strangler-rank.py <ratchet>` (the graph-detangle skills: downstream
  counts over modules reachable from `QOU.lean`, import-cycle check, directory
  cut points), not by hand. Report the ranking method in the PR body.
- **external-formulas (`F22`–`F30`, owner 2026-12-25):** run
  `python3 scripts/external-formula-ratchet.py --check` (baseline
  `docs/audits/external-formula-baseline.json`, registered in `compute-qa.py`
  and `docs/coordination/strangler-instances.json`). Comparing predictions
  against cited external experimental datasets (CODATA 2022, PDG 2024, AME2020,
  NuFIT, Planck, FLAG, LIGO/NICER) on the target side is always permitted with
  explicit citation and provenance. Adding a new probe that feeds an outside
  continuum formula, published empirical/universal fit, or external numerical
  input into the prediction itself fails the ratchet unless derived from QOU.
  Drain each `F22`–`F30` dependency by replacing it with a QOU derivation and
  shrinking `docs/audits/external-formula-baseline.json`.
- **baseline grew:** never absorb growth. The only legitimate growth is a
  designed admit (`base-ring-audit.py --shrink` admitting a module that left the
  transcendental baseline, `coev-routing-audit.py --admit-moved` on a git
  rename), or a new file whose types come from a stack already excepted as
  field-bound, with the exception naming that stack's bean (owner card
  2026-12-11, first case #13460 tied to hkmt). Say so in the PR body with a line `Strangler-admit: <ratchet> <n> —
  <reason>` so the merging agent can accept it.

Never weaken a statement, add `sorry`, an `axiom`, a trivial `True` or
`native_decide`, or hand-edit a baseline to get past a ratchet.

## Gate status

**Blocking in the merge queue; warnings everywhere else** (owner card
2026-12-04, *"Block on merge queue only"*; ledger row in
`docs/coordination/owner-rulings.md`).

- **Merge queue: BLOCKS.** Before merging a PR, the merging agent runs
  `python3 scripts/strangler-ratchet-diff.py` on the PR head (merge base with
  `origin/main`). Exit 1 means the PR adds a NEW crossing or grows a baseline:
  do not merge it. Send the finding back to the PR's thread and merge the rest
  of the queue. Baseline growth with a `Strangler-admit:` line in the PR body
  whose reason is a designed admit (detector widened, module renamed into the
  boundary) is accepted. Exit 3 (merge base unavailable) is UNKNOWN: deepen the
  fetch and re-run; never treat it as a pass.
- **Commit hook and PR checks: warn only.** The PreToolUse commit hook and any
  per-PR or CI run stay warnings, so a session is never bricked and authors can
  push work in progress.
- **Backlog never blocks.** Only what the PR itself adds counts.

Why: in the four hours after the guard landed as warn-only, 38 crossings
reached main (1 boundary module, 37 base-ring files) from other threads'
merges.

## Starting or closing a strangler

1. A strangler starts with its ratchet, not after: script with `--check`,
   `--selftest`, a drain-only baseline, and a `strict` row in `lean-qa.py`.
2. It is closed when `--check` exits 0 with an empty (or frozen, owner-approved)
   baseline. Closing does not end the work: this guard is what keeps it closed.
3. When a ratchet goes red on main, find the PR that crossed (the diff tool on
   each recent merge), tell its thread, and fix forward.

## Where the technique lives now (2026-12-12)

The general process, the Lean specialisation and one technique skill per
strangler are in the knowledge graph, not here: `code-strangulation`
(cat-harness `sdlc-core`, process `Process_CodeStrangulation`),
`lean-strangler` (folio-assistant-sci, process `Process_LeanStrangler`) and
`lean-strangler-<id>` for each ratchet above, including `matrix-to-end`.
qou's milestones are instances, recorded with their beans and PRs in
[`docs/coordination/strangler-instances.json`](../../docs/coordination/strangler-instances.json).
This file stays the qou preflight; where it and a KG skill disagree, the KG
skill wins.

Rules added 2026-12-12: choose the next shard by ranking with the
`graph-detanglement` skill (downstream count, cut points, cycles), not by hand;
state Matrix uses as `Module.End` statements over a commutative ring with
freeness only where needed (owner: generality, not shorter proofs); one git
worktree per agent; after a rebase-merge, merge main into stacked branches
instead of rebasing them; run `strangler-ratchet-diff.py` in the background
(about 5 minutes).
