---
name: post-merge-rebuild
description: Rebuild and publish qou's site after a merge to main, from an agent's checkout, because GitHub Actions is not enabled on push. Run after every merge to main.
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# post-merge-rebuild

> **Platform rules win (owner, 2026-11-27).** Where this local skill differs from the cat-harness KG rules (`req:agent-workflow`, `req:content-lifecycle`) or from [`lean-cache-manager`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/lean-cache-manager.md) and [`repo-cache-manager`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/repo-cache-manager.md), those win. In short: questions only on cards; beans are the tracker; threads never self-merge and send the PR number and full head SHA to the merge manager; the KG JSON-LD check is the only red pre-merge gate and all other QA runs after the merge; merges run under time-boxed grants, with the owner's card outside one; no repository secrets; one shared non-constructive axiom; no unverified external report as a source. Post-merge cache refreshes are the merge manager's cache lanes.

Owner, 2026-11-23: *"agents should rebuild when merge to main if github actions
not enabled"*. Actions on qou is `workflow_dispatch`-only (owner directive
2026-06-30, billing), so a merge to `main` does not rebuild the site. The agent
that merged does.

## When

After **every** merge to `main` you perform or are told about, unless the
GitHub Actions run of `build` was dispatched for that commit and succeeded.

## How

```bash
cd ~/space_cats/qou        # or the container's checkout
bash scripts/setup-folio-assistant.sh   # once per container; installs the pinned platform
git fetch -q --no-tags origin '+refs/heads/main:refs/remotes/origin/main' && git switch main && git merge --ff-only origin/main
bash scripts/publish-main-local.sh --deploy
```

### Shallow-safe `git worktree add` local publish pattern (swarm / disk-constrained hosts — STRICT, 2026-12-16)

When publishing from a merge-steward worktree `$MR` whose parent repository is a **shallow** checkout, **NEVER use `git clone --shared`** to stage a temporary publish directory. `git clone --shared` omits `.git/shallow` in the new clone, causing `publish-main-local.sh`'s internal `git fetch origin main` to unshallow all `~1.65M` objects (`multi-GB` packfile) and fail with root-disk `ENOSPC`.

Instead, attach an ephemeral `git worktree add` off `$MR` (which inherits `.git/shallow` and shares the object store at `0` duplicate packfile bytes) inside an `EXIT`-trapped subshell that cleans up `.gh-pages-worktree`, `/private/tmp/qou-pub`, `/private/tmp/qou-shared-cargo-target`, and `$TMPDIR/published-root-*` automatically:

```bash
(
  set -euo pipefail
  MR="/Users/litlfred/space_cats/qou-wt/merge-runner"   # active merge-steward checkout
  PUB_ROOT="/private/tmp/qou-pub"
  PUB_WT="$PUB_ROOT/qou"
  trap '
    rm -rf "$PUB_WT/.gh-pages-worktree" /private/tmp/qou-shared-cargo-target "${TMPDIR:-/tmp}"/published-root-* 2>/dev/null || true
    git -C "$MR" worktree remove --force "$PUB_WT" 2>/dev/null || rm -rf "$PUB_WT"
    rm -rf "$PUB_ROOT"
    git -C "$MR" worktree prune 2>/dev/null || true
  ' EXIT
  rm -rf "$PUB_ROOT" && mkdir -p "$PUB_ROOT"
  nice -n 15 git -C "$MR" fetch -q --no-tags origin '+refs/heads/main:refs/remotes/origin/main'
  git -C "$MR" worktree add -B main "$PUB_WT" origin/main
  cd "$PUB_WT"
  # Copy-on-write APFS clone (or symlink) pinned platform mounts if needed:
  for layer in cat-harness cat-harness-tools folio-assistant-core folio-assistant-sci; do
    [ -e "$MR/$layer" ] && [ ! -e "$PUB_WT/$layer" ] && /bin/cp -cR "$MR/$layer" "$PUB_WT/$layer"
  done
  [ -e "$MR/node_modules" ] && [ ! -e "$PUB_WT/node_modules" ] && ln -s "$MR/node_modules" "$PUB_WT/node_modules"
  LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 15 \
    bash scripts/publish-main-local.sh --deploy
)
```

