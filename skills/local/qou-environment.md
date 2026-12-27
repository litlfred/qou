---
name: qou-environment
description: "Starting MCP servers on demand, Lean setup, the local Mathlib cache and the lake-cache restore recipe with its measurements, the retired remote MCP server, and the session-start hook."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# QOU environment: MCP, Lean setup and caches

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## MCP servers start on demand (owner directive, 2026-11-20)

Owner, verbatim: *"MCP should only start up if an agent needs the tools. The
agent should look at the process and what it needs and then make a decision."*

Every server in `.mcp.json` runs through
[`scripts/mcp-lazy.py`](../../scripts/mcp-lazy.py). At session start it connects in
under 0.1 s and exposes **one** tool, `start`; the real server is not running.
Its description says what the server provides, when it is worth starting, what
it costs, and the cheaper route that needs no MCP. The commands and those texts
live in [`scripts/mcp-lazy.json`](../../scripts/mcp-lazy.json).

**Decide before you start one.** Look at the task. If it needs the tools, call
`mcp__<server>__start` (pass a one-line `reason`), then call `RefreshMcpTools`
to load the real tools. If a cheaper route covers it, use that instead:

| server | provides | cheaper route without MCP |
|---|---|---|
| `paper-assistant` | `corpus_search` and the platform tools (~74) | `bun scripts/corpus-search.ts "<topic>"` |
| `lean-lsp` | goal states, diagnostics, Mathlib search | `lean -DautoImplicit=false -s 65536 <file>` (lean-direct) |
| `paper-search-mcp` | external paper search and PDF download | `library/INDEX.md` and `library/*/sections` |
| `openalex-paper-search` | OpenAlex author and work metadata | `folio/references/` for cited works |

Why. Measured 2026-11-20 on a fresh container: all four eager servers hit the
30 s connect timeout at session start. Run by hand, two of them could never
start: `paper-search-mcp` was unpinned and broke on mcp 2.x (now pinned
`mcp<2`), and `alex-mcp` needs `OPENALEX_MAILTO`, which is not set here. A
failed `start` now returns the backend's stderr tail as the tool result.


