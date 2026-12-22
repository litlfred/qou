# lean-verifier — memory

Entry types: **STABLE** (trust it) · **TRAP** (durable failure mode) ·
**BASELINE** (a number — re-measure, never quote from here).

Seeded 2026-08-29 from `AGENTS.md` + the skill (governs where they disagree).
NOTHING is auto-injected here (measured) — read this yourself. Sibling files:

- 2026-11-24: standard restore = base + gap + refresh addons (`lean-cache-restore.sh` apply_addons); base reseed has no `.srcsha` — `session-log.md`
- 2026-11-22: cache branch is now `cat/folio-assistant-sci/lake-cache/qou-v4-24-0`; restored UGB oleans STALE (5/8 of HeckeCompletion cone) — `session-log.md`

- 2026-11-24 TRAP: `559a7210bf5` moved ~all QOU modules to new paths/libs (Q3 restructure); the 2026-11-21 cache is layout-stale (3591/3908 never built). Build the file's cone into a `cp -al` shadow — recipe in `session-log.md` 2026-11-24
- `verification-harness.md` — false greens, partial overlays, exit-139, cone triage, FQN guards
- `authoring-traps-v4-24-0.md` — module moves, lexer tokens, the small-determinant recipe
- `session-log.md` — per-session ledger (append there, not here; restructured 2026-09-03)

---

## STABLE — staleness by LAKE'S OWN SOURCE HASH, not mtime/commit time (2026-10-05)

Every olean in the `a792c46d01b` seed has a `.trace` whose `inputs` holds
`["<abs path>.lean", "<Hash.ofText of the source>"]`. `import Lake` +
`(Lake.Hash.ofText (← IO.FS.readFile p)).val` reproduces it exactly
(KnotTheory: `10187092109162527967` both sides). Equal ⇒ own-fresh; then take the
import closure. Measured: 2540 fresh / 190 changed / 253 no-olean of 2983;
dirty closure 628; only **76** fell in the blocks' cone (rebuilt green in 3.5 min).
Driver: `scripts/lean-blocks-baseline/` (L3, bean `qou-1f1w`).

## TRAP — after a cache restore, `lean-direct-cone.sh` WITHOUT `-B` calls stale oleans "up-to-date" (2026-10-12)

