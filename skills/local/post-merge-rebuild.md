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
git fetch origin main && git switch main && git pull --ff-only
bash scripts/publish-main-local.sh --deploy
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