`publish-main-local.sh` runs the same steps, in the same order, as the
`publish-main` job of the platform's `folio-staging.yml`, which `build.yml`
calls when someone dispatches it:

0. `python3 scripts/generate-accuracy-scorecard.py --check --qa-report` (skill
   `accuracy-scorecard`), failing fast before the site build if `ACCURACY.md`
   drifted from its 12 upstream witnesses, failed public-reader hygiene, or lost
   its `README.md` link;
1. `scripts/build-site.sh`, the folio site plus `_site/accuracy/index.html`
   (`/accuracy/`) plus the Lean library render (folio-assistant-sci skill
   `lean-html-docs`), staged at `_site/lean/`;
2. the harness rail (`rail-standalone-pages.ts --foreign-site`), which rails
   both standalone harness pages and `/accuracy/`;
3. `publish-main-site.ts`, which deletes only the files its previous publish
   listed in `_main-site.json`, so `branches/`, the July `lean/`, `drafts/` and
   the PDFs README links are left alone;
4. a render-log entry and one commit on `gh-pages`;
5. the push (only with `--deploy`).

Without `--deploy` it stops after the commit in `.gh-pages-worktree/`, which is
the way to check a run before publishing.

**Before step 1, on the merged `main` (BLOCKING, owner 2026-11-25):**
`scripts/gen-block-jsonld.sh --check`. The site build refuses a missing or stale
block node, and two PRs that each passed can still leave nodes stale between
them. If it fails, do not publish: regenerate with
`scripts/gen-block-jsonld.sh --paper <paper>`, open a PR with the nodes, merge
it, then rebuild. Exit 3 means the root layer mounts are absent; run
`bash .github/mount-from-lock.sh && bun install` first.

**Also on the merged `main` (not blocking):** `bun run scripts/gen-producer-tools.ts
--check`. The list of producer Tools (`tool-defs/producers.json`) comes from the
blocks, so any merge that wires a computation makes it stale. When it fails, run
the script without `--check` and commit the file in the next tooling PR.

## Lean ratchets (post-merge QA, run by hand)

After a merge, on `main`, run `scripts/transcendental-boundary-audit.py --check`
(analytic results stay in `QOU/Transcendental/`), `scripts/coev-routing-audit.py --check`
(non-constructive content there routes through a rate, a resolution or a named `[Coev]`
conjecture) and `scripts/base-ring-audit.py
--check` (§7c: no new `[Field _]` / `[DivisionRing _]` binder or `field_simp` on the
algebraic side; restate over a ring, with `q : Rˣ` for an invertible parameter), and
`scripts/mathlibext-namespace-audit.py --check` (no new MathlibExt file with a `QOU.*`
namespace; bean `qou-lwoj`). All four baselines only shrink. A red result becomes a bean and a
follow-up PR; none is a pre-merge gate, and none stops the publish. They are not yet wired into
`publish-main-local.sh`: that file is fenced for the public release, and wiring it
waits on the owner's card.

## The Lean render needs Lean

`build-site.sh` builds `lean/` only when `lake` is on `PATH`. It restores the
warm cache first (`lean-docs-build.sh --restore`, about 2 minutes). Without
`lake` it prints **SKIPPED** and the site is published without a fresh
`lean/`. Say so in the merge report. `QOU_LEAN_DOCS=1` makes a missing `lake`
an error, for a run that must include it.

## Report

State in the merge report: the merged sha, whether the push happened, and
whether `lean/` was rebuilt or skipped. A skipped rebuild is reported, never
silent.

## What this does not do

- It does not build the TeX PDFs. `publish.yml` did, and the platform deleted
  it on 2026-11-10; nothing replaces it yet.
- It does not touch `branches/` previews. A branch preview is
  `folio-staging.yml` dispatched on that branch, or the platform's
  `stage-folio-local.ts`.
