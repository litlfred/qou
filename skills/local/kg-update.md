---
name: kg-update
description: >
  Standing step for every swarm agent on litlfred/qou: bring the knowledge graph
  (each content block's generated `<block>.jsonld` node) up to date with the
  branch, prove it with the KG JSON-LD check, and say whether the PR wants a
  staging preview (label `preview`). Run before handing a PR to the merge
  manager; the merge manager runs it again on the merged tree. Has an explicit
  contract (preconditions, required outputs, the check).
roles: [collaborator, owner]
user_invocable: true
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# `/kg-update` — keep the knowledge graph current (standing swarm step)

> **Platform rules win (owner, 2026-11-27).** Where this local skill differs from the cat-harness KG rules (`req:agent-workflow`, `req:content-lifecycle`) or from [`swarm-management`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/swarm-management.md) and [`merge-manager-watcher`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/merge-manager-watcher.md), those win. The KG JSON-LD check is the only red pre-merge gate and all other QA runs after the merge.

Owner, 2026-12-04, verbatim: *"standing process for swarm agent - update KG.
should be skill w/ contract"*. Recorded in
[`docs/coordination/owner-rulings.md`](../../docs/coordination/owner-rulings.md).

Every content block is a KG node: its `.ts` is the source and its generated
`<block>.jsonld` sibling is the node the site, the review pages and other
agents read as authority. A block edited without regenerating its node leaves
the KG saying something the paper no longer says (the photon PRs of
2026-11-25 left 11 nodes stale this way). So updating the KG is not a cleanup
someone does later: **every swarm agent does it on every PR, and the merge
manager re-checks it on the merged tree.**

## Contract

| | |
|---|---|
| **Who** | Every swarm sibling (coding, proof, prose, compute) before it hands a PR to the merge manager, and before each later push that touches `folio/`. The merge manager on the merged tree (train head, or the PR rebased onto `main`) before it lands. |
| **Preconditions** | (P1) A qou checkout on the PR branch, rebased onto current `origin/main`. (P2) Root layer mounts present: `qou.json`, `cat-harness-tools/`, `folio-assistant-sci/`, `node_modules/`. If not, `bash .github/mount-from-lock.sh && bun install` (about 40 s, measured 2026-12-04). Never generate from the light platform under `folio-assistant/`: the wrapper refuses it (exit 3), because it would rewrite every node with the shared default `@context`. (P3) The block `.ts` edits for this PR are made. |
| **Required outputs** | (O1) Every `<block>.jsonld` the branch's `.ts` changes imply is regenerated and **committed on the same branch** as the `.ts` change, in the same commit or the next one. (O2) No node carries the shared default `@context` (the wrapper refuses it). (O3) One `KG-UPDATE:` line in the PR body (sibling) or merge report (merge manager), copied from the script's output, naming the head SHA and papers checked. (O4) A preview decision in the PR body: `Preview: yes` (label `preview` added) or `Preview: no`, with one reason. (O5) If the branch adds, removes, moves or reorders blocks or sections, every affected section opens with an overview block and its chapter thread is updated to match ([`section-overview`](section-overview.md), owner 2026-12-18). |
| **The check that proves it** | `bash scripts/kg-update-check.sh --check` exits 0 and prints `KG-UPDATE: PASS … uncommitted-nodes=0`. It runs `scripts/gen-block-jsonld.sh --check --paper quantum-observable-universe` plus every other `folio/<p>/` paper the branch touches. This is the KG JSON-LD check, **the only red pre-merge gate** (owner, 2026-11-27, [`qou-merge-workflow`](qou-merge-workflow.md) §Fast merges). The CI mirror is [`kg-vocabulary-gate.yml`](../../.github/workflows/kg-vocabulary-gate.yml), which also self-tests by perturbing one node. |
| **Failure** | A sibling does not hand over a PR that fails the check; it regenerates and commits. The merge manager does not land a PR or train whose merged tree fails; it sends the PR back to its thread with the failing paper and the regenerate command, and lands the rest of the train. |
| **Cost** | About 5 s for the whole paper (4,326 nodes, measured 2026-12-04), after the one-off mount. |

## Steps (sibling)

1. Mount once per checkout if needed (P2).
2. After the `.ts` edits, regenerate and check:
   ```bash
   bash scripts/kg-update-check.sh            # regenerate touched papers, then --check
   ```
   It refuses a write of more than 200 nodes (`QOU_JSONLD_MAX_REWRITE`): a
   normal PR touches tens. Thousands means a wrong platform or a platform
   re-pin; look at `index.lock.json` before re-running with
   `scripts/gen-block-jsonld.sh --force`.
3. Stage the regenerated nodes by explicit path (never `git add -A`; see
   [`swarm-sibling-launch`](swarm-sibling-launch.md) §2.4):
   ```bash
   git add -- $(git status --porcelain -- 'folio/*.jsonld' | awk '{print $2}')
   ```
   Commit and push with the `.ts` change.
4. Run `bash scripts/kg-update-check.sh --check` again and paste its
   `KG-UPDATE: PASS` line into the PR body (O3).
5. Decide the preview (O4, below).
6. In the merge request to the merge manager, line 5 ("Local QA gate
   verdicts") starts with the `KG-UPDATE:` line.

## Steps (merge manager)

On the merged tree (train head, or the PR rebased onto `main`), before landing:

```bash
bash scripts/kg-update-check.sh --check --base origin/main
```

Exit 0: land. Exit 1: eject that PR from the train (`Process_MergeRefusal`),
send it back with the stale paper named, land the rest. Exit 3: mount the
root layers and re-run; never land on an unrun check. Put the `KG-UPDATE:`
line in the merge report. After landing, `post-merge-rebuild` publishes the
site from the new `main`.

## Preview label (authoring and review)

Owner card, 2026-12-04: staging previews are built **only for PRs labelled
`preview`** (label exists in qou; workflow `preview-on-label.yml`, PR #11310;
KG gateway "Labelled preview?" in folio-assistant-core's content-change-review
process, PR #946). A labelled PR's head is published under `branches/<slug>/`
on gh-pages and re-published on each push.

- **Author (sibling):** add the label when a reader needs to *see* the change
  rendered: content prose or maths a reviewer should read, a figure, a table,
  a site or QA page. Skip it for Lean-only, compute-only, scripts, skills and
  docs changes. Add it with
  `gh api -X POST repos/litlfred/qou/issues/<n>/labels -f 'labels[]=preview'`
  and write `Preview: yes` or `Preview: no` with the reason in the PR body.
- **Owner card on a content PR (qou-uipv, owner card 2026-12-11):** a PR
  whose change the owner is asked to approve on a decision card always gets
  the label, and the card's thread post carries the preview link,
  `https://litlfred.github.io/qou/branches/<slug>/en/review/` (`<slug>` is
  the branch with every character outside `[A-Za-z0-9._-]` turned into `-`),
  as a `blastRadius.assets[]` link
  ([`author-decision-card`](author-decision-card.md)). Wait for the preview
  before posting the card; if its build fails, `preview-index.yml` says so
  on the PR.
- **Reviewer / merge manager:** if a PR changes rendered content and has no
  label and no `Preview: no` reason, add the label and ask for the preview
  link before review sign-off. The preview is review help, never a merge gate:
  only the KG JSON-LD check (and `merge:guard`) block a merge.
- **Size:** a preview stores only the files that differ from the live site
  (the platform's `staging-share.ts`; a worker serves the rest), and the
  publisher refuses one that would still store over 200 MB. Full-copy
  previews took gh-pages past GitHub Pages' 1 GB limit on 2026-12-15, and the
  live site stopped deploying until `branches/` was deleted.
- **Housekeeping** (`.github/workflows/preview-index.yml`, after each Site
  publish run and each PR close): writes `branches/index.jsonld` (the list
  the review page reads), removes a preview from gh-pages once its PR closes
  (record left at `branches/_retired/<slug>.json`), and comments on the PR
  when its preview build failed. All live previews:
  <https://litlfred.github.io/qou/branches/>.

## What this skill does not cover

- Lean library modules without a block (`scripts/lean-kg-coverage.py`): that
  ledger runs after merge, warn-only.
- Library entries under `library/`: their nodes are generated by the ingestion
  skills ([`paper-importer`](paper-importer.md)).
- The KG's vocabulary and validation rules live in
  [litlfred/folio-assistant-core](https://github.com/litlfred/folio-assistant-core).
