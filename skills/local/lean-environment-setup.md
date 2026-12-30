---
name: lean-environment-setup
roles: [collaborator, owner]
description: >
  Sets up and troubleshoots the Lean 4 environment for Claude Code sessions.
  Ensures elan, lake, lean are installed so the paper-assistant MCP's Lean
  tools are operational. Handles sandboxed/cloud environments where downloads
  may be restricted.
allowed-tools: Read Edit Bash Grep Glob
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Lean Environment Setup

> **Platform rules win (owner, 2026-11-27).** Where this local skill differs from the cat-harness KG rules (`req:agent-workflow`, `req:content-lifecycle`) or from [`lean-cache-manager`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/lean-cache-manager.md), those win. In short: questions only on cards; beans are the tracker; threads never self-merge and send the PR number and full head SHA to the merge manager; the KG JSON-LD check is the only red pre-merge gate and all other QA runs after the merge; merges run under time-boxed grants, with the owner's card outside one; no repository secrets; one shared non-constructive axiom; no unverified external report as a source. The Lake cache branch, its overlays, lean-direct verification for threads without Lean, and pin drift are the merge manager's Lean cache lane.

> **CPU & Verification Guard ([`lean-build-hygiene.md`](lean-build-hygiene.md)):** On shared/8-core hosts, ALWAYS export `LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1`, prefix commands with `nice -n 15`, pass `-j 1` to cone scripts, and verify edits via `scripts/lean-overlay-env.sh` rather than bare `lake build`.

## ⮕ FAST ROUTE — read this BEFORE declaring Lean "unavailable"

> On **any** Lean env/tool failure — `lean_run_code`/LSP "no valid project
> path", `leansearch` SSL error, `lake exe cache get` 403, `elan toolchain
> install` SSL/`failed to parse release data`, empty `~/.elan/toolchains/`,
> `lake build` timeout — **do NOT conclude "Lean is unavailable."** Several of
> these (cache-403, toolchain-host-firewalled, leansearch/loogle SSL) have
> **documented workarounds in this very file** (§"Mathlib cache 403 fallback"
> + §"Web-sandbox addendum" + §"Offline Mathlib search"). The recurring
> failure mode is *agents re-deriving these
> workarounds — or giving up — instead of grepping for them.*
>
> **Discipline (generalises the corpus-grep / formalize-first rules):** when a
> tool or environment operation fails, FIRST
> `grep -ri "<error keyword>" .claude/skills/ AGENTS.md docs/` (e.g. `release.lean-lang.org`,
> `cache get 403`, `insteadOf`, `elan toolchain`) **before** declaring the
> capability unavailable. Only after the documented workarounds are tried and
> hit a *hard* network block may you fall back to a rigorous hand-audit — and
> then say so explicitly (per the §"Web-sandbox addendum" bottom line).
>
> **If the install is long/uncertain, DELEGATE it to a sub-agent** (see
> §"Delegate the install to a sub-agent" near the foot of this file) so the
> main task is not blocked on a multi-minute toolchain fetch + mathlib build.

> **Warm cache first** (owner, 2026-12-07): before compiling paper modules, check
> the newest `lake-cache/qou-v4-24-0*` branch is warm for your files; if not, claim
> the refresh on a bean with an ETA and a failure deadline, build, and publish it.
> Recipe: [`qou-environment`](qou-environment.md) §"Step −1".

## Architecture

All MCP functionality — including Lean tools — is served through a single
`paper-assistant` MCP server (`./scripts/start-folio-assistant.sh`). There is
**no separate lean-lsp MCP entry**. The paper-assistant detects lean/lake
on the PATH and enables Lean tools automatically.

## When to Use This Skill

- At session start when the Lean build status (`/tmp/qou-lean-build-status.json`,
  written by `setup-lean-toolchain.sh` / `lean-build-bg.sh`) reports Lean as unavailable
- When paper-assistant Lean tools fail with "No such file or directory: 'lake'"
- When a user says "set up Lean" or "install Lean"

## Prerequisites

The paper-assistant's Lean tools require these on the PATH:

1. **elan** — Lean toolchain manager (`~/.elan/bin/`)
2. **lean** — the Lean compiler (installed via elan)
3. **lake** — the Lean build tool (installed with lean)
4. **uv** — Python package manager (optional, for uvx-based tools)
5. **ripgrep** — for local symbol search (optional)

## Setup Procedure

### Step 1: Check current state

Use the `lean_status` MCP tool. It reports the current mode
(local/remote/local-degraded/none) and what's missing.

### Step 2: Install Lean toolchain

Use the `lean_setup` MCP tool. It handles the full installation:
elan, lean, lake, uv, ripgrep, lake update, Mathlib cache, and build.
Safe to re-run — skips already-installed components.

If `lean_setup` fails (e.g., 403 errors from network restrictions in
sandboxed environments), proceed to Step 3.

### Step 3: Diagnose network restrictions

In sandboxed/cloud environments (GitHub Codespaces, Claude Code cloud,
CI runners), outbound HTTPS to `github.com` or `raw.githubusercontent.com`
may be blocked. Test:

```bash
curl -sSf --max-time 5 https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -o /dev/null && echo "OK" || echo "BLOCKED"
curl -sSf --max-time 5 https://github.com/leanprover/lean4/releases -o /dev/null && echo "OK" || echo "BLOCKED"
```

If blocked, local Lean installation is impossible. Inform the user that
Lean tools require running Claude Code locally where lean/lake are installed.

### Step 4: Verify Lean tools via paper-assistant

After setup, verify with the `lean_status` MCP tool. If mode is
`local`, Lean is fully operational.

## Docker-based setup (offline)

If the paper-assistant Docker image is available, all tools (Lean, TeX,
Bun) are pre-installed and ready to use without any network access:

```bash
# Pull once (requires network)
docker pull ghcr.io/litlfred/qou/paper-assistant:latest

# Run with repo mounted — full toolchain available
docker run --rm --entrypoint "" \
  -v $(pwd):/work -w /work \
  ghcr.io/litlfred/qou/paper-assistant:latest \
  bash -c "lean --version && lake --version && pdflatex --version | head -1"