The [lean-lsp-mcp](https://github.com/oOo0oOo/lean-lsp-mcp) server is
configured via `.mcp.json`. It provides Claude Code with:

- Diagnostics, goal states, hover docs, completions
- LeanSearch, Loogle, Lean Finder, Lean Hammer search tools
- Code actions ("Try This"), profiling, axiom verification
- Local project search (requires ripgrep)

### Setup (ChromeOS / Crostini)

Prerequisites: `git`, `curl`.

Use the `lean_setup` MCP tool (provided by paper-assistant). It installs:
uv, elan, the Lean toolchain pinned in the **root** `lean-toolchain`,
Mathlib cache, ripgrep, and runs `lake build` in the **root Lake
workspace**.

Alternatively, from the command line:

```bash
# Build every paper at once from the root workspace
lake exe cache get && lake build

# Or build a single paper package
lake build QOU        # quantum-observable-universe
lake build UGB        # unital-groebner-bases
lake build Leitner2005   # leitner2005-formal-groups
```

### Local Mathlib cache

To avoid re-cloning Mathlib from GitHub on every fresh `.lake/` build,
keep a persistent local clone one directory above the repo:

```bash
cd ..  # parent of the repo root
git clone https://github.com/leanprover-community/mathlib4.git
```

The build tools automatically detect this clone (configured in
`lean-mcp.config.json` → `lean.local_mathlib_path`) and set a git
`insteadOf` redirect so Lake fetches from the local clone instead of
GitHub. This is transparent — no changes to `lakefile.toml` needed.

| Config key | Default | Purpose |
|-----------|---------|---------|
| `lean.local_mathlib_path` | `../mathlib4` | Path to local clone (relative to repo root) |
| `lean.mathlib_git_url` | `https://github.com/leanprover-community/mathlib4` | Upstream URL to redirect |

The `lean_build` tool warns if the local clone is >7 days stale and
offers `update_local_mathlib: true` to fetch the latest commits.
Shell scripts use `scripts/lib/lean-env.sh` for the same logic.

### Remote VM Cold-Pickup Clone & Swarm Bootstrap

On a fresh remote VM, **never** run a bare `gh repo clone litlfred/qou` (which fetches `7+ GB` of historical `cat/folio-assistant-sci/lake-cache/*` orphan branches). Clone `main` single-branch and run the idempotent bootstrap script once on `main`:

```bash
gh repo clone litlfred/qou /home/antigravity/litlfred/qou -- --single-branch --branch main
cd /home/antigravity/litlfred/qou
bash scripts/swarm-vm-bootstrap.sh --workers 10 --wt-root /home/antigravity/wt
```

`scripts/swarm-vm-bootstrap.sh` mounts `cat-harness`/`folio-assistant` via `.github/mount-from-lock.sh`, installs `bun` dependencies, restores the base Mathlib + QOU oleans (`scripts/lean-cache-restore.sh`), excludes the 6 platform mounts in `.git/info/exclude`, seeds worker worktrees with `0`-byte symlinked caches + `cp -aln` hardlinked QOU oleans, and pre-warms `/tmp/strangler-ratchet-base-*` once on `main`.

#### Manual fallback when auto-detection fails (cache 403 / LSP timeout)

In sandboxed cloud environments the auto-detection sometimes does not
fire (no `lean-mcp.config.json` evaluation reaches the LSP context),
and **`lake exe cache get`** returns 403 forbidden on every shard
(typically 7335+ download failures). When this happens
**`lean_diagnostic_messages`** also times out at 60 s because no
prebuilt oleans exist.

**Step −1 (owner, 2026-12-07): check that a WARM cache exists, use it, and if it does
not, build it and publish it for the next agent.** Before any Lean work that compiles
paper modules (verification, a batch over many files, a noncomputable/strata sweep):

1. Find the newest paper cache: list `cat/folio-assistant-sci/lake-cache/qou-v4-24-0*`
   with `git ls-remote`, and read each tip's commit date with
   `gh api repos/litlfred/qou/commits/<branch>` (cheap; do not `git fetch` them all).
2. If the newest is recent enough for your files (their modules are in it and main
   has not moved far), restore it and work against it with `lean-direct-cone.sh`.
3. If it is stale or missing your modules, **you** refresh it. Before you start,
   claim it as a bean (type task, parent your epic) that names your session, the
   exact command, an **ETA**, and a **failure deadline** ("if this note is not
   updated by T, the claim has failed; take it over"). Then run
   `scripts/lean-direct-cone.sh --all -k -j<cores>` on main, publish the oleans with
   `scripts/lean-publish-refresh-oleans.sh` (the inverse of
   `scripts/lean-restore-refresh-oleans.sh`; it stages the parts under GitHub's 2 GB
   push limit, then moves the refresh branch in one step), record the branch on the
   bean, and close it. In a cloud session a background command stops after 2 hours,
   and a detached one about 10 minutes after the thread goes quiet: run the build in
   2-hour pieces (each resumes where the last stopped), publish after each piece,
   and move the bean's ETA when the rate changes.
4. Check for such a claim first: if another agent holds a live one, wait for its
   ETA instead of starting a second build.
5. Break the dependent work into small pieces (one file, or a few, per commit and
   PR), so a stopped run loses one piece, not the batch.

Why: on 2026-12-07 a 40-file noncomputable sweep rebuilt cold modules file by file
(24 min for one module) because the newest cache was 12 days old; nobody had
refreshed it, and nothing told the next agent to.

**FASTEST FIRST (Step 0): restore prebuilt oleans from the `lake-cache/*`
orphan branch — ≈2 min vs a 30–60 min from-source build.** A full build is
preserved on `lake-cache/qou-v4-24-0` (slug matches `cat lean-toolchain`).
Only if the restore misses do Steps 1–3 (source clone + from-source build) —
and **SEED the cache branch afterwards**. Full slug/seed rules:
[`lean-environment-setup.md` §"PRESERVE THE BUILD"](lean-environment-setup.md).

```bash
# Step 0 (FASTEST — try before Steps 1–3): restore prebuilt oleans from the
# lake-cache orphan branch whose slug is DERIVED from the pinned toolchain
# (future-proof, works from any subdir, CRLF-safe).
ROOT=$(git rev-parse --show-toplevel); TGZ=$(mktemp)
trap 'rm -f "$TGZ"' EXIT INT TERM   # ~2.4G scratch tarball; NOTHING else reaps it
SLUG=$(cut -d: -f2 "$ROOT/lean-toolchain" | tr -d '\r' | tr . -)   # v4.24.0 -> v4-24-0
. "$ROOT/scripts/lib/lake-cache-family.sh"   # branch name comes from qou.json
BR=$(lake_cache_read_branch "qou-$SLUG")     # cat/folio-assistant-sci/lake-cache/qou-v4-24-0
git fetch --depth=1 origin "$BR" \
  && C=$(git rev-parse FETCH_HEAD) \
  && git ls-tree --name-only "$C" | grep '^lake-oleans\.tgz\.part' | sort \
     | while read -r p; do git show "$C:$p"; done > "$TGZ" \
  && tar xzf "$TGZ" -C "$ROOT" --transform 's,^content/,folio/,' \
  && bash "$ROOT/scripts/lake-restore-trace-check.sh" "$ROOT" \
  && echo "restored from $BR — skip Steps 1–3"

# 🛑 The branch NAME is declared, not written here (corrected 2026-11-15). The
# family moved to `cat/folio-assistant-sci/lake-cache/<member>` (bean `qou-hb5v`,
# declared in qou.json `storage.branchPrefix`), and the legacy
# `refs/heads/lake-cache/*` refs no longer exist on origin — measured with
# `git ls-remote origin 'refs/heads/lake-cache/*'`, which returns nothing. This
# recipe hardcoded `lake-cache/qou-$SLUG` and so failed at the fetch. Every
# literal `lake-cache/qou-...` branch name elsewhere in this file is now the
# member name under that prefix; resolve it with `lake_cache_read_branch`.

# 🛑 The `--transform` is load-bearing too, and it is NOT cosmetic. The seeded
# tarball stores PAPER paths as `content/<paper>/lean/...` — MEASURED 2026-10-10 by
# streaming all 20 parts through `tar tzf`: **13,670 `content/` members, 0 `folio/`**.
# It was seeded before the `content/` -> `folio/` tree rename (#7485), and `content/`
# does not exist on main at all now. Without the transform every paper olean lands in
# a directory nothing reads — `LEAN_PATH` is built from `folio/*/lean/...` — so a
# restore "succeeds", reports its olean count, and leaves the paper cone unbuilt. The
# ~3,480 Mathlib oleans under `.lake/` are unaffected, which is exactly why this is
# easy to miss: a Mathlib-only file verifies fine and the gap only shows on a file
# that imports the paper library. Drop the transform once the branch is re-seeded
# from a `folio/` tree; until then it is required, and it is a no-op afterwards.

# 🛑 The `trap` above is load-bearing, not boilerplate. This recipe streams every
# `lake-oleans.tgz.part` into ONE temp file before untarring, so `$TGZ` reaches
# ~1.8G (20 parts — reseeded 2026-09-06; was ~2.4G/27 parts on 2026-09-04, and ~1.6G/18 parts
# before the 2026-08-31 reseed added own-package oleans), and until 2026-08-28
# nothing deleted it — not the recipe, not a reaper.
# Measured: a single leaked `/tmp/tmp.4JEBENOn9G` from 2026-08-15 was still on
# disk thirteen days later and was a direct contributor to this container
# reaching **92K free**, at which point the Bash harness cannot write its own
# output capture and EVERY command fails, including the `rm` that would fix it.
# Note the disk reads deceptively: `df` shows 252G nominal at 100% with only 38G
# used, because the real limit is a per-session quota near 38G.

# 🟩 RESEEDED 2026-11-21, head `7c61a1ba876` (bean qou-56qy): an incremental
# `lake build QOU UGB Leitner2005` at main 9428c3511c, 7464 jobs green. 24 parts,
# 2.1 GB, 61436 tar entries: 7478 oleans / 7479 traces (mathlib 3697, QOU 3466,
# UGB 35, Leitner2005 2). Paper paths are stored as `folio/...`, so the
# content->folio transform below is a no-op on this seed. Checked: a clean
# restore plus scripts/lake-restore-package-git.sh, then `lake build`, rebuilds
# 0 modules. The figures below (a792c46d01b, 2026-09-06) are history.
#
# 🛑 MEASURE the traces; do NOT assume them either way. This block used to state
# flatly that "a RESTORED tree has oleans but NO .trace files". That WAS true and
# is now FALSE for this branch: `lake-cache/qou-v4-24-0` was RESEEDED AGAIN
# 2026-09-06 from a full `lake build QOU UGB Leitner2005`, then GAP-FILLED the same
# day. Measured on the branch head `a792c46d01b` (part19 of a 20-part seed
# stamped "fresh f897ebc"; parts 00-19 are 19x94371840 + 28770096 B = 1.70 GiB):
# **6492 oleans / 6492 PAIRED traces = 100.0% coverage**, 32461 tar entries,
# 1 orphan trace. Per tree: mathlib 3480, QOU 2702, Aesop 129, Batteries 85,
# ProofWidgets 34, UGB 28, Qq 12, Plausible 8, LeanSearchClient 3, ImportGraph 2.
#
# 🛑 The figures this line carried until 2026-09-06 — seed `1c496980587`,
# 6483 oleans / 6484 traces, mathlib 3471, 32416 tar entries — are STALE, and
# the way they went stale is the point. They are the PRE-GAP-FILL seed. The
# deltas are exactly +9 oleans and +45 tar entries = **9 modules x 5 files**
# (.olean/.ilean/.trace + 2 build artifacts): the four content-corpus imports
# that were missing (Topology.FiberBundle.Basic, RingTheory.HopfAlgebra.Basic,
# Analysis.Complex.UpperHalfPlane.Basic, Analysis.Real.Pi.Bounds) plus five
# transitive deps. All four verified PRESENT at the head above. So the branch
# was re-pushed after the figures were written, and the doc silently understated
# it by 9 — quote the head sha with any count here, and re-measure.
#
# 🛑 VERIFYING THIS COSTS ~1.7 GiB OF GIT OBJECTS PER RUN, and that is enough to
# brick a session. The round-trip check streams the parts (no tarball on disk),
# but the FETCH is the cost, not the stream: two verification fetches into the
# repo's own .git took it to 9.0G and the container to 402M free / 99%, where
# the Bash harness cannot write its output capture and every command fails.
# Fetch into a THROWAWAY repo so `rm -rf` reclaims it with no gc:
#   T=/tmp/cachecheck; rm -rf $T; git init -q $T
#   git -C $T remote add origin https://github.com/litlfred/qou
#   git -C $T fetch --depth=1 -q origin cat/folio-assistant-sci/lake-cache/qou-v4-24-0
#   C=$(git -C $T rev-parse FETCH_HEAD)
#   git -C $T ls-tree --name-only $C | grep '^lake-oleans\.tgz\.part' | sort \
#     | while read -r p; do git -C $T show "$C:$p"; done | tar tzf - > /tmp/listing.txt
#   rm -rf $T          # <- reclaims fully; a fetch into .git does NOT
# raw.githubusercontent.com is NOT an alternative: the repo is private, so an
# unauthenticated raw fetch 404s (measured, not assumed).
#
# The prior figures — the 2026-08-31 seed, 6170 of 6172 oleans, 27 parts — are
# superseded; note that seed was NOT measured before being replaced, so no
# before/after comparison exists (see lean-environment-setup.md §PRESERVE THE BUILD).
# Measured by stream-listing the parts; the seeders have refused a sub-90% seed since
# 2026-08-07. So the unconditional `touch` the recipe used to do now asserts
# something false in the BLOCKING direction, which is why the line above runs
# scripts/lake-restore-trace-check.sh instead: it sets the marker from the
# measurement, and cannot go stale the way the assertion did.
#
# Count PAIRED traces, never total ones — a Lake tree carries many traces
# belonging to no olean (cache.trace, lake.trace, *.c.o.export.trace); the naive
# ratio read 192% on a 13-olean tree.
#
# WHAT THAT DOES NOT MEAN. Traces are NECESSARY for Lake to accept a restored
# olean; they are NOT shown to be sufficient. A trace records input hashes, so
# Lake can still rebuild if the tree it hashes differs. The eviction below was
# real and is NOT retracted — only its premise has changed, and whether a
# `lake build` on a traced restore still evicts is UNTESTED (testing it costs a
# real build and risks the cache). Keep preferring lean-direct.
#
# The eviction, measured 2026-08-15 (bean qou-r13s) running `lake build QOU UGB
# Leitner2005` at the root against an UNTRACED restore: root mathlib oleans
# 6990 -> 334, and of the 536 oleans written in ten minutes, 520 were
# mathlib/aesop/batteries and ZERO were QOU/UGB/Leitner2005. It is silent — the
# output reads as ordinary build progress. Verify with lean-direct instead
# (2.4 s vs 50 minutes of nothing); guard any build step with:
#     [ -f "$ROOT/.lake/RESTORED-NO-TRACES" ] && echo "restored — do NOT lake build"
# Delete the marker only once Lake has genuinely rebuilt the tree.

# Step 1: Shallow-clone mathlib locally (~144 MB).  [fallback if Step 0 misses]
cd .. && git clone --depth 1 https://github.com/leanprover-community/mathlib4.git
cd -

# Step 2: Global git insteadOf redirect so Lake's mathlib fetches
# go to the local clone instead of the network.
git config --global url."file:///home/user/mathlib4".insteadOf \
  "https://github.com/leanprover-community/mathlib4"

# Step 3: Verify by querying the LSP on a mathlib-importing file.
# First query is slow (cold workspace) but should return real
# diagnostics, not the `success: false, items: []` timeout sentinel.
```

This is also documented in
[`.claude/skills/local/lean-environment-setup.md` §"Mathlib cache 403 fallback"](lean-environment-setup.md#mathlib-cache-403-fallback-proven-workaround-2026-06-03).
Don't iterate Lean proofs blind when the LSP is cold — establish
LSP feedback first, then iterate against real diagnostics.

**To VERIFY (not author-iterate) a changed `.lean` file, prefer
`lean`-direct over `lake build`** (2026-06-13, cost a session ~40 min):
`lake build <Module>` — even for one module — re-resolves the dep graph
and rebuilds Mathlib from source (the `import Mathlib.Tactic` closure is
~3000 modules), *and* wipes the restored oleans. Instead set `LEAN_PATH`
to the restored olean dirs and run `lean <file>` directly (`exit 0` =
checks, sorry-free). The Mathlib oleans **are reachable** — they ship on
`lake-cache/qou-<toolchain-slug>` (~2919 oleans); restore + `lean`-direct
is ~2 min vs a 40-min `lake build` storm. If a stray `lake build` already
dropped the olean count (`find .lake/packages/mathlib -name '*.olean' | wc -l` ≪ 2919),
re-restore the cache branch before `lean`-direct. Full recipe + recovery:
[`lean-environment-setup.md` §"VERIFY a single file with lean-direct"](lean-environment-setup.md#verify-a-single-file-with-lean-direct).

> **🛑 A BARE `lean` IS A WEAKER CHECK THAN `lake build` — pass
> `-DautoImplicit=false` (measured 2026-09-05, bean `qou-56qy`).** `lean`
> invoked directly does **not** read the lakefile, so it does not apply its
> `[leanOptions]`. `autoImplicit` defaults **true** in `lean` and is set
> **false** in both the root and paper lakefiles, and with it on Lean silently
> auto-binds an unbound identifier as an implicit argument rather than erroring.
> Same file, same `LEAN_PATH`, on `QOU/MassTheory/AtomWordShadow.lean`:
>
> ```
> lean                        ->  exit 0,  0 errors
> lean -DautoImplicit=false   ->  exit 1,  6 errors      (lake agrees: 20)
> ```
>
> That file was **red on `main`**, and it was called clean by a bare
> `lean`-direct run *and* by both sweep scripts before they were fixed. Pass
> `-s 65536` too, mirroring the paper lakefile's `moreLeanArgs`: one generated
> module overflows the default elaboration stack and aborts as a bare `exit 134`
> with no source error. So the recipe above is
> `lean -DautoImplicit=false -s 65536 <file>`, never bare `lean`.
>
> **This is the sharper of the two defects on this line.** The snapshot problem
> below makes a green *go stale*; this one makes a green *wrong from the start*,
> on any tree, however fresh.

> **🛑 `exit 0` here is a claim about the SNAPSHOT, not about the library
> source (measured 2026-09-05, bean `qou-56qy`).** The restored cache is a
> point-in-time tree. When a library signature moves after it was taken, a file
> calling the old signature compiles clean *and* is red against the source it
> names — both at once, with no signal. Realised, not hypothetical:
> `descartesWtrace` recorded `lean`-direct `exit 0` and **landed on `main`
> red**, because the cache was built 2026-08-30 while `794c34897d7`
> (2026-09-03) retyped `SeminormalRep.wtrace`'s genericity hypothesis and
> ported the seven consumers *inside* the package. The library half was done
> correctly; a content-block sibling was simply not in it (#6751).
>
> **So on a branch that touches `.lean`, run the sweep rather than bare
> `lean`-direct.** Each builds a shadow tree, rebuilds from source only the
> modules whose own olean predates their own last source commit, and compiles
> against that — never invoking `lake`, so the restored cache is not evicted:
>
> ```bash
> scripts/lean-content-sweep.sh [file.lean ...]   # content-block siblings
> scripts/lean-library-sweep.py                   # library dirty closure
> ```
>
> Whole corpus 2026-09-06: **938** content blocks and 74 dirty library modules;
> library sweep 122 s, content sweep ~55 min (pass the changed files, and
> `SHADOW=`/`--shadow` to reuse the ~2.3 GB shadow). Wired into
> `/prepare-merge` §4 and `prepare-merge-auto` Phases 1 and 4.
>
> **This read "261 content blocks and 74 dirty library modules, 0 red" until
> 2026-09-06, and BOTH halves misled.** The 261 was the pre-coverage-fix
> population: the sweep once filtered on an `import QOU` line, which reaches
> **262** of the **938** content-block `.lean` files — the other 675 import only
> Mathlib, are compiled by nothing else in the repo, and carry the same
> auto-implicit vacuity class the sweep exists to catch. The script's own header
> records the fix and calls the old form what it was: *"a 28%-coverage sweep
> reporting 0 red is the kind of green this whole bean is about."* Quote the
> figure the script prints, not this line.
>
> **🛑 And "0 red" is not the current result — at full scope it is 8 RED, of which
> ZERO are corpus defects.** All 8 are one class: a **missing Mathlib olean**,
> named at the block's own `import` line. Absent from the
> **paper and root trees alike**, and reproducible with **no shadow and no sweep**
> on a plain restored cache, so it is the cache branch, not the gate and not the
> source. So read the corpus result as **930 of 938 verifiable and green, 8
> unverifiable here**, and do NOT "fix" those blocks: their imports are fine, the
> cache is short.
>
> **🟩 THE GAP IS CLOSED, and it was 3 targets / 7 modules, not 4 (2026-09-07).**
> This paragraph named four absent modules. Measured: **`Analysis.Real.Pi.Bounds`
> is PRESENT.** The real gap is three targets whose transitive cones are seven
> modules — `HopfAlgebra.Basic` (+ `Bialgebra.Basic`, `Coalgebra.Basic`,
> `TensorProduct.Finiteness`), `FiberBundle.Basic` (+ `FiberBundle.Trivialization`)
> and `UpperHalfPlane.Basic`. All seven build from source with `lean`-direct in a
> few minutes and package to **2.3 MB**.
>
> Seeded to the addon orphan branch **`lake-cache/qou-v4-24-0-mathlib-gap-modules`**;
> restore with [`scripts/lean-restore-gap-oleans.sh`](../../scripts/lean-restore-gap-oleans.sh).
> With them restored, the seven blocks that import them compile **plain
> `lean`-direct, no shadow, exit 0** — confirming the diagnosis above exactly.
>
> **🟩 THAT BRANCH IS NOW 7 → 86 OLEANS (2026-09-11, commit `d7e3ae8c662`), and the
> 79 added are what make the LIBRARY ROOT verifiable.** The seven above unblock
> seven content blocks. They do **not** cover
> `Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree`, which
> `QOU.Eightfold.ObstructionH2Mathlib` needs — and the library root `QOU` is
> **SKIPPED behind that module**, so the single module `lake build QOU` gates on
> could not be checked in a stock container at all. That was attributed to a
> container resource limit (bean `qou-ed8a`, repeated in a sibling's merged audit);
> **it is not one** — it is 79 missing oleans, 188 s to build, 22 MB to fetch.
>
> **How the set was identified, and it is NOT by mtime** (an `mtime` discriminator
> fails here: `shutil.copy2` and a restore both preserve it). An olean in the paper
> mathlib tree with **no paired `.trace`** is exactly one the main cache did not
> provide, because `lake-cache/qou-v4-24-0` is 100 % trace-paired while both this
> branch's restore and a `lean`-direct build write plain oleans. That found **87**;
> one — `Mathlib/Data/Multiset/ZeroCons.olean`, mtime 2026-08-28, eleven days before
> the cone was built — is an untraced leftover from an earlier session and is
> **deliberately excluded**, so the 86 are exactly the 7 + the 79-module cone.
>
> **Verify with the SWEEP, not bare `lean`-direct, and the reason is instructive.**
> Two attempts to verify `ObstructionH2Mathlib` by hand both failed for reasons
> that were about the command rather than the cache: `lean-direct-env.sh` pins the
> **ROOT** tree (1298 oleans here against the paper tree's 3563), so it reported a
> missing *Mathlib* olean; re-pinned to the **paper** tree it reported a missing
> **QOU** olean (`QOU.Eightfold.ObstructionH2`), which is a sibling library module
> the sweep builds into its shadow and a bare `lean` never does. Neither was
> evidence about the gap. `scripts/lean-library-sweep.py --all --only-exact QOU`
> is the gate.
>
> **Seven, not eight, and the difference is NOT settled.** The 8 above came from a
> full content sweep; the 7 from grepping `import` lines, so a block blocked
> *transitively* through a `QOU` module would not appear in it. One block remains
> unaccounted for. Do not read 7 as a correction of 8.
>
> Restoring is **not** a Lake restore: these are plain oleans with no `.trace`, so
> `lake build` would evict them with the rest of the cache. Write-up:
> [`docs/audits/2026-09-07-mathlib-cache-gap-closed.md`](../../docs/audits/2026-09-07-mathlib-cache-gap-closed.md).
>
> **🛑 QUIESCE THE SESSIONSTART BUILD BEFORE TRUSTING THE SAFETY INVARIANT.** Both
> sweeps assert that the hardlinked shadow never writes through into the real
> olean tree, checked by snapshotting it before and after. Measured 2026-09-06 the
> QOU tree went **2660 → 2713** across a content sweep — 53 new, 62 rewritten —
> and **neither sweep did it**: `lean-shadow-verify.sh` writes only inside
> `$SHADOW` and unlinks first, while `scripts/lean-build-bg.sh`, re-fired by this
> session's *compaction*, ran `lake build` concurrently (status stamped mid-sweep,
> `attempts: 5`) and every changed path is under `QOU/`, `QOU.olean` included.
> Read naively that diff accuses the gate under review of the one thing that would
> make it worse than the bug. A concurrent `lake build` is also the eviction
> hazard documented above, so this is not merely a measurement nuisance.
>
> **A `lake build` log you did not commission may already hold the answer.**
> `/tmp/qou-lake-build.log` is the background build's full output and it is kept
> (only the `/tmp/qou-lean-build-bg.log` *timing report* discards the error
> bodies it counts). On 2026-09-06 it independently confirmed #6909 from the
> canonical path — `✖ [6459/6460] QOU.Eightfold.ObstructionClassForcesComplexType`
> with the same six source positions, sole failure in 6459 modules — on a branch
> carrying no `.lean` change. Read it before running any build of your own.
>
> Full measurement, both count coincidences, and what is NOT established:
> [`docs/audits/2026-09-06-full-content-sweep-938-and-the-cache-gap.md`](../../docs/audits/2026-09-06-full-content-sweep-938-and-the-cache-gap.md).
>
> **Two limits — do not write either out of a PR.** The dirty closure is
> computed against *this* container's olean tree, so a result is
> **container-scoped**: two sessions measured the same dependency as stale and
> as current, and both were right. And neither script sweeps the **UGB** or
> **Leitner2005** packages.
>
> **A source-change count is the wrong population.** Six of those 74 have no
> olean at all — a *new* file inherits its dependencies' staleness without ever
> appearing in a drift count keyed on changed sources. Use the closure.
>
> **Check your own module before you trust a `lean`-direct green on it (owner
> approval 2026-11-21, bean `qou-56qy` item 3).** The census is cheap and
> prints whether the module you touched sits in the dirty closure:
>
> ```bash
> scripts/lean-library-sweep.py --report --only-exact QOU.Your.Module   # one module
> scripts/lean-library-sweep.py --report --only QOU.Your.Chapter        # a prefix
> ```
>
> It exits 0 and builds nothing. Its last line reads `selection <X>: N of them
> are dirty`. Measured on `QOU.BringConeGauge` after the 2026-11-21 reseed:
> 35 modules in its graph, 0 dirty, about 30 s. If N is above 0, rebuild that
> module's cone with `scripts/lean-direct-cone.sh QOU.Your.Module` (it never
> calls `lake`, so the restored cache survives), then re-run `lean`-direct. A
> green from a module with N above 0 is a claim about the snapshot, not about
> your source.
>
> This block is an owner-reviewable wording change to the repo's primary
> verification guidance, added on the evidence above; revert the wording if you
> disagree — the measurement stands either way.

> **STRICT — route, don't give up, and prefer a sub-agent.** On **any**
> Lean env/tool failure (LSP "no valid project path", `leansearch` SSL
> error, cache `get` 403, `elan toolchain install` SSL / "failed to parse
> release data", empty `~/.elan/toolchains/`, `lake build` timeout) do
> **NOT** conclude "Lean is unavailable." Most of these have documented
> workarounds (e.g. the elan host `release.lean-lang.org` is firewalled in
> some web sandboxes but the **GitHub release asset is allowlisted** — install
> the toolchain by hand). FIRST `grep -ri "<error keyword>" .claude/skills/
> AGENTS.md docs/` (a generalisation of the corpus-grep / formalize-first
> disciplines: check what's known before declaring a capability unavailable),
> then **delegate the long install to a background sub-agent** per
> [`lean-environment-setup.md` §"Delegate the install to a sub-agent"](lean-environment-setup.md)
> so the main task isn't blocked. Only after the documented workarounds hit a
> *hard* network block may you fall back to a rigorous hand-audit — and then
> say so explicitly.

### Remote MCP server

> **Retired 2026-11-29 (owner card, bean `qou-ezqh`): the server is not in use.**
> The deployment files below now live on the fsh-guts branch at
> `fsh-guts/deprecated/hetzner-deploy/`; only the two protected whitelists stay
> in `deploy/`. The description is kept as history.

A Docker-based remote deployment was available in `deploy/`:

```bash
cd deploy && ./setup-remote.sh
```

All settings are driven by `lean-mcp.config.json` at the repo root.

Architecture: `Client → Caddy (TLS) → auth-gateway (dual OAuth) → lean-lsp-mcp (HTTP)`

- Docker image built by CI on every push to main (`build-lean-mcp.yml`)
- All Lean deps and oleans baked into the image for fast startup (~10-20s)
- Auth: Dual OAuth — Google (viewers) + GitHub (collaborators/owner)
- Roles: viewer (read + feedback), collaborator (edit + branches), owner (commit to main)
- Whitelists: `deploy/google-viewers.txt` + `deploy/github-collaborators.txt` (manually managed)
- Auto-update: `self-update-folio.sh` polls git + GHCR every minute via cron
- Programmatic access: bearer token via `FOLIO_API_TOKEN`
- Hosting: Hetzner CX22 (~€4.50/mo), provisioned via `provision-hetzner.sh`

To switch a client to remote mode, update `.mcp.json`:

```json
{"mcpServers":{"lean-lsp":{"url":"https://folio.litlfred.org/mcp"}}}
```

To extract the deploy infrastructure for another repo, copy `deploy/`,
`lean-mcp.config.json`, `.github/docker/Dockerfile.lean-mcp`, and
`.github/workflows/build-lean-mcp.yml`, then edit `lean-mcp.config.json`.

### Session-start hook

`SessionStart` hooks in `.claude/settings.json` run, in order:
`mount-fsh-guts.sh` (platform and beans mount; first, because the Lean
scripts load the platform's `lean-env.sh`), `setup-lean-toolchain.sh` (Lean
toolchain setup and olean cache restore — output redirected to
`${TMPDIR:-/tmp}/qou-setup-lean.log`), the background `build-pyhecke-native.sh`
and `fix-python-pdf-deps.sh`, the platform's
`cat-harness-tools/scripts/setup-elan-symlinks.sh` (puts elan/lake/lean on
every shell's PATH), `lean-build-bg.sh` (background build; output to
`${TMPDIR:-/tmp}/qou-lean-build-bg.log`, status to
`/tmp/qou-lean-build-status.json`), and `session-start-coord-sweep.sh`
(surfaces the active bean work-plan + sibling-PR coordination). qou keeps no
copy of the platform's scripts (T11 / bean qou-aq9i). The Lean scripts source
`scripts/lib/lean-env.sh`, which sets qou's paths and loads
`cat-harness-tools/scripts/lib/lean-env.sh` (it stops with a message when the
platform is not mounted; a CI job runs `.github/mount-from-lock.sh` first).
They exit quietly when
`release.lean-lang.org` is firewalled, so a sandbox without Lean does not flood
the session transcript. If Lean is unavailable and the request requires it, the
editor skill suggests the `lean_setup` MCP tool rather than silently failing.