Measured: on a fresh `lake-cache/qou-v4-24-0` restore, the cone tool reported all 21 modules of
#7612 `up-to-date` (313/313), yet `lean` on `QOU/Hecke/MarkovBondLetterColimit.lean` failed with
7 type errors — the restored `SchurWeyl/MarkovTraceInstance.olean` predated `e0adbb6c347`
(`ocneanuMarkovTrace` generalised from ℝ to any field). `scripts/lean_freshness.py` trusts the
restored olean. **Verify a PR against current main with `-B`** (forced rebuild of the QOU cone;
187 modules, 643 s, 4 jobs) or at least compile each changed file directly — a green
"up-to-date" after a restore is evidence about the cache, not the source. A PR (#7750) merged on
the unforced check before this was caught; the `-B` rebuild later confirmed it. (Stream 4, #7735.)

## TRAP — cache tarball stores `content/…` paths; the tree is `folio/…` (2026-10-05)

Extract with `tar xzf - --transform 's,^content/,folio/,'`, or the 2703 QOU oleans
land in a `content/` dir nothing reads. `lean-content-sweep.sh`,
`lean-library-sweep.py`, `lean-shadow-verify.sh`, `lean-restore-gap-oleans.sh`
still glob `content/*` (read, not run) — the first finds zero targets.

## TRAP — `git push` from the shallow main clone streamed GIGABYTES (2026-10-05)

A 2-commit branch: `pack-objects --shallow` had written 1.87 GB after 16 min.
Push instead from a throwaway bare repo: `fetch --depth=1 --filter=blob:none`
the base sha, `fetch` the branch from the local repo, `fetch --deepen=30
--filter=blob:none origin main` until the base is an ancestor of
`origin/main` (check `rev-list --objects br --not origin/main | wc -l` is tiny
— 16 here), then push: 2.6 s. Also: a sibling session may switch the shared
worktree's branch under you — commit with a private `GIT_INDEX_FILE` +
`commit-tree` + `update-ref`.

## TRAP — the LEAN_PATH answer: oleans live one level DEEPER than you think

If `lean` reports `unknown module prefix 'Mathlib'` while listing the directory
you pointed at, the path is one level too shallow: oleans live in
`.lake/packages/*/.lake/build/lib/lean`, not `.../build/lib`. The olean COUNT
does not discriminate (6990 present at the moment the import failed).

`#print axioms` needs no olean: append to a COPY and run `lean` on it from cwd
`/home/user/qou` (or `export ELAN_TOOLCHAIN=leanprover/lean4:v4.24.0`), else `no default toolchain configured`.

## TRAP — the clone is SHALLOW: git cannot date a source against its olean, and presence ≠ currency

`git log -- <file>` bottoms out at the shallow-boundary merge (`b831ff34c3`,
2026-08-29, which shows *every* file as "new file"), so "olean dated Jul 2,
source committed Aug 29" is undecidable from git. Do not argue freshness from it.

**Presence is not currency either.** 2026-09-03: `QOU/Interactions/
GramMatrixH3Symbolic.olean` was present (55 MB, mtime Jul 2) and held ZERO of
the convention-D declarations added 2026-08-15; its import
`HeckeH3GramNondegeneracy.olean` was absent; `Mathlib/Tactic.olean` (Jul 18) was
newer than the QOU oleans built against it. **The 1-second currency test is
`grep -c -a <declName> <olean>`** for a declaration you need. Fix: rebuild the
changed file's whole QOU import cone from current source into a `cp -al`
mirror (`verification-harness.md` §3), never the shared tree — ~4 min for a
light 4-module cone; 207 s for one parent carrying four 40M-heartbeat proofs.

## TRAP — WHERE the QOU oleans live varies per container

2026-08-29: `lake-cache/qou-v4-24-0` extracted to ROOT `.lake/` (3407 mathlib
+ 2275 QOU oleans) and the per-paper `content/…/lean/.lake` tree was a partial
decoy (~726 mathlib, QOU = 0). 2026-09-03, same repo, different container: root
mathlib 6990 but the QOU oleans were ONLY in the per-paper tree (942, 168 of
them rebuilt lean-direct 2026-08-29). **Look at both.** An orchestrator-supplied
`LEAN_PATH.txt` may carry RELATIVE `.lake/packages/…` entries — valid only with
cwd = repo root; absolutise them (cwd resets between calls). 2026-09-04, a third
container: per-paper **1236**, root **9721**, with `Data/Real/Basic.olean` MISS
under the per-paper tree and present at the root — the mirror image of the
2026-09-03 reading, and reading only one of them nearly triggered a redundant
1.6 GB fetch.

## TRAP — MATHLIB oleans split across the two trees; "object file does not exist" ≠ absent

Generalises §2/§6(a) from `QOU/` to **`Mathlib/`**. 2026-09-04: root held
`Mathlib/{Tactic,Data/Real/Sqrt}.olean` but NOT `Algebra/Order/Chebyshev.olean`;
the per-paper tree held Chebyshev but not `Mathlib.Tactic`. Both roots contain a
`Mathlib/` dir, so the **first one on `LEAN_PATH` resolves every `Mathlib.*`
module** and the rest are reported missing. A sibling agent read that error as
*"this Mathlib module is absent from the restored set"*, rewrote a working proof
to route around it, and wrote the false claim into a **source comment and a
commit message** (`67128df5dd`) — the §11 mistake, one library over.
**Fix: `cp -aln` a hardlink UNION mirror of every `.lake/build/lib/lean` from
both trees** (harness §13) — ~0 disk, and both proof routes then compile.
Check the manifests agree on the mathlib rev first; here both were `f897ebcf72cd`.

## STABLE — workspace shape

- Single **root** Lake workspace (`/lakefile.toml`, `/lean-toolchain`); packages
  `qou`→`QOU` (`folio/quantum-observable-universe/lean/`), `ugb`→`UGB`, `leitner2005`→`Leitner2005`.
- A bare root `lake build` is a **no-op** (exit 0, "0 jobs"); name the targets.
- `lean.ref` URIs are package-qualified (`qou:QOU.Torsion.lifting_exists`).
- Toolchain: `export PATH="$HOME/.elan/bin:$PATH" ELAN_NO_OVERRIDE_NOTICE=1`.
- `/usr/bin/time` is not installed; use the bash `time` builtin.
- Root `.lake/packages/mathlib/` is **oleans only**; the Mathlib SOURCE is under
  the per-paper `content/…/lean/.lake/packages/mathlib/Mathlib/`. Find lemma
  names by grepping that source, or the oleans with `grep -rl
  --binary-files=text -F <name>` (single-component names only — dotted names
  are stored as components), then confirm with a `#check` scratch from cwd `$ROOT`.

## STABLE — the restore-first recipe (the whole point of this agent)

**RESTORE → verify lean-direct → SEED.** From-source Mathlib is the last resort.
Prebuilt oleans: orphan branches `lake-cache/<pkg>-<toolchain-slug>` (`v4.24.0`
→ `v4-24-0`), ~2 min vs 30–60 min. Command block: skill §"PROVEN sandbox build
recipe" / §"PRESERVE THE BUILD" — derive the slug from the file. Verification
is `lean`-direct with `LEAN_PATH` at the restored dirs; `exit 0` = checks.

## More sections, by title

Read one when its title matches what you are about to do.

- [STABLE — the 6-line control that PROVES `-DautoImplicit=false` is live (2026-09-13)](memory-stable.md#stable--the-6-line-control-that-proves--dautoimplicitfalse-is-live-2026-09-13)
- [TRAP — `lake build` silently evicts a restored cache](memory-traps.md#trap--lake-build-silently-evicts-a-restored-cache)
- [TRAP — `lean-build-bg.sh`'s anti-eviction guard CANNOT FIRE on a trace-paired restore (2026-09-13)](memory-traps.md#trap--lean-build-bgshs-anti-eviction-guard-cannot-fire-on-a-trace-paired-restore-2026-09-13)
- [TRAP — a guard whose regex needs MORE path components than your listing has is VACUOUS (2026-09-13, mine)](memory-traps.md#trap--a-guard-whose-regex-needs-more-path-components-than-your-listing-has-is-vacuous-2026-09-13-mine)
- [STABLE — cache shortcuts and hazards → `restore-shortcuts.md`](memory-stable.md#stable--cache-shortcuts-and-hazards--restore-shortcutsmd)
- [TRAP — `/tmp/lean-v4.24.0` IS the toolchain; "reclaiming" it bricks Lean](memory-traps.md#trap--tmplean-v4240-is-the-toolchain-reclaiming-it-bricks-lean)
- [STABLE — stream the parts INTO `tar`; do not materialise the tarball (2026-09-11)](memory-stable.md#stable--stream-the-parts-into-tar-do-not-materialise-the-tarball-2026-09-11)
- [TRAP — the restore's temp tarball is ~1.6G and nothing reaps it](memory-traps.md#trap--the-restores-temp-tarball-is-16g-and-nothing-reaps-it)
- [TRAP — when the disk fills, the LEAN TOOLCHAIN ITSELF is the biggest /tmp entry, and deleting it breaks Lean (2026-09-12)](memory-traps.md#trap--when-the-disk-fills-the-lean-toolchain-itself-is-the-biggest-tmp-entry-and-deleting-it-breaks-lean-2026-09-12)
- [TRAP — a "N modules are missing" count taken from a two-root `LEAN_PATH` is WRONG (2026-09-05)](memory-traps.md#trap--a-n-modules-are-missing-count-taken-from-a-two-root-lean_path-is-wrong-2026-09-05)
- [TRAP — `environment already contains 'C' from M` = a stale olean holding a MOVED declaration](memory-traps.md#trap--environment-already-contains-c-from-m--a-stale-olean-holding-a-moved-declaration)
- [STABLE — `lean QOU.lean` (root library, current source) is GREEN — recipe + cache (2026-09-05)](memory-stable.md#stable--lean-qoulean-root-library-current-source-is-green--recipe--cache-2026-09-05)
- [TRAP — mtime is not a staleness test in this tree, and another agent may be building beside you](memory-traps.md#trap--mtime-is-not-a-staleness-test-in-this-tree-and-another-agent-may-be-building-beside-you)
- [STABLE — UGB *IS* in the qou cache as of the 2026-09-06 reseed (corrected 2026-09-11)](memory-stable.md#stable--ugb-is-in-the-qou-cache-as-of-the-2026-09-06-reseed-corrected-2026-09-11)
- [TRAP — seed a cache branch with git PLUMBING, never a checkout](memory-traps.md#trap--seed-a-cache-branch-with-git-plumbing-never-a-checkout)
- [TRAP — seeding route depends on how you built](memory-traps.md#trap--seeding-route-depends-on-how-you-built)
- [TRAP — env failures are routable; "Lean is unavailable" is usually wrong](memory-traps.md#trap--env-failures-are-routable-lean-is-unavailable-is-usually-wrong)
- [TRAP — a sibling `.lean` stub shadows the real declaration](memory-traps.md#trap--a-sibling-lean-stub-shadows-the-real-declaration)
- [TRAP — a slow first `lean`-direct run is COLD PAGE CACHE, not a rebuild](memory-traps.md#trap--a-slow-first-lean-direct-run-is-cold-page-cache-not-a-rebuild)
- [TRAP — a chapter-directory `.lean` DOES have a `.qa.json` sidecar](memory-traps.md#trap--a-chapter-directory-lean-does-have-a-qajson-sidecar)
- [TRAP — false greens and corrupt oleans → `verification-harness.md`](memory-traps.md#trap--false-greens-and-corrupt-oleans--verification-harnessmd)
- [TRAP — a theorem that IS a refutation needs more than the gate → `verification-harness.md` §19](memory-traps.md#trap--a-theorem-that-is-a-refutation-needs-more-than-the-gate--verification-harnessmd-19)
- [STABLE — the honest dispositions when a proof will not close](memory-stable.md#stable--the-honest-dispositions-when-a-proof-will-not-close)
- [STABLE — your verdict IS the gate; do not wait on the dead ones](memory-stable.md#stable--your-verdict-is-the-gate-do-not-wait-on-the-dead-ones)
- [STABLE — small explicit determinants → `authoring-traps-v4-24-0.md` §Recipe](memory-stable.md#stable--small-explicit-determinants--authoring-traps-v4-24-0md-recipe)
- [TRAP — v4.24.0 module moves + notation tokens → `authoring-traps-v4-24-0.md`](memory-traps.md#trap--v4240-module-moves--notation-tokens--authoring-traps-v4-24-0md)
- [TRAP — docstring figures inherit the probe's hardcoded constants → `verification-harness.md` §9](memory-traps.md#trap--docstring-figures-inherit-the-probes-hardcoded-constants--verification-harnessmd-9)
- [TRAP — restored oleans are a SNAPSHOT of the seed commit → `verification-harness.md` §11](memory-traps.md#trap--restored-oleans-are-a-snapshot-of-the-seed-commit--verification-harnessmd-11)
- [STABLE — library rebuild: the DIRTY CLOSURE, and which criterion is sound (2026-09-04, corrected the same day)](memory-stable.md#stable--library-rebuild-the-dirty-closure-and-which-criterion-is-sound-2026-09-04-corrected-the-same-day)
- [TRAP — grep `.beans/` BEFORE opening a bean for a red list (2026-09-04)](memory-traps.md#trap--grep-beans-before-opening-a-bean-for-a-red-list-2026-09-04)
- [BASELINE — re-measure, do not quote](memory-stable.md#baseline--re-measure-do-not-quote)
- [TRAP — `lean`-direct exit 0 certifies against the oleans ON DISK, which after a restore are a SNAPSHOT (2026-09-03)](memory-traps.md#trap--lean-direct-exit-0-certifies-against-the-oleans-on-disk-which-after-a-restore-are-a-snapshot-2026-09-03)
- [BASELINE — seed-closure library rebuild, 2026-09-05 (re-measure, do not quote)](memory-stable.md#baseline--seed-closure-library-rebuild-2026-09-05-re-measure-do-not-quote)
- [TRAP — a segfaulting `lean` can be the TOOLCHAIN, not the olean cache (2026-09-06)](memory-traps.md#trap--a-segfaulting-lean-can-be-the-toolchain-not-the-olean-cache-2026-09-06)
- [TRAP — `pkill -f <script>` kills the shell running it (2026-09-06)](memory-traps.md#trap--pkill--f-script-kills-the-shell-running-it-2026-09-06)
- [STABLE — the SessionStart `lake build` log may already CONFIRM your diagnosis (2026-09-12)](memory-stable.md#stable--the-sessionstart-lake-build-log-may-already-confirm-your-diagnosis-2026-09-12)
- [TRAP — `lean-library-sweep.py` measures the CONTAINER when the olean tree is empty (2026-09-07)](memory-traps.md#trap--lean-library-sweeppy-measures-the-container-when-the-olean-tree-is-empty-2026-09-07)
- [TRAP — an "incomplete" olean tree may be one a `lake build` is WRITING (2026-09-08)](memory-traps.md#trap--an-incomplete-olean-tree-may-be-one-a-lake-build-is-writing-2026-09-08)