```

The render hooks (`render-on-change.sh`, `render-pre-commit.sh`) auto-detect
Docker and use the image as a fallback when local tools are missing. See
`scripts/lib/docker-tex.sh` for the helper library.

## Fallback: Structural Analysis Without Lean

When Lean is not installed, agents can still:

- Read `.lean` files with the Read tool
- Search for `sorry` with Grep
- Validate content object schemas via `paper-assistant` MCP
- Check cross-references between `.ts` manifests and `.lean` files
- Verify naming conventions (label → declaration mapping)
- Audit `status` fields against file contents

What agents **cannot** do without Lean:

- Type-check proofs
- Get goal states at positions
- Search Mathlib via the hosted leansearch/loogle services — but the
  **offline grep substitute** below works with or without Lean (see
  *Offline Mathlib search*)
- Verify axiom dependencies
- Get autocompletions or hover info

### Offline Mathlib search — when hosted leansearch/loogle are SSL-blocked

In the Claude Code web sandbox the hosted search services
(`loogle.lean-lang.org`, `leansearch.net`) fail with
`SSL: CERTIFICATE_VERIFY_FAILED` (self-signed cert in the proxy chain), so
the `lean_loogle` / `lean_leansearch` MCP tools error out. Use these
**offline** substitutes — they need no network:

1. **Grep the Mathlib source** (closest analogue to a loogle name/substring
   search; works *with or without* Lean installed). The full source ships
   with any clone and with the `lake-cache/*` restore — ~7 000 `.lean` files
   under `.lake/packages/mathlib/Mathlib/`:
   ```bash
   grep -rn "theorem det_succ_row_zero" .lake/packages/mathlib/Mathlib/
   grep -rn "det_fin" .lake/packages/mathlib/Mathlib/LinearAlgebra/Matrix/
   ```
2. **`lean_local_search` (MCP)** — offline; searches declarations in the
   current project + imported modules (once a file is loaded).
3. **`lean_hover_info` / `lean_declaration_file` (MCP)** — offline once a
   file is loaded; type signature / source of a known name.

**Why not run loogle locally?** loogle is a Lean exe that imports and indexes
*all* of Mathlib, so it needs Mathlib oleans for **its own** toolchain.
loogle HEAD pins a newer toolchain (e.g. `v4.30.0-rc1`) than the repo cache
(`v4.24.0`), and `lake exe cache get` is network-blocked here — so standing
up local loogle means a from-source Mathlib rebuild (~30–60 min) that
**cannot reuse** the `lake-cache/*` oleans (they are Mathlib-commit-pinned;
even a v4.24 loogle commit would need the repo's *exact* Mathlib commit).
Not worth it for ad-hoc search — the grep route answers the same questions
in seconds.

## Troubleshooting

| Symptom | Cause | Fix |
|---------|-------|-----|
| "No such file or directory: 'lake'" | lean not on PATH | `export PATH="$HOME/.elan/bin:$PATH"` or install elan |
| elan install 403 | Network restrictions | Run Claude Code locally where lean is installed |
| "lake update" hangs | Git fetch blocked | Check `git ls-remote` works for mathlib4 |
| Lean tools timeout | Workspace not built | Run `lake build` at the **repo root** (root workspace builds all paper packages) |
| **`lake exe cache get` → 403 on all shards (7335+ failures)** | **Mathlib cache host blocked from this network** | **See "Mathlib cache 403 fallback" below — clone mathlib source locally + git insteadOf** |
| **`lean_diagnostic_messages` MCP times out at 60s** | **No prebuilt oleans + cache 403** | **Same fix as cache 403 above — local clone unblocks LSP** |
| "toolchain not installed" | Wrong lean version | `elan toolchain install $(cat lean-toolchain)` from the repo root |
| paper-assistant shows `✗ lean` | lean not on PATH | Add `$HOME/.elan/bin` to PATH in shell profile |

## Mathlib cache 403 fallback (proven workaround, 2026-06-03)

**Symptom.** In sandboxed cloud environments (Claude Code on the web,
GitHub Actions billing-blocked, etc.), `lake exe cache get` returns
403 forbidden on every mathlib oleans shard (typically 7335+ download
failures), and `lean_diagnostic_messages` MCP times out at 60 s
because no prebuilt oleans are available.

The AGENTS.md "Local Mathlib cache" section documents the *intent*
that the build tools auto-detect a clone at `../mathlib4`, but in
practice the auto-detection requires manual git redirect setup when
elan / cache hosts are network-restricted.

> **⚡ FIRST RESORT — restore prebuilt oleans (≈2 min). Do NOT build from
> source until you have tried this.** A full build is already preserved on
> the orphan branch `lake-cache/qou-v4-24-0` (lean `v4.24.0`); restoring it
> skips the 30–60 min from-source Mathlib build entirely. **This is the
> single most common wasted hour for agents in this repo** (the from-source
> sections below are a *fallback*, not the default). RESTORE before anything
> else:
>
> ```bash
> # Derive the cache branch from the pinned toolchain — do NOT hard-code the slug
> # (works from any subdir; CRLF-safe):
> ROOT=$(git rev-parse --show-toplevel); TGZ=$(mktemp)
> trap 'rm -f "$TGZ"' EXIT INT TERM   # ~2.4G scratch; NOTHING else reaps it
> SLUG=$(cut -d: -f2 "$ROOT/lean-toolchain" | tr -d '\r' | tr . -)   # v4.24.0 -> v4-24-0
> BR="lake-cache/qou-$SLUG"
> git fetch --depth=1 origin "$BR" \
>   && C=$(git rev-parse FETCH_HEAD) \
>   && git ls-tree --name-only "$C" | grep '^lake-oleans\.tgz\.part' | sort \
>      | while read -r p; do git show "$C:$p"; done > "$TGZ" \
>   && tar xzf "$TGZ" -C "$ROOT" --transform 's,^content/,folio/,' \
>   && bash "$ROOT/scripts/lake-restore-trace-check.sh" "$ROOT" \
>   && echo "restored .lake oleans from $BR — NO rebuild needed"
> ```
>
> **🛑 MEASURE the traces — do not assume them in either direction.** This
> paragraph used to state flatly that *"a restored tarball carries oleans but
> **no `.trace` files**"* and to `touch .lake/RESTORED-NO-TRACES`
> unconditionally on that basis. **That was true when written and is now false
> for this branch.** Measured 2026-09-04 by stream-listing all 27 parts of
> `lake-cache/qou-v4-24-0` (reseeded 2026-08-31): **100.0 % paired trace
> coverage — 6170 of 6172 oleans carry their own `.trace` sibling**, the two
> exceptions being QOU own-package oleans. Both seeders have refused a sub-90 %
> seed since 2026-08-07, so this is the expected state, not an accident.
>
> An unconditional `touch` therefore now asserts something **false in the
> blocking direction**: it tells every agent never to `lake build` on a tree
> whose traces are in fact present.
> [`scripts/lake-restore-trace-check.sh`](../../scripts/lake-restore-trace-check.sh)
> replaces it — it counts **paired** traces (a Lake tree carries many traces
> belonging to no olean, and the naive total ratio read *192 %* on a 13-olean
> tree) and sets or clears the marker from that number, so it cannot go stale
> the way the assertion did.
>
> **What that does NOT license.** Traces are **necessary** for Lake to accept a
> restored olean; they are **not shown here to be sufficient**. A trace records
> input hashes, so Lake can still rebuild if the tree it hashes differs. **The
> eviction below is real and is NOT retracted** — only its premise has moved,
> and whether a `lake build` on a *traced* restore still evicts is **untested**
> (testing it costs a real build and risks the cache it would test). Keep
> preferring `lean`-direct.
>
> The eviction, measured 2026-08-15 (bean `qou-r13s`) running
> `lake build QOU UGB Leitner2005` from the root against an **untraced** restore:
>
> | | before | during (10 min) | after kill |
> |---|---|---|---|
> | root `mathlib` oleans | **6990** | — | **334** |
> | oleans written | — | 536 (520 of them mathlib/aesop/batteries) | — |
> | `QOU`/`UGB`/`Leitner2005` oleans written | — | **0** | — |
>
> Ten minutes, zero paper-library progress, cache destroyed, and **silently** —
> the output reads as ordinary build progress, so a generous `timeout` will
> happily burn the whole window producing nothing. Recovery is another 2.4 GB
> fetch + extract.
>
> So on a restored tree: **verify with `lean`-direct, and treat `lake build` at
> the root as the risky path**
> (§"VERIFY a single file with lean-direct" below; it is the sanctioned gate
> per AGENTS.md §"QA is agent-owned", not a fallback — 2.4 s vs 50 minutes of
> nothing). Check the marker before any build step:
>
> ```bash
> [ -f "$(git rev-parse --show-toplevel)/.lake/RESTORED-NO-TRACES" ] \
>   && echo "RESTORED cache — lean-direct only, do NOT lake build at the root"
> ```
>
> Delete the marker only when the tree has genuinely been rebuilt by Lake.
> This is the *consumer* face of the same mechanism bean `02kc` records for the
> **seeding** direction (`lean-olean-cache-seed.sh` refuses lean-direct output
> because it is untraced); the two are one hazard seen from both ends.
>
> The `SLUG` line derives the branch from the pinned toolchain so it never goes
> stale (`leanprover/lean4:v4.24.0` → `lake-cache/qou-v4-24-0`); the tarball
> goes to a `mktemp` file and extracts with `-C "$ROOT"` (repo root), not the
> current directory. Full restore/seed details (incl. how to **SEED** after a
> fresh build) are in the **🗄️ PRESERVE THE BUILD** section further down this file.
>
> **⚠ `FETCH_HEAD` is global — do NOT run another `git fetch` concurrently
> during the restore.** The recipe resolves the parts via the mutable
> `FETCH_HEAD` ref. If a second fetch (a background `git fetch origin main`, a
> parallel agent) repoints `FETCH_HEAD` mid-loop, the `git show FETCH_HEAD:…part0N`
> calls silently resolve against the wrong commit, the assembled tarball is
> truncated, and `tar` fails (`gzip: not in gzip format` / `Child returned status
> 1`) — looking exactly like a corrupt cache (cost a session 2026-06-22). The
> recipe itself is correct (`git show` and `git cat-file blob` are byte-identical
> here — the slug/loop are fine). Run the restore **serially**, or make it
> race-proof by fetching into a private ref: `git fetch --depth=1 origin
> "$BR:refs/restore-tmp"` then read `refs/restore-tmp:$p` in the loop instead of
> `FETCH_HEAD:$p`.
>
> Only if the fetch fails (branch unseeded) or the oleans are a
> toolchain/`lakefile.toml` **miss** do you fall back to the source-clone +
> from-source build below — and **SEED the cache branch afterwards** so the
> next agent restores in 2 min instead of rebuilding.
>
> **RepThy/Wedderburn addon (2026-06-28).** The base `lake-cache/qou-v4-24-0`
> does **not** carry `Mathlib.RepresentationTheory.*` or
> `RingTheory.SimpleModule.{WedderburnArtin,Isotypic,IsAlgClosed}` (they are
> outside the QOU dependency closure). The 11 oleans those modules need — for
> [`QOU/BraidKnot/MaschkeSnSemisimple.lean`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/MaschkeSnSemisimple.lean)
> + [`WedderburnSn.lean`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/WedderburnSn.lean)
> (and any rep-theory / OV-tower follow-up) — are preserved on the **addon**
> orphan branch `lake-cache/qou-v4-24-0-repthy-wedderburn` (2.9 MB). Restore it
> **after** the base restore above:
>
> ```bash
> ROOT=$(git rev-parse --show-toplevel); T=$(mktemp)
> git fetch --depth=1 origin lake-cache/qou-v4-24-0-repthy-wedderburn
> git show FETCH_HEAD:addon-oleans.tgz > "$T"; tar xzf "$T" -C "$ROOT"; rm -f "$T"
> ```
>
> This saves the ~5-min from-source rebuild of those 11 modules. (If a future
> base reseed folds them into `lake-cache/qou-v4-24-0` itself — bean `bnyo` —
> this addon becomes redundant and can be ignored.)

> **H4 Wedderburn cone addon (2026-08-11).**
>
> > **🛑 CORRECTION, same day, by its author.** This addon is **NOT a Lake cache
> > seed and must not be treated as one.** It came from a `lean`-direct build,
> > so it carries `.olean` files with **no `.trace` siblings** — checked after
> > the fact: `HeckeH4BlockMap31`, `HeckeH4Wedderburn`, `HeckeH4AlgebraLaws` are
> > all `olean:Y trace:N`. Per the rule above, Lake treats untraced oleans as
> > stale, rebuilds, and **evicts** them (bean `02kc`).
> >
> > I never met the guard that would have stopped me:
> > [`lean-olean-cache-seed.sh`](../../scripts/lean-olean-cache-seed.sh)'s
> > 90 % trace check refuses exactly this set, but I wrote my own `tar` +
> > orphan-commit script and so never ran it. **Use the script.** Its refusal is
> > the answer, not an obstacle to route around — which is the more general
> > lesson, since a hand-rolled equivalent skips every guard the real one has.
> >
> > **What it IS good for:** the `lean`-direct verification loop this document
> > recommends. `LEAN_PATH` + `lean file.lean` never consults `.trace`, and
> > these oleans did compile `QOU/Machinery/HeckeH4RepDecomp.lean` to exit 0.
> > So restore it to *verify a file*; never before a `lake build`.
>
> The base cache does **not** carry the `H₄(q)` Wedderburn cone —
> `HeckeH4AlgebraLaws`, `HeckeH4BlockMap22/31/211`,
> `HeckeH4WedderburnCoord/MulA/MulB/MulC/Inv`, `HeckeH4Wedderburn`,
> `BilinearTraceRepBasis` — plus the 13 Mathlib oleans under
> `Mathlib.Algebra.Module.LinearMap.Polynomial`. Preserved on the addon orphan
> branch `lake-cache/qou-v4-24-0-h4-wedderburn-cone` (135 MB, **chunked**:
> GitHub rejects blobs over 100 MB). Restore **after** the base, and only for
> `lean`-direct work:
>
> ```bash
> ROOT=$(git rev-parse --show-toplevel); T=$(mktemp)
> git fetch --depth=1 origin lake-cache/qou-v4-24-0-h4-wedderburn-cone
> C=$(git rev-parse FETCH_HEAD)   # pin ONCE -- FETCH_HEAD is mutable
> git ls-tree --name-only "$C" | grep '^addon-oleans\.tgz\.part' | sort \
>   | while read -r p; do git show "$C:$p"; done > "$T"
> tar xzf "$T" -C "$ROOT"; rm -f "$T"
> ```
>
> Saves ~65 min: `BlockMap31` 941 s/5.5 GB, `BlockMap211` 916 s/6.5 GB,
> `WedderburnMulC` 1011 s/7.5 GB, `WedderburnCoord` 584 s/6.5 GB, `MulB` 457 s,
> `MulA` 335 s, `AlgebraLaws` 222 s. **Build these sequentially** — at 5–7.5 GB
> peak RSS, two at once OOMs a 15 GB box.
>
> The `qou-x64l` warning of *">25 min each at ~6 GB"* for `BlockMap31`/`211` is
> right on memory and ~60 % over on time. And note **you usually do not need any
> of this**: `QOU/Machinery/H4Cyclicity.lean` proves `trM4_cyclic` from the
> generator actions with a cone under 10 minutes and never touches the block
> maps. The addon is only for work needing the Wedderburn blocks themselves.

### Middle case: `release.lean-lang.org` blocked but GitHub releases OPEN (2026-08-16)

**Try this before the vendored-branch restore below** — it is one `curl` and
needs no orphan branch. The section that follows assumes *both* the elan
downloader and the GitHub release-asset path are blocked. There is a common
intermediate sandbox where only the **elan downloader** is denied:

```
curl -sS "$HTTPS_PROXY/__agentproxy/status"   # → recentRelayFailures
  connect_rejected   host: release.lean-lang.org:443
```

…while `https://github.com/leanprover/lean4/releases/download/…` returns
**200**. `elan toolchain install` still fails, because elan only ever asks the
release server. Fetch the tarball yourself and put it where elan looks:

```sh
# 1. compiler, from GitHub (~440 MB for v4.24.0)
curl -sSL -o /tmp/lean.tar.zst \
  https://github.com/leanprover/lean4/releases/download/v4.24.0/lean-4.24.0-linux.tar.zst

# 2. zstd is NOT installed by default here
command -v zstd || apt-get install -y zstd

# 3. elan's toolchain dir name is the descriptor with / and : replaced
TC="$HOME/.elan/toolchains/leanprover--lean4---v4.24.0"
mkdir -p "$TC" && zstd -dc /tmp/lean.tar.zst | tar -x -C "$TC" --strip-components=1
"$TC/bin/lean" --version     # → Lean (version 4.24.0, …)
```

`elan toolchain list` then shows it and `lake --version` works. Continue with
the olean restore + lean-direct verification above. Verified end to end on
2026-08-16: `lean` type-checked `QOU/MathlibExt/QPlancherel.lean` at exit 0.

Two traps that cost time that day:

- **`command -v zstd tar`** succeeds when only `tar` exists — it reports on the
  *last* argument. Probe `zstd` alone, or extraction dies with a bare
  `tar: Child returned status 2` that looks like a corrupt download.
- The **discipline at the head of this file was not followed**: Lean was
  declared unavailable as soon as `elan` 403'd, without first grepping
  `.claude/skills/` for `release.lean-lang.org`. This file already described
  the stricter case and would have pointed straight at the fix. Grep first.

### When even the toolchain *binary* is blocked — vendor it via a git branch (2026-07-11)

The olean restore above assumes a working `lean` **compiler** is already
installed. Some sandboxes are stricter: the elan downloader
(`release.lean-lang.org`) returns **403**, *and* the GitHub
`releases/download/…` release-asset path is policy-blocked, so `elan` /
`elan toolchain install` / `lake exe cache get` cannot fetch the compiler at
all. (Diagnose via `curl -sS "$HTTPS_PROXY/__agentproxy/status"` — a
`connect_rejected` to `release.lean-lang.org` is the tell.) Crucially, the
`git` protocol to the qou remote **stays reachable** (`git clone` / `git
ls-remote` of github.com work even when release assets 403), so the fix is
the same trick as the olean cache: **vendor the toolchain binary onto a
`lake-cache/toolchain-<slug>` orphan branch, split into git-blob parts.**

- **Restore (firewalled sandbox):**
  [`scripts/lean-toolchain-cache-restore.sh`](../../scripts/lean-toolchain-cache-restore.sh)
  — fetches `lake-cache/toolchain-<slug>`, reassembles the
  `lean-toolchain.tgz.part*` blobs, extracts into `~/.elan/toolchains/`, and
  verifies `lean --version`. Then run the olean restore above +
  [`scripts/lean-verify.sh`](../../scripts/lean-verify.sh) (lean-direct).
- **Seed (once, on a NON-firewalled machine that has the toolchain):**
  [`scripts/lean-toolchain-cache-seed.sh`](../../scripts/lean-toolchain-cache-seed.sh)
  — tars `~/.elan/toolchains/<name>`, splits into 90 MB parts, pushes the
  orphan branch. Needs no lean-lang.org access, only `push` to origin.

The slug derives from `lean-toolchain` (same as the olean cache), so this
stays correct across toolchain bumps. Until the branch is seeded, the restore
script exits 1 with a "seed it first" message (it cannot fetch the compiler
itself — the binary is a release asset, not in any git tree). This is the
**only** route to machine-verified Lean in a release-asset-blocked sandbox;
without it, fall back to a rigorous hand-audit and **state explicitly** that
the change was not machine-validated (CI `lean_ci.yml` is then the gate).

**Fallback workaround — source clone + from-source build (only when the
cache-branch restore above misses; battle-tested on PR #1761 + PR #1772):**

```bash
# Step 1: Clone mathlib source locally (shallow OK, ~144 MB).
cd .. && git clone --depth 1 https://github.com/leanprover-community/mathlib4.git
cd -

# Step 2: Set a global git insteadOf so Lake's mathlib fetches go to
# the local clone instead of the network.
git config --global url."file:///home/user/mathlib4".insteadOf \
  "https://github.com/leanprover-community/mathlib4"

# Step 3: Verify by running an LSP query on a mathlib-importing file.
# The first query will still be slow (cold workspace) but should
# return real diagnostics rather than timing out.
```

> **🟦 When even the mathlib `git clone` 403s (repo-scoped git proxy) —
> use the codeload tarball via the egress proxy (proven 2026-06-26, PR
> #2858).** On stricter web sandboxes the git `insteadOf` rewrites
> *every* `https://github.com/` to a **repo-scoped** git proxy that only
> allows this repo, so Step 1's `git clone …/mathlib4` returns **403**
> (and so does `lake exe cache get`). But the **HTTPS egress proxy still
> reaches `codeload.github.com`** — only the *git* path is scoped — so
> fetch the source tarball at the **pinned manifest rev** (must match the
> restored cache oleans) directly:
>
> ```bash
> REV=$(python3 -c "import json,sys; print(next(p['rev'] for p in json.load(open('lake-manifest.json'))['packages'] if p['name']=='mathlib'))")
> curl -fsS --cacert /root/.ccr/ca-bundle.crt \
>   "https://codeload.github.com/leanprover-community/mathlib4/tar.gz/$REV" \
>   -o /tmp/mathlib-src.tar.gz
> tar xzf /tmp/mathlib-src.tar.gz -C /tmp
> cp -r "/tmp/mathlib4-$REV/Mathlib" .lake/packages/mathlib/   # stage source ALONGSIDE restored oleans
> ```
>
> **Then build the missing delta with `lean`-direct — NOT `lake build`.**
> With source staged next to restored oleans, `lake build <anything>`
> sees the package dir differs from the manifest, prints
> `mathlib: URL has changed; deleting … and cloning again`, **deletes the
> restored oleans**, and re-clones (→ 403). Instead compute the
> missing-olean closure of your target and compile each missing module
> with `lean --root=<pkgRoot> -o <lib>/<Mod>.olean <src>` (set `LEAN_PATH`
> to every `*/.lake/build/lib/lean`). For a QOU file pass
> `-D autoImplicit=false` to match the package `leanOptions` — otherwise
> you get spurious `Field ?m`/instance-diamond errors that look like real
> bugs but are just the missing option. This staged + compiled the two
> oleans absent from the `qou-v4-24-0` cache
> (`Mathlib.Data.Nat.Dist`, `Mathlib.RingTheory.Idempotents`) plus the
> `IwahoriHeckeAPI` cone in ~5 min total, verifying PR #2858 — after the
> prior session wrongly declared that file "environmentally impossible"
> to compile. Don't declare Lean verification impossible until codeload
> is also blocked.

> **🟦 Two egress regimes — check which one you're in (updated 2026-07-04,
> PR #3295).** The git proxy is **not always repo-scoped**. Diagnose with
> `curl -sS "$HTTPS_PROXY/__agentproxy/status"` (lists `recentRelayFailures`
> by host) and a one-line probe `git ls-remote --heads
> https://github.com/leanprover-community/mathlib4 | head -1`:
> - **Regime A — full git egress (observed 2026-07-04):** `git ls-remote` /
>   `git clone` of *any* github repo succeeds; only `release.lean-lang.org`
>   (elan toolchain host **and** the `lake exe cache get` olean blob store)
>   returns 403. Here you can `git clone` mathlib source directly (no need
>   for the codeload tarball) — but a clone gives **source only, not
>   oleans**, and `lake exe cache get` still 403s, so oleans still come from
>   either the `lake-cache/qou-<slug>` orphan branch (QOU-only; §"PRESERVE
>   THE BUILD") or the §278 stage-source + `lean`-direct compile-the-delta
>   path. `lake build <Module>` from scratch *does* work in Regime A (it git-
>   clones mathlib, cache-get 403s, then **builds Mathlib from source** — but
>   that is the 30–60 min storm; prefer restore+delta).
> - **Regime B — repo-scoped git proxy:** even `git clone …/mathlib4` 403s;
>   use the codeload tarball above.
>
> **Bottom line:** the toolchain is pre-installed (`~/.elan/toolchains/`) and
> is invoked directly (`~/.elan/toolchains/lean-v4.24.0/bin/lean`, bypassing
> the elan wrapper, which itself tries `release.lean-lang.org` and 403s). The
> only true blocker is **prebuilt Mathlib oleans** — never "github is
> unreachable" (git egress usually works). For a **trivial `ring`/`field_simp`
> extension of an already-compiling file**, a rigorous hand-audit + CI is an
> acceptable fallback per AGENTS.md when the olean-restore path is
> unavailable and a full source build would blow the session budget — state
> the non-machine-verification explicitly.

After Step 3 succeeds, `lean_diagnostic_messages` returns real error /
warning items (not the `success: false, items: []` timeout sentinel),
unblocking iterative Lean proof development.

**Why this is the right diagnostic step.** Without LSP feedback, blind
proof iteration is the c_3-flip-flop trap — agents push speculative
"plausible" proofs that fail to compile, and the trust-but-verify rule
forces reverts. The local mathlib clone is the cheapest path to a warm
LSP when the cache is unreachable.

**History.** Captured 2026-06-03 after PR #1761 (general H_n lift of
T_β = S·1) iterated proofs for ~10 turns with sorry-scaffold-and-revert
before this workaround was applied; once LSP was warm, the LSP
diagnostics caught 4 real bugs (LinearOrderedField deprecation,
h_smul_one_sq rewrite-chain failure, h_tau_expand brittle ordering,
linear_combination sign error) within 3 turns and the proofs became
sorry-free. The same pattern is being tracked in PR #1763 (axiom
tractability triage) where the cache-host blocker is a recorded
blocker.

### Build-from-source path (when you don't need iterative LSP)

If your task is **bulk diagnostics regen** or **one-shot
build-everything**, the local clone + `git insteadOf` above is
sufficient — you don't need the cache at all. `lake build` happily
compiles Mathlib from source; it's just slower.

```bash
# After Steps 1-2 above (clone + insteadOf):
# Launch with the Bash tool's run_in_background, not nohup/setsid (bean qou-6cm9:
# detached jobs die at session boundaries).
lake build QOU > /tmp/lake-build.log 2>&1
# Monitor:
tail -f /tmp/lake-build.log
# Or sample progress:
grep -c '^✔' /tmp/lake-build.log
```

**Observed throughput (PR #1783 session, 2026-06-03):**

| Time | Modules built | `.lake/` disk |
|---:|---:|---:|
| 1.5 min | 302 | 1.0 GB |
| 5 min | 663 | 1.3 GB |
| 7 min | 894 | 1.4 GB |

Throughput slows as Mathlib modules get heavier (Algebra, Data, then
Topology / Analysis). Plausible full-Mathlib build: **1–3 hours**;
plus ~10 min for QOU. Once the build finishes, `lake exe cache get`
becomes irrelevant — the oleans are local.

### Web-sandbox addendum — three failure modes the recipe above omits (2026-06-04)

A Claude-Code-on-the-web session (PR #1802) hit a **stricter** network
policy than the PR #1783 build-from-source run, surfacing three gaps:

1. **The elan toolchain host is firewalled too — not just the cache.**
   `release.lean-lang.org` returns `Host not in allowlist`, so
   `lean_setup` / `elan toolchain install` aborts with
   `failed to parse release data … Unexpected character: H` (an HTML
   error page, not JSON). The table's "elan install 403 → run locally"
   row has a workaround: the **GitHub release asset is allowlisted**
   (`github.com/leanprover/lean4/releases/...` → 200). Install the
   toolchain by hand:

   ```bash
   apt-get install -y zstd            # tarballs are .tar.zst
   TC=$HOME/.elan/toolchains/leanprover--lean4---v4.24.0   # elan's name for the pinned toolchain
   mkdir -p "$TC" /tmp/lx
   curl -sSL -o /tmp/lean.tar.zst \
     https://github.com/leanprover/lean4/releases/download/v4.24.0/lean-4.24.0-linux.tar.zst
   tar --use-compress-program=unzstd -xf /tmp/lean.tar.zst -C /tmp/lx
   cp -a /tmp/lx/lean-4.24.0-linux/. "$TC/"
   elan toolchain list   # should now list leanprover/lean4:v4.24.0
   ```

2. **A `--depth 1` shallow mathlib clone BREAKS lake's checkout.** Lake
   pins a mathlib revision (e.g. `f897ebcf…`); a shallow clone lacks it,
   so the checkout dies with `external command 'git' exited with code
   128`. Use a **full** clone, or `cd ../mathlib4 && git fetch
   --unshallow` before building. (Step 1's "shallow OK" applies only to
   the LSP-warm path, not to `lake build`.)

3. **The global `insteadOf` can trigger a destructive re-clone loop.**
   With the Step-2 redirect set, lake may decide the mathlib remote
   "URL has changed", then **delete `.lake/packages/mathlib` and
   re-clone on every build** — wiping progress each run. If you see
   repeated `info: mathlib: URL has changed; deleting … cloning again`,
   unset the redirect (`git config --global --unset
   url."file:///home/user/mathlib4".insteadOf`) and let lake fetch
   normally, or pre-populate `.lake/packages/mathlib` from the local
   clone once and leave the redirect off.

**Bottom line for the strictest sandboxes:** if even a full clone +
un-shallow can't get `lake build QOU` past the transitive-dep fetch
(observed in PR #1802), Lean is **not mechanically compilable** in that
session — fall back to a rigorous hand-audit and say so explicitly
rather than claiming a green build you could not run.

### Two more gotchas after a `lake-cache/*` restore (2026-06-08, PR #1999)

Both cost a session **even though the restore itself succeeded**, and
both occur with **no** `insteadOf` redirect set (so they are additive to
"addendum point 3" above):

1. **The cache omits the root `Mathlib.olean`.** `lake-cache/qou-v4-24-0`
   ships thousands of Mathlib *submodule* oleans but **not** the root
   aggregator (the QOU lib never imports bare `Mathlib`, so it was never
   built/cached). A NEW file doing `import Mathlib` fails with
   `object file '…/Mathlib.olean' … does not exist` despite
   `find … -name '*.olean' | wc -l` showing ~2919 present. **Fix:** import
   specific modules — e.g. `import Mathlib.Analysis.SpecialFunctions.Sqrt`
   `+ import Mathlib.Tactic` — never bare `Mathlib` (also the §8
   minimal-imports rule).

2. **`lake env lean` / `lake build` re-resolves deps and WIPES the
   restored oleans.** On the restored tree, lake decides several
   packages' remote URLs "have changed" (the cache was seeded in another
   env) → `deleting … cloning again` → the Mathlib olean count drops to
   ~1. **This happens without any `insteadOf` redirect.** **Fix for
   verifying a single self-contained file: bypass lake** — run `lean`
   directly with a manual `LEAN_PATH`:
   ```bash
   LP=$(find "$ROOT/.lake/packages" -maxdepth 5 -type d -path '*/.lake/build/lib/lean' | tr '\n' ':')
   # for a file that imports other QOU.* modules, also add the workspace + paper oleans:
   LP="$LP$ROOT/.lake/build/lib/lean:$ROOT/folio/quantum-observable-universe/lean/.lake/build/lib/lean"
   env LEAN_PATH="$LP" ELAN_NO_OVERRIDE_NOTICE=1 lean path/to/File.lean   # EXIT 0 = checks
   ```
   lake never runs ⇒ nothing re-resolves. (Whole-lib builds still need
   lake; then expect the re-clone and budget for it.) Worked example +
   sibling scope map:
   [`docs/coordination/2026-06-08-lean-cache-architecture.md`](../../docs/coordination/2026-06-08-lean-cache-architecture.md).

<a id="verify-a-single-file-with-lean-direct"></a>
> **🟥 VERIFY a single file with `lean`-direct — NEVER `lake build`
> (2026-06-13, cost a session ~40 min).** To *verify* a PR's one or two
> changed `.lean` files, run `lean`-direct (the gotcha-#2 recipe above).
> Do **not** reach for `lake build <Module>`: even for a single module it
> re-resolves the dependency graph and **rebuilds Mathlib from source**
> — the `import Mathlib.Tactic` closure alone is ~3000 modules / 40+ min —
> *and* it wipes the restored oleans (gotcha #2). The Mathlib oleans **are
> reachable**: they ship on the `lake-cache/qou-<toolchain-slug>` branch
> (e.g. `lake-cache/qou-v4-24-0`, ~2919 oleans incl. the `Mathlib.Tactic`
> aggregator) — `git fetch --depth=1` + extract is ~2 min. Do not conclude
> "Mathlib is unreachable / Lean uncompilable" until the cache restore +
> `lean`-direct path has been tried.
>
> **Recovery if you already ran `lake build` and it started rebuilding:**
> the wipe is partial-to-total — check
> `find .lake/packages/mathlib -name '*.olean' | wc -l`; if it is well
> below ~2919 (observed `2919 → 2204`, taking out `Mathlib/Tactic.olean`),
> **kill lake and RE-RESTORE the cache branch** (the Step-0 fetch+extract)
> *before* `lean`-direct — otherwise it fails with
> `object file '…/Mathlib/Tactic.olean' … does not exist`. (To kill lake
> without the `pkill -f` pattern matching its own argv, use a bracket
> escape: `pkill -f 'lake buil[d]'`.)

### A private write overlay — and the trap it exists to avoid (2026-08-24)

`lean`-direct as described above **checks a file against the shared restored
oleans**. That is not enough the moment you *edit an existing module*: any file
importing it keeps loading the stale shared olean and **appears to compile**.
Rebuilding into the shared tree is not the answer either — it corrupts the
restore for every other agent and every later run.

Use [`scripts/lean-overlay-env.sh`](../../scripts/lean-overlay-env.sh):

```bash
scripts/lean-overlay-env.sh init                                      # once (links all 7 Reservoir libs + QOU)
scripts/lean-overlay-env.sh build HeckeTemperleyLieb/Edited.lean      # or QOU/<Chapter>/Edited.lean
scripts/lean-overlay-env.sh check /tmp/importer.lean                  # now sees it
scripts/lean-overlay-env.sh selftest                                  # invariant holds
```

> **Q3 Option 1 Multi-`lean_lib` Layout (`2026-11-24`, `qou-lref`):** All `7 + 1` `[[lean_lib]]` targets (`MathlibExt`, `QCalculus`, `TwistedFrobeniusHopf`, `ToricConicOpt`, `CompactQuantumMetrics`, `HeckeTemperleyLieb`, `BraidKnotOctonion`, and `QOU` with its `12` canonical `QOU/<Chapter>/` subgraphs) share `srcDir = "."` inside `folio/quantum-observable-universe/lean/` and emit `.olean`s under the single root `folio/quantum-observable-universe/lean/.lake/build/lib/lean/`. If rebasing an open branch authored before `qou-lref` (with files under legacy `QOU/<OldSynonym>/`), run `nice -n 10 python3 scripts/apply-lean-reservoir-migration.py --fixup-branch`.

> **🟥 An overlay is NOT a shadowing layer, and a PARTIAL overlay is worse than
> none.** Lean resolves a module by taking the **first `LEAN_PATH` root that
> contains the matching directory** and then looking **only there** — it does
> **not** fall through to later roots. So an overlay holding one rebuilt file
> breaks *every* sibling import:
>
> ```
> $ mkdir -p $OVL/QOU/SchurWeyl            # one module rebuilt here
> $ LEAN_PATH=$OVL:<shared> lean t.lean
> error: object file '$OVL/QOU/SchurWeyl/WenzlMarkovCorner.olean' of module
>        QOU.SchurWeyl.WenzlMarkovCorner does not exist
> ```
>
> — although that olean **is** present in the shared root. An *empty* overlay is
> harmless; a *partial* one fails on modules you never touched, which is why the
> symptom looks unrelated to what you were doing.
>
> The fix is to make the overlay **complete**: a symlink farm mirroring every
> module in the shared roots, real files only where you rebuilt. `init` does
> that (~9.4k links, ~37 MB, seconds).
>
> **And `lean -o` must not write through a symlink.** Building onto an unbroken
> link writes into the **shared cache** — the exact corruption the overlay was
> meant to prevent. `build` unlinks first and then asserts the output is not a
> symlink.
>
> History: two independent agents hit this within an hour on 2026-08-24, from a
> hand-rolled `LEAN_PATH` whose author (me) had assumed overlays shadow. One
> lost ~20 minutes; the other reported the symptom without being able to
> diagnose it. Both independently arrived at the symlink farm. `selftest`
> asserts *both* directions — that the trap still reproduces with a partial
> overlay, and that the farm resolves — because a guard that no longer detects
> its own known positive is a guard nobody can trust.

`LEAN_EXTRA_ROOTS` (colon-separated) prepends further read-only olean roots,
e.g. a session-local overlay left by an earlier build.

> **🟥 Lean `v4.35.0` 5-artifact overlay rule (`2026-12-30`).** Under Lean `v4.35.0`'s
> module system, every compiled module produces **five** sibling artifacts in
> `.lake/build/lib/lean/`: `<Mod>.olean`, `<Mod>.olean.server`,
> `<Mod>.olean.private`, `<Mod>.ir`, and `<Mod>.ir.sig`. Because
> [`scripts/lean-overlay-env.sh`](../../scripts/lean-overlay-env.sh) (`farm_init` and
> `build`, written for `v4.24.0`) currently links and unlinks only `*.olean`, any
> `v4.35.0` symlink-farm overlay (`/tmp/lean-ovl-*`, reaped with
> `trap 'rm -rf "$OVL"' EXIT INT TERM`) **must**:
> 1. Symlink all **five** extensions (`*.olean`, `*.olean.server`, `*.olean.private`,
>    `*.ir`, `*.ir.sig`) from every `LEAN_PATH` root during farm initialization so
>    downstream `import`s resolve server, private, and IR module data; and
> 2. Unlink all **five** sibling paths (`rm -f "$out" "${out}.server" "${out}.private" "${out%.olean}.ir" "${out%.olean}.ir.sig"`)
>    before invoking `lean -o "$out"`, so `lean` never writes auxiliary `.olean.*` or
>    `.ir*` artifacts through unbroken symlinks into the shared `.lake` cache.
>
> Note also that post-`#21664` (`2026-12-30`), the shared `7 + 1` `[[lean_lib]]` Lake
> workspace remains at `folio/quantum-observable-universe/lean/`, while MEQOU
> content-block sibling `.lean` files live under
> `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/<chapter>/`.

### ProofWidgets `widgetJsAll` release-fetch block — build the JS from source (2026-07-18)

When the **full** `lake build` path is genuinely needed (e.g. verifying a
new library `.lean` whose dependency is a `decide`-heavy sibling that
`lean`-direct can't cheaply seed), `lake build` in a web sandbox dies at:

```
✖ [n/m] Building proofwidgets/widgetJsAll
error: ProofWidgets not up-to-date. Please run `lake exe cache get` to fetch the latest ProofWidgets.
```

**Diagnosis.** It fails in *seconds* (every prior job succeeded), and the
release asset
`github.com/leanprover-community/ProofWidgets4/releases/download/v0.0.74/ProofWidgets4.tar.gz`
returns **403** — the release-download redirect (→ `objects.githubusercontent.com`)
is policy-denied even though **github.com `git clone` egresses fine** and
`registry.npmjs.org` is in the proxy `noProxy` allowlist. The message is a
**red herring**: it is emitted by a guard in **Mathlib's** lakefile —

```
-- .lake/packages/mathlib/lakefile.lean
require "leanprover-community" / "proofwidgets" @ git "v0.0.74"
  with NameMap.empty.insert `errorOnBuild "ProofWidgets not up-to-date. …"
```

which makes proofwidgets' `widgetJsAllTarget` hit `get_config? errorOnBuild
→ error msg` the instant lake attempts a **source** build, instead of
falling through to its own `npm clean-install && npm run build` fallback.
Flipping `preferReleaseBuild` in *proofwidgets'* lakefile does **not** help
— the guard is in *Mathlib's* require.

**Fix (offline; needs `node`+`npm`, both usually pre-installed at
`/opt/node22/bin`).** Two local edits under `.lake/packages` — gitignored,
never touches the repo:

```bash
LP=folio/quantum-observable-universe/lean/.lake/packages
# 1. Build the 19 widget JS bundles from source (deps from allowlisted npmjs).
#    Rollup emits straight into .lake/packages/proofwidgets/.lake/build/js/ .
( cd "$LP/proofwidgets/widget" && export PATH="/opt/node22/bin:$PATH" \
  && npm ci && npm run build )                 # ~1 min ci + ~1 min rollup
# 2. Remove the errorOnBuild guard so widgetJsAll runs its source path
#    (delete the `with NameMap.empty.insert `errorOnBuild "…"` clause on the
#     proofwidgets require in $LP/mathlib/lakefile.lean — 4 lines).
# 3. Reconfigure + build the target; -R is REQUIRED (lakefile changed).
( cd folio/quantum-observable-universe/lean \
  && export PATH="$HOME/.elan/bin:/opt/node22/bin:$PATH" \
  && lake build -R QOU.MathlibExt.<YourModule> )
```

After step 2, `lake build -R` proceeds past `widgetJsAll` (runs npm, finds
the JS/`lake.trace` up-to-date) into the real Lean build.

**Scope caveat — this alone is not enough if Mathlib isn't cached.** The
fix unblocks the *proofwidgets* target only. If the `lake-cache/*` restore
is **partial** (the `qou-v4-24-0` branches carry only ~753 Mathlib oleans —
the QOU cone — *not* the full `Mathlib.Tactic` closure, and **no**
`Mathlib.Tactic.olean` / ProofWidgets oleans), lake still has to build that
closure from source (multi-hour). Confirm with
`find .lake/packages/mathlib -name '*.olean' | wc -l` (full is ~5000+):
if it's ~753, budget hours or fall back to the rigorous hand-audit
(verify each lemma signature against `.lake/packages/mathlib/Mathlib/**`
source — which *is* fully present — and say the kernel didn't run).

**When to use which:**

- LSP iteration on one or two files → cache 403 fallback above (warm
  workspace, ~minutes to first useful diagnostic).
- Mass regen of `docs/audits/lean-compile-diagnostics.json` across all
  ~700 `.lean` files → from-source build first, then per-file
  `mcp__lean-lsp__lean_diagnostic_messages` pass; budget 2-3 hours
  end-to-end.
- Single-PR proof discharge → cache fallback; from-source build is
  overkill.

**Container-restart caveat.** In Claude Code on the web, the
container may restart between sessions and lose `/tmp/` and `.lake/`.
The mathlib clone at `../mathlib4` typically persists (it lives in
the working tree's parent). On resume: re-confirm the `git insteadOf`
redirect, then re-launch the build if needed. The build is fully
incremental — only changed modules rebuild.

### ✅ PROVEN sandbox build recipe (2026-06-04, PR #1834 session)

A web session **less-firewalled than #1802** built from source cleanly.
This is the fast path to try FIRST — it often needs no clone at all:

```bash
# 0. The toolchain is frequently ALREADY installed by a prior lean_setup —
#    it's just not on PATH. Check before reinstalling:
export PATH="$HOME/.elan/bin:$PATH"
lake --version           # if this prints "Lake version … (Lean 4.24.0)", you're set
ls .lake/packages/mathlib/Mathlib/Data/Real/Basic.lean   # mathlib SOURCE usually already fetched

# 1. Build a SINGLE module (its dep cone only), NOT all of QOU — far less to compile.
#    Use -R: a stale "compiled configuration is invalid" error means reconfigure.
#    Launch with the Bash tool's run_in_background, not nohup (bean qou-6cm9).
ELAN_NO_OVERRIDE_NOTICE=1 lake build -R QOU.Mass.MassVolDensity \
  > /tmp/lake.log 2>&1
# 2. Watch for completion with a backgrounded until-loop (NOT foreground tail):
( while pgrep -f "lake build -R" >/dev/null; do sleep 30; done; tail -25 /tmp/lake.log ) &
```

**What works / what's blocked in this class of sandbox:**
- ✅ `github.com` dep clones (aesop, Qq, batteries, **mathlib**) — succeed.
- ✅ Building Mathlib **from source** — works (toolchain already installed,
  so the `release.lean-lang.org` block is irrelevant).
- ❌ `lake exe cache get` — **hangs** (olean cache server unreachable); don't
  wait on it, go straight to from-source.
- A single-module dep cone is ~420 Mathlib modules (Real + sinh/cosh + log +
  field_simp/ring), ~tens of minutes; full QOU is 1–3 h.

> **⚠️ CACHE FALSE-POSITIVE GREEN — verify a real recompile before trusting
> exit 0 (2026-06-05, PR #1871).** After RESTORING the `lake-cache/*` orphan
> branch (below), the restored `.lake/build` oleans for a module you then
> *edit* can be treated as up-to-date by Lake's trace check, so
> `lake build -R <Module>` returns **exit 0 with an empty log without
> recompiling your new code** — a false-positive green. A red proof
> (`unsolved goals`) only surfaces on a genuine rebuild. This bit PR #1871:
> SO(3) lemmas "built green" off the restored olean, then a real recompile
> exposed `unsolved goals` (Mathlib's `Real.cosh_two_mul` is `cosh²+sinh²`,
> not `2cosh²−1`). **Rule: after restoring the cache, force a real recompile
> of any module you changed before trusting green** — `touch <file>.lean`
> first, and confirm the log actually ends with
> `Build completed successfully (N jobs)` (a recompile shows tactic-timing
> lines; a skipped build shows nothing). Do NOT infer success from exit code
> alone, and beware compound commands: a trailing `grep -c …` prints `0` but
> **exits 1** when there are zero matches, which can masquerade as a build
> failure. Prefer `grep -c … ; true` or read the explicit "Build completed"
> line.

### 🕳️ The restored cache is PARTIAL — fill a gap, don't diagnose a defect (2026-08-10)

**Measured on `lake-cache/qou-v4-24-0-new`: it carries 2970 of Mathlib's 6996
modules at the pinned rev. 4026 are absent — 58%.** The seed captures the import
cone QOU needed *at seed time*, so any file importing outside that cone fails
with

```
error: object file '.../Mathlib/Foo/Bar.olean' of module Mathlib.Foo.Bar does not exist
```

**That is a cache gap, not a defect in the file under test.** Before reporting a
Lean file as failing to compile, check whether the missing module is a
**Mathlib** module. If it is, the file is fine and the cache is short.

**Do not reach for `lake build`** — it re-resolves the dep graph, rebuilds from
source through the ~3000-module `import Mathlib.Tactic` closure, and wipes the
restored oleans. Use
[`scripts/build-missing-oleans.py`](../../scripts/build-missing-oleans.py),
which walks the import graph from one target and builds bottom-up **only what is
absent**:

```bash
# 1. Mathlib SOURCES are not in the cache — it ships oleans only, so restoring
#    it cannot fill its own holes. Clone at the pinned rev (github egress works):
REV=$(grep -A3 '"mathlib"' lakefile.toml | grep 'rev' | cut -d'"' -f2)
mkdir -p ../mathlib-src && (cd ../mathlib-src && git init -q \
  && git remote add origin https://github.com/leanprover-community/mathlib4 \
  && git fetch --depth 1 origin $REV && git checkout -q FETCH_HEAD)

# 2. Fill the gap, then verify the blocked file normally.
export LEAN_PATH=<restored build/lib/lean dirs, colon-separated>
python3 -u scripts/build-missing-oleans.py Mathlib.Algebra.Module.LinearMap.Polynomial
lean folio/quantum-observable-universe/lean/QOU/MathlibExt/EndBaseChange.lean
```

**Worked case (bean `qou-py7e`).** `QOU/MathlibExt/EndBaseChange.lean` — merged
in #4913 — could not be verified for a whole session because
`Mathlib.Algebra.Module.LinearMap.Polynomial` was absent. Closing it took **13
modules, 0 failures**, against 46 of its cone already present; the file then
gave `lean`-direct **exit 0** with both declarations axiom-clean. Minutes, versus
the 40-minute `lake build` storm the naive route triggers.

Two traps the script already works around, both of which cost time here:

- **Do not symlink the source tree** into `.lake/packages/mathlib/Mathlib` —
  `lean` rejects an input file resolving outside the root directory.
- **Running `lean` from outside the repo** hits `no default toolchain
  configured`, because elan's override is per-directory. Invoke the toolchain
  binary by absolute path (`~/.elan/toolchains/*/bin/lean`) instead of relying
  on the override.

And one about these sandboxes generally: they run as **root**, so `~` is `/root`
while the repo and any sibling clone live under `/home/user`. A script defaulting
to `~/mathlib-src` reports "sources not found" on a machine that has them — the
script searches candidate locations for exactly this reason.

### 🗄️ PRESERVE THE BUILD — seed/restore the `lake-cache/*` orphan branch

**Every agent rebuilding Mathlib from scratch is the waste to avoid.** Per
the cache strategy ([`docs/workplans/2026-05-24-lean-cache-strategy.md`](../../docs/workplans/2026-05-24-lean-cache-strategy.md)),
durable cross-container preservation lives on **orphan branches**
`lake-cache/<package>-<toolchain-slug>` (slug for `v4.24.0` =
`v4-24-0`). These survive container reclaim (git-versioned), unlike
`.lake/` (ephemeral) or `../mathlib4` (parent-tree, often persists but not
guaranteed).

> **🛑 CORRECTED 2026-09-06 — the live restore is `scripts/lean-cache-restore.sh`,
> and neither script named below exists.** `setup-lean-toolchain.sh:251` sets
> `FETCH_SCRIPT="$REPO_ROOT/scripts/lean-cache-restore.sh"`; the string
> `lake-cache-fetch` appears nowhere in it, and `ls scripts/lake-cache-fetch.sh`
> and `scripts/lake-cache-fetch-multi.py` both fail. The restore does happen on
> SessionStart — under a different name than this section gives. Use
> `scripts/lean-cache-restore.sh`. The two paths below are kept as design
> record; **do not try to run them.**
>
> **Two restore paths now wired end-to-end.** Pick the one that
> matches the branch format:
>
> ```bash
> # MONOLITHIC qou cache (production today, chunked-tgz):
> ./scripts/lake-cache-fetch.sh
>
> # PER-PACKAGE caches (PR #1957 producer's output, .olean.xz
> # + cache-index.json regen recipe):
> ./scripts/lake-cache-fetch-multi.py
> ```
>
> `lake-cache-fetch.sh` (PR #1950) auto-runs on SessionStart via
> `setup-lean-toolchain.sh` and consumes the monolithic
> `lake-cache/qou-v4-24-0` branch in either format: (a) legacy
> chunked-tgz (`lake-oleans.tgz.partNN`, current production reseed
> 2026-06-04), or (b) per-file `.lake/` tree (what
> `lake-cache-refresh.yml` writes if CI ever runs it).
>
> `lake-cache-fetch-multi.py` (PR #1967 end-to-end pair to the
> producer) walks `lake-manifest.json`, fetches each per-package
> `lake-cache/<pkg>-v4-24-0` branch in turn, decompresses each
> `.olean.xz` via the `cache-index.json` regen recipe
> (decompress_xz → compute_hashes → touch_trace), and atomic-renames
> each package's `.lake/packages/<pkg>/` into place. Verified
> end-to-end on Qq: 13 oleans round-tripped through the produce →
> push → fetch → restore → regen cycle.
>
> **🛑 `scripts/lake-cache-produce.py` DOES NOT EXIST in the tree (checked
> 2026-09-06).** Everything in this block describes a script that is not there:
> `ls scripts/lake-cache-produce.py` fails, and so does every command below it.
> The per-package cutover it describes has not happened; the live seeder is
> `scripts/lean-olean-cache-seed.sh` (monolithic chunked-tgz), documented at
> §PRESERVE THE BUILD. Kept rather than deleted because the design is the one a
> future cutover would follow — but do not try to run it. Likewise
> `lake-cache-fetch-multi.py` and `lake-cache-fetch.sh`: verify a script exists
> before building a plan on it.
>
> **SEED (ABSENT — see above) — `scripts/lake-cache-produce.py` (PR #1957).** Writes a
> separate orphan branch per package (`lake-cache/<pkg>-v4-24-0`)
> with per-file `.olean.xz` blobs + a `cache-index.json` master-index:
>
> ```bash
> # Dry-run all 9 packages — safe, shows planned content + sizes:
> ./scripts/lake-cache-produce.py
>
> # Push to a TEST suffix (doesn't touch production):
> ./scripts/lake-cache-produce.py --push --branch-suffix test
>
> # Push to the canonical branch names (live cutover):
> ./scripts/lake-cache-produce.py --push
> ```
>
> Cutover from monolithic → per-package is a single `--push` run.
> After cutover, sessions auto-restore via `lake-cache-fetch-multi.py`
> instead of `lake-cache-fetch.sh`. Production-branch overwrite is
> still an owner decision; agents should use `--branch-suffix test`
> for experimentation.
>
> See [`docs/audits/2026-06-07-lake-cache-only-new-content-design.md`](../../docs/audits/2026-06-07-lake-cache-only-new-content-design.md)
> for the full architecture (strip + xz benchmarks + zstd-shared-dict
> head-to-head). Bash one-liner below remains documented as the
> manual / audit path.

The cache branch stores the oleans as a **compressed tarball split into
<100 MB chunks** (`lake-oleans.tgz.part00…`), because GitHub hard-rejects
any single file > 100 MB on push (the qou+mathlib oleans compress to
~364 MB → 5 parts). NOT the raw `.lake/` tree (a raw multi-GB tree push is
hostile). Both restore and seed use a **separate `git worktree`** so your
main working tree is never disturbed — do NOT `git switch --orphan` in the
main tree (it leaves every file untracked and traps you with "untracked
working tree files would be overwritten" on switch-back; Copilot #1857).

> **🗄️ RESEEDED 2026-09-06 — this is the current production seed.**
> `lake-cache/qou-v4-24-0` @ `1c496980587`, seeded from a full
> **`lake build QOU UGB Leitner2005`** at the workspace root (6484 jobs, **0
> errors**), so every olean carries the `.trace` Lake needs to honour it:
>
> | | oleans | traces |
> |---|---|---|
> | mathlib | 3471 | **3471** |
> | QOU | 2702 | **2702** |
> | UGB | 28 | 28 |
> | Leitner2005 | 1 | 1 |
>
> 32 416 files, 20 parts (~1.8 GB), **100 % trace coverage**.
>
> **Verified by round-trip, not by the seeder's own output.** The pushed parts
> were streamed back through `tar tzf -` (32 416 in = 32 416 out, exit 0), and
> three oleans extracted *from the branch* hash byte-identical to local —
> `Mathlib/Tactic`, `Mathlib/Data/Real/Basic`, and `QOU/MassTheory/AtomWordShadow`.
> Rehearsed first on `lake-cache/qou-v4-24-0-test`, which is kept as the record.
>
> **How to reproduce it:**
>
> ```bash
> lake build QOU UGB Leitner2005                                  # traced tree
> scripts/lean-content-mathlib-gap.sh --build                  # ← do not skip
> # measure the OUTGOING branch first — there is no flag for this, and once
> # you force-push, its head is unreachable (GitHub refuses arbitrary-sha
> # fetches). Record these counts before replacing them:
> git fetch --depth=1 origin lake-cache/qou-v4-24-0
> C=$(git rev-parse FETCH_HEAD)
> git ls-tree --name-only "$C" | grep '^lake-oleans\.tgz\.part' | sort \
>   | while read -r p; do git show "$C:$p"; done | tar tzf - | tee /tmp/outgoing.txt \
>   | grep -c '\.olean$'
> SEED_PAPER=1 CACHE_BRANCH=lake-cache/qou-v4-24-0 \
>   scripts/lean-olean-cache-seed.sh --push
> ```
>
> **🛑 The gap step is not optional, and a seed without it is structurally
> incomplete.** `lake build QOU UGB Leitner2005` builds the dependency cone of the
> three *libraries*. Content-block `.lean` files live **outside** the package,
> so anything they import and the libraries do not is never built, never in the
> tree, and therefore never in the cache — a restoring agent's content sweep
> then reports REDs that are cache gaps wearing the costume of corpus defects.
>
> Measured 2026-09-06 (bean `qou-tpdg`, PR #6827): content blocks import **252**
> distinct Mathlib modules and **4** were missing —
> `Analysis.Complex.UpperHalfPlane.Basic`, `Analysis.Real.Pi.Bounds`,
> `RingTheory.HopfAlgebra.Basic`, `Topology.FiberBundle.Basic` — and those 4
> accounted for **all 8 REDs** of a 938-file sweep. The reseed earlier that same
> day inherited the gap, because its recipe was `lake build QOU UGB Leitner2005`
> and nothing else. `lean-content-mathlib-gap.sh` closes it, and goes through
> `lake` rather than `lean -o` so the oleans carry the `.trace` the coverage
> guard needs.
>
> **🛑 CORRECTION to what this note said on 2026-09-06.** It claimed *"the
> documented path does not work — nothing in this repo writes `$BUILT_FILE`"*,
> and told you to reconstruct that file from the build log. **That was wrong,
> and it was wrong because I quoted a stale comment instead of reading the
> code.** `build-missing-mathlib-oleans.sh` does write it: `: > "$BUILT_FILE"`
> at line 53, `echo "$mod" >> "$BUILT_FILE"` at line 70. The PR #4705
> producer/consumer mismatch is fixed; only the seeder's comment about it is
> stale.
>
> What was genuinely missing is narrower: that producer compiles with `lean -o`,
> which writes **no `.trace`**, so the `$BUILT_FILE` it produces lists modules
> whose oleans fail the 90 % trace guard — correctly, since Lake would rebuild
> and evict them on restore. Nothing wrote a `$BUILT_FILE` from a **traced**
> build. The seeder now derives one itself from paired `.olean`/`.trace` files
> when the file is absent, so a plain `lake build` is all you need and the
> manual reconstruction above is retired. Deriving from the trace side makes the
> guard pass by construction; it also found **3472** modules where the
> log-scrape found 3471, because Lake had cached one rather than rebuilding it.
>
> **Do NOT reach for `SEED_ALLOW_NO_MATHLIB=1`, and do not run `SEED_PAPER=1`
> alone against the production branch.** `SEED_PAPER` adds
> `content/*/lean/.lake/build` — the paper *build output*, not any mathlib — so
> on its own it force-pushes a **mathlib-less** branch over the working one, and
> the next agent's restore then finds no Mathlib and concludes Lean is
> unavailable. The `n_ml` guard is the only thing standing between that and
> production; it was right to refuse.
>
> **🛑 What was NOT measured: the branch this replaced.** Its head
> `a2bf415e7a7` was force-pushed away before being inspected and is now
> unreachable (GitHub refuses arbitrary-sha fetches). So no before/after
> comparison exists, and an earlier claim of mine — that the predecessor "was
> built lean-direct and carried the trace gap" — is **withdrawn as unsupported**;
> AGENTS.md records the 2026-08-31 seed at 6170/6172 oleans with 100 % paired
> traces, which contradicts it. The 0-trace root mathlib this container booted
> with is real, but its provenance is unknown. **Measure the outgoing branch
> before the next reseed** — stream its parts through `tar tzf -` and record the
> counts here first.
>
> Superseded record follows.
>
> **Reseeded 2026-07-02:** `lake-cache/qou-v4-24-0` then held a near-complete
> library build @ main `c3a94315` — **859 QOU oleans (96% of the library;
> the ~38 misses are the known pre-existing red files + their dependents),
> 19 UGB, 1 Leitner2005, and 2962 mathlib oleans (the RepThy/Wedderburn addon
> is folded in — the separate addon branch above is now redundant, per
> bean `bnyo`)**. 10 chunks (~930 MB), restore-checked in a clean temp dir.
> Built lean-direct (topological orchestrator, no lake — this sandbox's git
> proxy 403s package grafts, so lake would have deleted the restored
> mathlib package on the URL mismatch). RESTORE from it before rebuilding.
> (Prior seed 2026-06-04 held only the 1838-job `QOU.Mass.MassVolDensity`
> dep cone / ~202 QOU oleans.)

**RESTORE first (before any from-source build):**
```bash
if git fetch --depth=1 origin lake-cache/qou-v4-24-0 2>/dev/null; then
  git ls-tree --name-only FETCH_HEAD | grep '^lake-oleans\.tgz\.part' | sort \
    | while read -r p; do git show "FETCH_HEAD:$p"; done > /tmp/lake-oleans.tgz \
    && tar xzf /tmp/lake-oleans.tgz \
    && echo "restored .lake from cache branch — skip the rebuild"
else
  echo "cache branch not seeded yet — build from source, then SEED it (below)"
fi
```

> **⚠ Post-restore hazard — verify mathlib's origin URL BEFORE running
> lake (2026-06-10, found on PR #2094).** The tar carries
> `.lake/packages/mathlib/.git` from the *seeding* container; if its
> `origin` URL differs from the manifest URL (e.g. it recorded the
> seeder's git proxy), the first `lake` invocation prints
> `mathlib: URL has changed` and **deletes the restored package —
> including its 2.8 GB of oleans — before re-cloning**. Check first:
>
> ```bash
> git -C .lake/packages/mathlib remote get-url origin   # must match lake-manifest.json
> # mismatch → fix it instead of letting lake delete the build:
> git -C .lake/packages/mathlib remote set-url origin \
>   https://github.com/leanprover-community/mathlib4
> ```
>
> If lake already deleted it: after the re-clone completes (rev will
> match the manifest pin), re-extract **only the build dir** from the
> still-fetched cache objects — `tar xzf <tgz> -C "$ROOT"
> ".lake/packages/mathlib/.lake/build"` — and the oleans replay
> (trace hashes are content-based, so the fresh clone's sources match).
>
> **Variant: packages restored with NO `.git` at all (2026-06-10, PR
> #2094 continuation).** If the seed tar carries package sources +
> oleans but no `.git` dirs (check: `git -C .lake/packages/mathlib
> remote get-url origin` falls through to the PARENT repo's origin —
> a misleading proxy URL), do **not** let lake touch the tree (it
> deletes and re-clones, losing the oleans). **Graft** valid git
> state in place first — per `lake-manifest.json` entry: `git init` +
> `git remote add origin <url>` + `git fetch --depth=1 origin <rev>`
> (GitHub is allowlisted) + `git checkout -qf <rev>` inside each
> package dir. Lake then accepts every package untouched and the
> first build runs straight off the restored oleans (verified:
> Qq probe build, 2947 mathlib oleans intact). A package dir missing
> entirely (e.g. `Cli`) is fine — lake clones just that one.

**SEED after a successful build** (so the NEXT agent restores in ~2 min
instead of rebuilding in ~30+) — worktree-based, tarball created in-repo:
```bash
WT=/tmp/lake-cache-wt
# 1. Pack the built oleans (compressed). Create the tarball where the
#    worktree can `git add` it — git cannot add a path outside its tree.
#    ⚠ The QOU package build lives in the NESTED Lake dir
#    `content/*/lean/.lake/build` — root `.lake/build` does NOT exist in
#    this checkout, so the old glob `.lake/build .lake/packages/*/...`
#    silently shipped a tarball with ZERO QOU oleans (only Mathlib). The
#    restore-check (Step 4 below) is what catches this; ALWAYS run it.
#    (2026-06-26: this is exactly why prior production reseeds held only
#    the ~202-olean Mass cone — the QOU oleans were never packed.)
# (No `2>/dev/null` — a missing path must fail LOUDLY; suppressing tar's
#  "No such file or directory" is what made the old glob bug silent.)
tar czf /tmp/lake-oleans.tgz content/*/lean/.lake/build .lake/packages/*/.lake/build
# 2. Orphan branch in a SEPARATE worktree (main tree untouched, no trap).
git worktree add --orphan -b lake-cache/qou-v4-24-0 "$WT" 2>/dev/null \
  || { git worktree add --detach "$WT"; git -C "$WT" checkout --orphan lake-cache/qou-v4-24-0; \
       git -C "$WT" rm -rfq --cached . 2>/dev/null; git -C "$WT" clean -fdxq; }
# 3. Split into <100 MB chunks INSIDE the worktree (GitHub rejects >100 MB files).
( cd "$WT" && split -b 90m -d /tmp/lake-oleans.tgz lake-oleans.tgz.part )
git -C "$WT" add 'lake-oleans.tgz.part*'
git -C "$WT" commit -qm "seed lean cache: qou+mathlib oleans @ lean v4.24.0 (chunked <100MB)"
git -C "$WT" push -u origin lake-cache/qou-v4-24-0
git worktree remove --force "$WT"                      # main branch never left
```
> **HTTP 413 on the seed push (2026-06-10).** The web-sandbox git
> proxy caps a single push payload — an ~800 MB one-commit pack is
> rejected with `RPC failed; HTTP 413`. Workaround (verified): commit
> **each ~90 MB chunk as its own commit** inside the worktree and
> `git push` after each one (`--force` on the first push to replace
> the old cache history). Restorers are unaffected — the restore
> recipe reads the tip tree, which contains all chunks.

> **Step 4 — VERIFY the seed in a clean temp dir (MANDATORY — catches the
> QOU-oleans-missing bug).** A silent bad seed corrupts the cache for every
> downstream session, so prove the pushed branch restores before trusting it:
> ```bash
> T=/tmp/restore-check; rm -rf "$T"; mkdir -p "$T"
> git fetch --depth=1 origin lake-cache/qou-v4-24-0
> git ls-tree --name-only FETCH_HEAD | grep '^lake-oleans\.tgz\.part' | sort \
>   | while read -r p; do git cat-file -p "FETCH_HEAD:$p"; done > /tmp/rc.tgz
> tar xzf /tmp/rc.tgz -C "$T"
> # MUST be non-zero — if 0, the tar glob missed the nested QOU build dir:
> find "$T" -path '*/lib/lean/QOU/*.olean' | wc -l
> ```
> Seeding to a `-test` branch suffix first (then a ref-only force-push
> cutover to production — the blobs are already on the remote, so the
> cutover uploads nothing and dodges the 413) is the safe path for the
> load-bearing production branch.

Keep ≤ 8 such branches (owner cap); the
[`lake-cache-refresh.yml`](../../.github/workflows/lake-cache-refresh.yml)
workflow prunes/refreshes on `lean-toolchain`/`lakefile.toml` changes — if
CI billing is up, prefer triggering it over an ad-hoc multi-GB agent push.

**Rule for agents going forward:** RESTORE → (build only if miss) → SEED.
Never silently rebuild Mathlib and throw the oleans away.

> **⚠ …but WHICH seed route depends on how you built (2026-08-11).** This rule
> and the `lean`-direct verification guidance below are both right, and together
> they invite one wrong step — feeding lean-direct output to the monolithic
> seed script. Pick the route by build method:
>
> | you built with | seed route |
> |---|---|
> | `lake build` | [`lean-olean-cache-seed.sh`](../../scripts/lean-olean-cache-seed.sh) → the monolithic `lake-cache/qou-<slug>` branch |
> | `lean`-direct (`lean f.lean -o …`) | an **addon** orphan branch via plain `tar` — e.g. the H₄ Wedderburn cone addon above |
>
> Why they differ: `lean -o` writes `.olean` + `.ilean` and **no `.trace`**,
> which is Lake bookkeeping only `lake build` produces. So:
>
> * The monolithic script's 90 % trace guard **refuses** a lean-direct set, and
>   that refusal is **correct** — its own header says so. Do not force it.
>   Forcing it is worse than not seeding: Lake treats untraced oleans as stale,
>   rebuilds, and **evicts** them (bean `02kc`).
> * An **addon tarball is not subject to that** — it is restored by `tar xzf`,
>   not by Lake, and untraced oleans are exactly what a `lean`-direct +
>   `LEAN_PATH` consumer needs. Bean `02kc`'s finding was that such a cache
>   *"only ever worked for direct `lean` + LEAN_PATH invocations"* — a
>   limitation on the consumer, not a prohibition on seeding.
> * Paper (`QOU`/`UGB`/`Leitner2005`) oleans are excluded from the **monolithic**
>   branch by default, valid there only right after `lake build QOU` at the
>   pinned rev (`SEED_PAPER=1`). The addon route carries them fine.
>
> History: this note first read *"a lean-direct build CANNOT seed, do not try"*
> — an over-claim, written before the H₄ addon branch above existed and without
> checking whether a non-Lake route was possible. One session accordingly
> rebuilt the whole H₄ cone lean-direct and then withdrew its offer to preserve
> it as unseedable; a sibling seeded the same cone as an addon that same day.
> The honest scope is the table: a *route* was unavailable, not the goal.

## Delegate the install to a sub-agent (recommended for the main task)

The full bootstrap (elan + GitHub-toolchain workaround + full mathlib clone
+ from-source olean build) is **long, fiddly, and frequently blocked** — it
should **not** run in the foreground of a content/proof task. Kick off a
**background sub-agent** so the main session keeps moving, then verify the
target file(s) when it reports back.

```text
Agent(
  subagent_type = "general-purpose",
  run_in_background = true,
  description = "Bootstrap Lean + verify <file>",
  prompt = <the runbook below + the specific file/lemma to compile>
)
```

**Sub-agent runbook (give it these env facts so it doesn't re-derive them):**

1. **Probe the network first:** `curl -sI https://github.com` (usually 200)
   vs `curl -sI https://release.lean-lang.org` (often 403 in web sandboxes).
   This decides the toolchain path: if `release.lean-lang.org` is blocked,
   use the **GitHub-release manual install** in §"Web-sandbox addendum" item 1
   (`apt-get install -y zstd`; curl the `lean-<ver>-linux.tar.zst` asset from
   `github.com/leanprover/lean4/releases/...`; extract into
   `~/.elan/toolchains/leanprover--lean4---<ver>/`). Set `ELAN_UPDATE_CHECK=0`
   to suppress `release.lean-lang.org` pings.
2. **Mathlib:** a **full** clone (NOT `--depth 1` — item 2 of the addendum:
   shallow breaks `lake`'s rev checkout) at the repo-pinned commit
   (`grep inputRev lake-manifest.json`). For a *single-file* check, a scratch
   lake project with `require mathlib from "<local path>"` (path dep) sidesteps
   the `insteadOf` re-clone loop (item 3).
3. **Build is slow** (no cache → oleans from source). Let it run; report
   progress. Compile the **statement** first (`sorry` ⇒ only a sorry warning),
   then the proof.
4. **Report findings even if blocked** — the exact failing step + whether it
   is a *hard* network block vs. just slow. Per the §"Web-sandbox addendum"
   bottom line: if even a full clone can't get past the transitive-dep fetch,
   Lean is **not mechanically compilable** in that session — say so explicitly
   and fall back to a rigorous hand-audit; do **not** claim a green build you
   could not run.

**Why a sub-agent:** the install can take many minutes (toolchain fetch) to
hours (full mathlib from source). Foreground-blocking the main task on it is
the anti-pattern; the sub-agent isolates the wait and returns a clean verdict
(verified / blocked-where).

## PATH Configuration

All session scripts source `scripts/lib/lean-env.sh`, which sets:

```bash
export PATH="$HOME/.elan/bin:$HOME/.local/bin:$HOME/.bun/bin:$PATH"
```

The paper-assistant inherits the shell's PATH when launched via `.mcp.json`.
Ensure elan's bin directory is on the PATH in the shell profile
(`~/.bashrc`, `~/.zshrc`, or `~/.profile`).
