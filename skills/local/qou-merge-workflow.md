---
name: qou-merge-workflow
description: "How work moves to main in qou: fast merges with one pre-merge gate, rebuilding the site after every merge, sibling-intent coordination, branch naming, combining related work, and the branch + PR rules."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# QOU branch, PR and merge workflow

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## 🟥 FAST MERGES: ONE PRE-MERGE GATE, QA AFTER (owner ruling 2026-11-27) — STRICT

Verbatim: *"i dont want to have slow merge times, no red gates (excpet
json(ld) KG publication). all QA runs after. can be agent, does not need to be
github action w/ runner queue issues."* (and: *"current harness merge/CI
workflow WAY TOO SLOW"*). Recorded in
[`docs/coordination/owner-rulings.md`](../../docs/coordination/owner-rulings.md), 2026-11-27.

- **Before a merge, only three things can block it:** the merge guard run by the
  merging agent, `bun run cat merge:guard <pr>` (never `--full-tier`; CI is
  advisory on a non-release merge), the JSON-LD KG publication check
  (`gen-block-jsonld --check` on the PR head), and a NEW strangler crossing
  (third bullet below; owner card 2026-12-04). Nothing else is a red gate.
- **Merges go through the merge steward.** A thread whose PR is ready sends its
  head SHA to the session holding the merge-steward lane (today the thread
  "Take over the swarm"), never merges it itself, and pushes nothing more
  unless the steward sends it back. The steward merges under the owner's grant
  recorded in `docs/coordination/owner-rulings.md`; axiom, core-definition and
  held PRs still need the owner's own tap.
- **Every agent updates the KG; the check is a skill with a contract**
  (owner, 2026-12-04): [`kg-update`](kg-update.md). Siblings regenerate and
  commit their `.jsonld` nodes and paste the `KG-UPDATE: PASS` line from
  `bash scripts/kg-update-check.sh --check` into the PR body; the merging
  agent re-runs it on the merged tree (train head or rebased PR) and puts the
  line in the merge report. The `preview` label (staging preview, owner card
  2026-12-04) is review help, set by the author or reviewer per that skill,
  and never a merge gate.
- **The merging agent also runs the Recycle Bin deletion guard, as a WARNING,
  not a merge block** (owner card 2026-12-03, "Warn only").
  `python3 scripts/fsh-guts-deletion-guard.py --base origin/main` on the PR
  head takes seconds. A finding means the PR deletes content with no fsh-guts
  copy and no recorded owner consent: name it in the merge report so the owner
  sees it, and retire the files to the bin in a follow-up. See
  [`fsh-guts-recycle-bin`](fsh-guts-recycle-bin.md).
- **The merging agent also runs the voice-leak diff, as a WARNING, not a merge
  block** (owner card 2026-12-22, *"Reword, and warn on new ones"*).
  `bun run folio/pipeline/voice-leak-diff.ts --base origin/main` on the PR head
  takes seconds. It lists each prose line the PR adds that names Lean or one of
  its declarations, or speaks in the first person. Name the findings in the
  merge report and send them to the PR's thread for a follow-up. Exit 2 means
  the PR is unchecked, not clean.
- **Third merge-queue block: NEW strangler crossings** (owner card 2026-12-04,
  *"Block on merge queue only"*). The merging agent runs
  `python3 scripts/strangler-ratchet-diff.py` on the PR head. Exit 1 (the PR
  itself adds a transcendental-boundary / base-ring / MathlibExt-namespace /
  divided-power / coev-routing crossing, or grows a baseline without a designed
  `Strangler-admit:` line) means **do not merge**: send it back to the PR's
  thread. Exit 3 is UNKNOWN, never a pass. The backlog never blocks; the commit
  hook and PR checks stay warnings. See [`strangler-guard`](strangler-guard.md).
- **Fourth merge-queue block: the paper preflight** (owner card 2026-12-13,
  *"A: PR check, blocks new breakage"*; issue #14147). A PR touching `folio/`,
  `references.bib` or the paper build scripts runs `Paper preflight`
  (`.github/workflows/paper-preflight.yml`: `scripts/paper-preflight.sh --base
  <PR base>`, a few minutes, no TeX). Red means the PR itself adds a
  `\ref`/`\hyperref` target with no `\label`, or the LaTeX build stops:
  **do not merge**; send it back with the listed keys. Bibliography findings
  (`references.bib` drift, a `\cite` key with no entry, library-record
  completeness) are QA warnings only and never block a merge or a site/PDF
  publish (owner, 2026-12-19 01:59Z: *"Biblio is not supposed to be merge
  gate. Only qa"*).
  What main already has is printed as carried and never blocks. No run (the PR
  touches none of those paths) is a pass. When Actions cannot run, the steward
  runs the script by hand. It is not a GitHub required status check.
- **Everything else runs after the merge, on `main`:** the Lean sweep,
  `scripts/precision-gates.sh`, `scripts/check-sidecars.sh`,
  `scripts/lint-gates.sh` (every language's linter, see below), producer re-runs,
  and the site + QA publish (`site-publish.yml` on push to main;
  `scripts/publish-main-local.sh --deploy` when Actions cannot run). A
  post-merge failure becomes a bean and a follow-up PR, never a revert by
  default.
- **No other GitHub Actions merge gating on qou:** no `harness-pr-checks.yml`,
  no Actions merge-guard callers, no required status checks. The one PR
  workflow the steward reads is `Paper preflight` (above).
- **A failed or stale publish opens an issue by itself:** `publish-health.yml`
  opens "Publish failing on main: <workflow>" (label `publish-alert`) when Paper
  PDF or Site publish fails on main, and "Live site lags main" when the site or
  the default PDF is more than 6 h behind. The merge steward treats an open
  `publish-alert` issue as its next post-merge job.
- **This supersedes** the Phase 1b / Phase 4 "verification gate" in §Branch +
  PR workflow rule 10 and in `prepare-merge-auto`, wherever they make the
  listed checks pre-merge. Those checks still run; they run after.
- **KG node:** [`req:agent-workflow`](https://github.com/litlfred/cat-harness/blob/main/skills/requirements/agent-workflow.json) `#never-self-merge`.

### Merge-Steward Queue Discovery & Fast-Lane Finisher Hardening (`2026-12-16` — STRICT)

1. **Paginated `READY_FOR_REVIEW_EVENT` sweep for owner-clicked Ready PRs (`first: 40`, omit `statusCheckRollup`):**
   Label-only queue queries (`merge:watch --queue`, which filters on `ready-to-merge` / `needs-repin`) miss PRs where the owner (`litlfred`) clicked **Ready for review** directly in the GitHub UI without adding `ready-to-merge`. On every merge-steward sweep (on local/steward hosts with GraphQL access), paginate open non-draft PRs in pages of **`first: 40`** (NEVER `first: 100` and **NEVER request `statusCheckRollup`**, which triggers GitHub GraphQL `HTTP 502` timeouts on large PR queues) and inspect `timelineItems(last: 5, itemTypes: [READY_FOR_REVIEW_EVENT])`:
   ```graphql
   query($cursor: String) {
     repository(owner: "litlfred", name: "qou") {
       pullRequests(states: OPEN, first: 40, after: $cursor, orderBy: {field: UPDATED_AT, direction: DESC}) {
         pageInfo { hasNextPage endCursor }
         nodes {
           number isDraft headRefOid headRefName
           labels(first: 10) { nodes { name } }
           timelineItems(last: 5, itemTypes: [READY_FOR_REVIEW_EVENT]) {
             nodes { ... on ReadyForReviewEvent { createdAt actor { login } } }
           }
         }
       }
     }
   }
   ```
   (In cloud sessions where GraphQL is `403`-blocked per rule 8a below, query REST `GET /repos/litlfred/qou/pulls?state=open&sort=updated&direction=desc&per_page=40` and check `GET /repos/litlfred/qou/issues/<n>/timeline` for `event == "ready_for_review"`.) Any non-draft PR with a `ReadyForReviewEvent` by `litlfred` (`ready_for_review@litlfred`) and no `needs-merge-human` hold enters the steward's verification & promotion lane even if `ready-to-merge` was not yet applied.

2. **Fast-lane independent finisher check (`#never-self-merge`) for owner-approved net-new Stage-`T2` math PR batches:**
   When the owner approves a batch of sibling math Draft PRs that touch **only net-new files** (`0` modified existing files or baselines), an independent finisher / merge-steward lane (distinct from the PR's authoring session, preserving Check 2 `#never-self-merge`) can verify each PR in seconds without extracting redundant `~587 MB` full-tree merge-base archives per PR:
   - Verify `git diff --name-status origin/main...HEAD` has **only `A` (Added) rows** (`0` `M`/`D`/`R` rows on existing files, `ACCURACY.md`, or `*-baseline.json`, and `0` `qou-v0t8` contended audit witnesses);
   - Verify each added Stage-`T2` `.lean` file compiles exit `0` under single-threaded `scripts/lean-direct-env.sh` (`LEAN_NUM_THREADS=1 nice -n 15 lean -j 1` into a `< 50 MB` `/tmp/lean-ovl-*` deleted immediately), passes `#print axioms` (`0` `sorryAx`, `0` custom axioms), and carries `0` Stage-`T2` strangler tokens (`Matrix`, `Module`, `Classical`/`classical`, `[Field`, `DivisionRing`, `field_simp`, `ℝ`/`ℂ`, `LinearOrderedCommRing`);
   - Verify each added `.witness.json` satisfies `allPassed == true`, `scriptCommitSha == git log -n 1 --format=%H -- <probe.py>` (`0` `SELF-stale`), explicit `q0Anchor`, and `selected == "none"` (`fitted_parameters == 0`);
   - Run `bash scripts/kg-update-check.sh --check` (`KG-UPDATE: PASS`) and one shared `strangler-ratchet-diff.py` pass on the combined batch train head before landing.

## 🟥 REBUILD THE SITE AFTER EVERY MERGE TO MAIN (owner directive 2026-11-23) — STRICT

Verbatim: *"agents should rebuild when merge to main if github actions not
enabled"*. Actions is dispatch-only here, so a merge does not rebuild the
site. The agent that merges runs `bash scripts/publish-main-local.sh --deploy`
on the merged `main` and reports in the merge report whether it pushed and
whether the Lean render (`lean/`) was rebuilt or skipped. Skill:
[`post-merge-rebuild`](post-merge-rebuild.md). The
dispatchable route is `build.yml`, which calls the platform's
`folio-staging.yml` with `build_command: bash scripts/build-site.sh`.

- **Coordinate intent with sibling branches on every new workplan (2026-05-19).** When opening a new branch or starting a substantive new tranche of work:
  - **List active sibling branches** via `mcp__github__list_pull_requests` (open PRs) + `mcp__github__list_branches` (active claude/* branches), filtered to recently-updated. *(Operational trap, `2026-12-30`: on 100+ open-PR queues, `gh pr list --state open --limit 100 --json ...,files` or `statusCheckRollup` triggers GitHub GraphQL `HTTP 502/504` gateway timeouts; query paginated REST `gh api 'repos/litlfred/qou/pulls?state=open&sort=updated&direction=desc&per_page=50&page=1'` + `pulls/<n>/files?per_page=100` or GraphQL `first: 40` omitting `statusCheckRollup`.)*
  - **Post a brief intent comment** on each PR whose scope overlaps your planned work (same chapter / same Python or Lean file / same domain). 1-3 sentences max — "Starting <theme> on <branch>; will touch <file>; flag conflicts to me." Don't post on every sibling — only the genuinely-overlapping ones, and don't make too much noise on the PR.
  - **When critical findings land in your branch** that a sibling is waiting on (e.g. you discover the upload branch should use force-with-lease, and another sibling is about to push to a similar branch), proactively comment on the sibling PR with the finding. Don't wait for them to step on the rake.
  - **During idle (per the 5-min idle trigger)**, also check sibling PRs for coordination updates / relevant commits. Use `mcp__github__pull_request_read get_comments` on the active siblings; new comments addressed to "all watchers" or referencing your branch's scope are actionable backlog.
  - **Measured research-overlap is PERMITTED (owner relaxation, 2026-07-18).** The "don't double-build" rule below is relaxed for **genuinely open research topics** — an unsolved math/physics question where the *outcome is unknown and multiple routes are viable* (e.g. the α_EM per-loop measure derivation, a Stokes-constant extraction, a Δ_λ closure, a c_k identification). A **different agent context may reach the solution by a different route**, so it is acceptable to work such a topic even when a sibling is already on it. This is **a small relax, not a licence to duplicate**:
    - **Only open-outcome research qualifies.** *Mechanical / settled* work — sweeps, sidecar/witness regeneration, refactors, wiring an already-derived result, doc-currency, migrations — has one right answer and **one owner**; do **not** overlap it. The test: is the answer *unknown* (research) or merely *not-yet-typed* (mechanical)? Only the former may overlap.
    - **Still post intent, and state your distinct angle.** Comment on the overlapping sibling PR naming the parallel attempt and *how your route differs* ("you're on the torsion-determinant route; I'm testing the Bloch-group lift") so the overlap is deliberate and visible, never accidental.
    - **Converge on landing.** When one route lands a result, the other re-scopes to *verify / extend / refute* it rather than re-deriving — and cites it. Two independent confirmations of an open result are valuable; two identical re-derivations are waste.
- **Structured branch names (2026-05-19).** All new branches follow the existing pattern:
      claude/<theme>-<utc-ymd>
  Theme is hyphenated, lowercase, ≤ 40 chars, descriptive of the work-tranche scope (e.g. `detangler-bib-followup-batch`, `i12-cluster-a-audit-regex-unique-decls`, `upload-bib-papers`). Date is the start day. Don't deviate from this pattern — it's what `coordinate.md` and the upload-branch idempotency rely on.
- **Combine related work into one branch / one PR. Minimize their creation.** Default to stacking commits on an existing in-flight branch when the new work shares a theme (detangler structural cleanup, watcher infrastructure, doc currency, etc.) with what's already there. Before creating a new branch, check whether the active branches host related scope — if yes, switch to that branch and add a commit there. Only spin a new branch when the work is genuinely unrelated (different domain) or when the existing branch is already large enough that adding more would hurt reviewer comprehension. Reviewers prefer one coherent 6-commit PR to six 1-commit PRs covering the same theme. Mirrors `.claude/skills/local/integration-watcher.md` §0a item 1 and item 3 ("cluster aggressively", "group a lot").
- **Small-moderate fixes for related bugs ride on the active PR.** When working on PR X surfaces a bug in adjacent code (a sibling probe, an upstream stale witness, a producer-vs-manifest mismatch, an invalid Hecke representation in a related script, etc.), default to fixing it inline on PR X — do **not** spawn a new branch / PR Y unless the fix is large or in a clearly unrelated domain. The reviewer is already loaded on the area; an extra 1-3 commit fix is far cheaper to review than a separate PR that re-establishes the context. State the bug + chosen scope in the PR description or a top comment so the reviewer sees the rationale; file the lower-priority leftover (e.g. "centralise the Hoefsmit utility module") as a follow-up. This rule complements "combine related work into one branch" above, applying it specifically to bugs surfaced mid-review.
## Branch + PR workflow (STRICT — supersedes default "no auto-PR" guidance for this repo)

**Ask before any math PR (owner card, 2026-12-07 18:47Z, *"Ask before any math PR"*).**
A math PR is one that changes paper content (`folio/`), Lean, or a computed or
scored result. Before opening one, post a decision card offering the PR (what it
adds, what moves), and open it only on the owner's tap. This replaces the
2026-12-03 rule that every new result opens a PR without asking. Branches,
commits and pushes stay pre-authorised, and a PR that changes only process,
tooling or docs (skills, scripts, ledgers, audits) still opens without asking.

**Always create a branch and open a PR at the start of every work
tranche.** Don't accumulate uncommitted work on `main` or on a stale
branch — push intent visibility to the PR layer from the first
commit. The PR is the durable artifact; the chat session is
ephemeral.

> **Supersession note.** Default agent system prompts often include
> *"Do NOT create a pull request unless the user explicitly asks for
> one."* That guidance is **overridden for this repo** by the rules
> below. The author has explicitly directed (multiple sessions,
> 2026-05-20+) that ALWAYS-PR is the working norm. Agents should
> create a branch + PR for every substantive work tranche without
> waiting for explicit "open a PR" wording — the standing
> authorization is in this section.

### Rules

0. **Commit early, commit often, push to GitHub (standing guidance,
   2026-07-27).** Every meaningful unit of work — a probe result, a
   Lean lemma, a coordination doc, a bean update — gets its own
   commit and push. Do NOT accumulate uncommitted work. The GitHub
   history is the durable record; the chat is ephemeral. If the
   session crashes, the commits survive. This applies to all agents.

1. **Start every work tranche on a fresh branch.** Naming convention:
   `claude/<theme>-<utc-ymd>` (per the existing user-accessibility
   section). The theme is the WORK, not the request — e.g.
   `claude/laurent-q-trace-optimization-2026-05-20`, not
   `claude/respond-to-user-2026-05-20`.

2. **Open the PR FIRST — ASAP; for a math PR, after the owner's tap (box above).** The PR
   is the very first action after the first commit — before any
   further work. Create the branch, make the first commit (even a
   stub), open the PR immediately. Then continue working. The PR body
   is a living document; update it as work progresses. **Never
   accumulate multiple commits before opening the PR** — the PR is
   the visibility artifact, not the code.

   **Every PR body links its project thread** (owner card 2026-12-29). Keep the
   attribution line your session was given, with its `?thread=cmsg_…` link, and do
   not reword it into plain text. A session outside the QOU project writes
   `<!-- no-project-thread -->` instead. On 2026-12-27, 16 of the 31 newest PRs had
   neither. `scripts/pr-thread-link-check.py <n>` (or `--open`) warns on a PR that
   has neither; the merge steward runs it before handing a PR to merge. It never
   blocks a merge. The rule is the `origin` field of the cat-harness change-set
   contract (requirement `pr-names-origin-thread`, skill `pr-description`).

   **For a non-math PR, do NOT ask "want me to open the PR?".**
   Branch + PR creation for process, tooling and docs carries a standing
   authorization (supersession note above), so just do it. A math PR is
   offered on a decision card first (owner card 2026-12-07).
   The branch, the commits, the push, and the PR are **all
   pre-authorized** — the only git action that ever requires explicit
   user permission is the **merge** (rule 7). If you catch yourself
   about to ask whether to open a PR, open it instead and move on.
   (Added 2026-05-29 after an agent asked "want me to open the PR?"
   despite the standing authorization — the question wastes a
   round-trip for a physically-disabled author, see User
   accessibility.)

3. **Commit early, commit often — microcommit.** Each logically
   distinct change gets its own commit. Prefer many small commits
   over few large ones. A single file rename, a single block move,
   a single bug fix — each is its own commit. Push after each
   commit (or every 2-3 if moving fast). Examples of good
   commit granularity:

   - "scaffold module X" (skeleton + types)
   - "implement X.foo() — basic case"
   - "implement X.foo() — case B (braid relation)"
   - "implement X.foo() — cache for cycle-equivalent words"
   - "tests: cross-check X.foo() vs reference at 50-dps"
   - "address Gemini review (5 comments)"
   - "bench results doc — empirical numbers"

   Bad granularity: one giant "implement X" commit that mixes
   scaffold + implementation + tests + review fixes.

4. **Small structured commits beat one big commit.** Reasons:

   - **Cherry-picking.** If a sibling PR needs ONE of your changes
     (e.g. the cache-key fix but not the algorithm port), small
     commits make cherry-pick trivial. Big commits force "all or
     nothing".
   - **Review attention.** Gemini + Copilot review LANDED commits;
     a 10-line commit gets a focused review, a 500-line commit
     gets a glancing one.
   - **Bisection.** When a regression lands, `git bisect` walks
     commit-by-commit. Granularity = debug speed.
   - **Rollback.** Reverting one commit is safer than reverting a
     batch.

5. **Commit messages: terse-but-complete.** First line is the
   verb + object ("scaffold module X"); body explains why if
   non-obvious. Match the existing commit-message style in this
   repo (see recent merges to `main` for examples).

6. **Push frequently.** After each commit (or every 2-3 if you're
   moving fast): `git push -u origin <branch>`. This is what makes
   the PR + CI visible to siblings.

7. **ALWAYS `/prepare-merge` before merging.** Never call
   `mcp__github__merge_pull_request` directly — always run the
   `/prepare-merge` skill first (rebase, integrate, one-voice
   review, Lean check; Copilot review is **no longer required**,
   owner ruling 2026-11-22: audit checks replace it). Only
   merge after `/prepare-merge` completes AND the author gives
   **explicit** merge permission. Interpret that permission
   **strictly**: "looks good" is NOT merge permission; "merge it"
   or "ship it" IS. When in doubt, ask.

8. **Default merge method: "Rebase and merge".** When a PR is
   ready and the user authorizes the merge, use
   `mcp__github__merge_pull_request` with `merge_method: "rebase"`
   (equivalently the "Rebase and merge" button in the GitHub UI).
   This applies the branch's structured commits to `main` as a
   linear sequence — no merge commit, no squash. Rationale:

   - **Preserves the per-cluster commits** that rule 4 above
     mandates. A 6-commit PR addressing 3 review passes stays as
     6 cherry-pickable commits on `main`; squash would collapse
     them.
   - **Bisection stays meaningful.** Each commit is a coherent
     unit; `git bisect` lands on the actual offending change.
   - **No empty merge-commit noise** on `main`. The branch
     terminates cleanly; future readers see the work, not the
     branch ceremony.

   Exceptions:
   - **Merge commit when the rebase is refused** (owner card
     2026-11-29, *"Land them with merge commits"*). GitHub refuses
     rebase-merge once `main` has been merged into the branch; then
     use `merge_method: "merge"`. Never force-push a linear rebase
     onto another session's branch to avoid this. A merge commit is
     also fine for a sub-merge of already-merged sibling branches.
   - **Squash: never.** The swarm merge grants (2026-11-30 onward,
     latest 2026-12-07) say "never squash"; no per-PR exception
     remains. A noisy branch is cleaned by its own author before it
     is handed over, not squashed at merge.

   Agents do not ask "which merge method?": rebase-merge, a merge
   commit when the rebase is refused, never squash.

   **Supersedes older guidance.** This rule overrides any
   conflicting merge-method recommendation that appears in
   `.claude/skills/local/*.md` skill documents. Where a skill
   (e.g. `integration-backlog.md`) historically suggested
   `merge_method: "merge"` or `"squash"` as a default: merge applies
   only as the exception above, and squash never.
   Skill authors updating skill docs should refer to this rule
   rather than restating the policy in their own words.

8b. **Generated indices are regenerated, never merged by hand.** The Annex F
   indices are written on main by `.github/workflows/notation-index-sync.yml`
   (owner, 2027-01-01: "Regenerate on main after merge"). A PR does not commit
   `bun scripts/gen-volume-indices.ts` output: not the Lean column of
   `folio/meqou-annexes/notation/definition-index.md`, not `volume-index-*.md`,
   not `notation-sources.md`. It edits `definition-index.md` ROWS only when it
   adds, removes or relabels a block. On a conflict in these files, take
   main's copy of `volume-index-*.md` and `notation-sources.md`; for
   `definition-index.md` take main's copy and re-apply only the PR's own row
   additions, removals and relabels (the script rewrites only the Lean column,
   so it cannot restore a PR's rows). The same holds for every other generated file
   (block `.jsonld` nodes: [`kg-update`](kg-update.md); ACCURACY.md:
   [`accuracy-scorecard`](accuracy-scorecard.md); `references.bib`: keep both
   sides in `folio/references/` and in ORDER in `folio/schema/references.ts`,
   then `bun run scripts/check-references-bib.ts --write`). Keeping both sides
   of `references.bib` by hand drops the closing brace between them, which
   broke the bibliography three times on 2026-12-22.

8a. **Draft → ready: ONE REST CALL, and READ THE STATUS CODE — a 403
   never clears, a 503 does. Never close-and-reopen a PR to get past
   it** (owner ruling, 2026-09-05; diagnosis corrected 2026-09-13,
   remedy measured 2026-09-14). Use

       POST /repos/{owner}/{repo}/pulls/{n}/ccr/ready_for_review

   It returns `200 {"draft": false}`. **On a `503` from that route, retry
   spaced — it is a transient CCR-family outage and it does clear; measured
   windows of ≥ 15 min. On the `403` from GraphQL, never retry — that one
   is a hard block. The status code is the discriminator; see the box.**
   `mcp__github__update_pull_request` with `draft: false` fails — often for
   hours — with

       Failed to find pull request: API rate limit already exceeded
       for user ID 662242

   while every REST path (title, body, state, create, merge, and all
   reads) keeps working.

   > **🛑 THIS RULE PREVIOUSLY SAID "SPACED RETRY ONLY", AND THAT
   > ADVICE COULD NEVER SUCCEED (corrected 2026-09-13).** It attributed
   > the failure to a rate-limited **node-ID lookup**. Measured twice,
   > independently: GraphQL is **403-BLOCKED session-wide from Claude
   > Code**, not rate-limited, so there is no limiter draining and no
   > wait to sit out. #7241 got the 403 while *supplying* the node_id
   > from a prior REST read — the lookup skipped entirely — and a
   > read-only `query { viewer { login } }`, which does no lookup at
   > all, returns the same 403. The body says so in words:
   >
   > > *"GitHub GraphQL is not available from Claude Code sessions; use
   > > the REST API. For review threads, auto-merge, and
   > > draft/ready-for-review use the CCR routes on api.github.com"*
   >
   > **🛑 THE CCR ROUTE GOES DOWN IN WINDOWS, AND A 503 IS NOT A 403 —
   > measured end-to-end on #7350, 2026-09-14.** This passage has been
   > corrected three times in two days and the final shape is the useful
   > one, so read the table rather than any one sentence:
   >
   > | time | `ccr/ready_for_review` | plain REST | GraphQL |
   > |---|---|---|---|
   > | #7230, 09-12 | **200** first try | — | — |
   > | #7350, 06:30–06:45 | **503** × 6 over ~15 min | **200** | **403** |
   > | #7350, 07:40 | **200**, flip succeeded | **200** | **403** |
   >
   > The middle row was briefly written up here as *"not dependable"* and
   > *"sustained unavailability"*. **Both overstated it**: the route came
   > back within the hour and the flip went through on the seventh attempt.
   > What is true is narrower and more useful — the **CCR family** has
   > outage windows of at least fifteen minutes during which **ordinary
   > REST answers normally**, so a 503 there says nothing about the rest of
   > the API.
   >
   > **So the two failure modes take OPPOSITE responses, and the original
   > rule paired them the wrong way round:**
   >
   > - **`403` from GraphQL — never retry.** A hard session-wide block. It
   >   was measured at every point above, an hour apart, including on a
   >   query doing no node-ID lookup at all. Nothing drains; §8a's old
   >   *"retry until it lands"* could never succeed.
   > - **`503` from a CCR route — retry, spaced.** A transient outage that
   >   clears. This is where spaced retry actually belongs.
   >
   > **Still worth doing anyway: open the PR non-draft in the first place**
   > where the work is already verified. `create_pull_request` takes `draft`
   > as a plain REST field and never touches either transport, so it cannot
   > be caught by a window at all. And if you are holding a draft while the
   > window is open, wait it out and say so; do **not** close-and-reopen,
   > which remains forbidden.
   >
   > **`PATCH` is independently confirmed as a silent no-op.** Measured here
   > with correct headers: `PATCH /pulls/7350 {"draft": false}` → **`200`**,
   > and the authoritative re-read still says `draft: true`. (A first
   > attempt returned `415` for want of `Content-Type: application/json` —
   > a 415 is *your* bug, not evidence about the field.)
   >
   > That single fact explains what four prior sessions could not: the
   > measured "windows" were ~2 h, ~4 h, ~4 h and ~10 h and never
   > agreed, because nothing was draining. **An agent following the old
   > wording waits forever**, and at least one armed a `send_later`
   > check-in to do exactly that.
   >
   > **The 403 body names four more routes, and had been discarded
   > unread across at least five sessions:**
   >
   >     GET  /repos/{owner}/{repo}/pulls/{n}/ccr/review_threads
   >     POST /repos/{owner}/{repo}/pulls/{n}/ccr/comments/{id}/resolve   (or /unresolve)
   >     PUT  /repos/{owner}/{repo}/pulls/{n}/ccr/auto_merge              (or DELETE)
   >     POST /repos/{owner}/{repo}/pulls/{n}/ccr/ready_for_review
   >     POST /repos/{owner}/{repo}/pulls/{n}/ccr/convert_to_draft
   >
   > `ccr/review_threads` is worth as much as the draft flip: "review
   > threads are GraphQL, therefore unreadable" has a direct REST answer
   > too. **Read the body of a 403 before believing its status line.**
   >
   > Also measured: `PATCH /pulls/{n}` with `{"draft": false}` returns
   > **200 and the re-read still says `draft: true`** — REST accepts the
   > field and silently discards it. So a 200 there is not evidence
   > either. Recorded in `.claude/agent-memory/merge-coordinator/`
   > (PR #7241, merged 2026-09-13).

   **Do NOT close the draft and create a replacement PR for the same
   head.** It works, which is exactly why it keeps getting
   reinvented: this session did it three times (#6526 → #6579,
   #6649 → #6674, #6723 → #6753) before the owner ruled against it.
   What it costs is not the API call but the record — the review
   threads, the Copilot request, the comment history and the PR
   number in every commit message, bean and coordination ledger that
   already cites it all stay on the abandoned PR, and a reader who
   follows that number lands on something marked "closed without
   merging" when the work in fact merged. The agent-harness PR rules
   independently forbid close-and-reopen; this ruling extends that to
   the undraft case, which those rules do not name.

   **Two measured traps, which survive the correction above.**

   - **The error is not evidence the call did nothing.** A sibling
     session measured (2026-09-05) that `update_pull_request` calls
     which set `title` / `body` *alongside* `draft: false` returned
     that same rate-limit error and **the title and body writes
     landed anyway** — only the draft flip was dropped. Always
     confirm with `pull_request_read` before re-sending a mutation,
     or you will write it twice.
   - **Send the flip ALONE, then re-READ.** Bundling other fields
     makes the partial-success case above harder to read. This applies
     to the `ccr/ready_for_review` route as much as to the old one.

   **The fix that avoids the problem entirely: open the PR non-draft
   in the first place** where the work is already verified.
   `create_pull_request` takes `draft` as a plain REST field, so
   `draft: false` at creation never touches the limiter. Rule 2 of
   this section asks for the PR immediately, at the first commit,
   which is usually before verification — so a draft is still the
   right default for a tranche that is about to grow. It is the wrong
   default for a PR you are opening at the end of the work.

9. **Never delete closed/merged feature branches** (owner
   directive, 2026-06-12). Do not run `git push origin --delete
   <branch>`, do not enable auto-delete-on-merge, and do not offer
   branch deletion as a "cleanup" option in end-of-session menus.
   Closed branches are part of the historical record: PR head SHAs
   stay resolvable, session links and coordination-ledger
   references stay live, and `lake-cache/*` orphan branches are
   load-bearing infrastructure. This applies to every `claude/*`
   work branch after its PR is merged or closed.

10. **NEVER merge to main without running the full
    `/prepare-merge` pipeline** (owner directive, 2026-07-29).
    Every merge to `main` — no matter how small ("just one file",
    "just a policy change", "just a docstring fix") — MUST go
    through the `/prepare-merge-auto` skill
    (`.claude/skills/local/prepare-merge-auto.md`). This means:

    - **Phase 0:** sibling coordination (notify overlapping PRs)
    - **Phase 1:** rebase onto main, build, push
    - **Phase 1b:** run the audit checks (lean-direct, `scripts/precision-gates.sh`,
      `scripts/check-sidecars.sh`, run-validate, producer re-runs). **Copilot review is
      no longer required** (owner ruling 2026-11-22, verbatim: *"co-pilot review is no
      longer required. We are using audit checks."*); do not request or wait for it.
    - **Phase 2:** resolve review comments
    - **Phase 3:** escalate to user if blocked
    - **Phase 4:** merge only after reviews resolved + the
      **verification gate** below is satisfied

    > **🛑 ALL THREE original gates are gone — do NOT block on any of
    > them (recorded 2026-08-07; Copilot row added later, heading
    > corrected 2026-08-28).** This heading read "Two of the three"
    > while the table beneath it and its own closing paragraph both say
    > three, so the line a skimming agent reads contradicted the body it
    > introduces. An agent following the older wording waits forever on
    > reviewers and a CI run that can never arrive:
    >
    > | Original gate | Actual state |
    > |---|---|
    > | CI green | **Unavailable.** Auto-triggers are disabled repo-wide — [`build.yml`](../../.github/workflows/build.yml) is `workflow_dispatch`-only ("CI auto-triggers disabled (owner directive 2026-06-30)": Actions billing). There is **no** `lean_ci.yml` in the tree. Feature branches routinely show **zero** workflow runs / zero check runs. |
    > | Gemini review | **Gone.** "The consumer version of Gemini Code Assist on GitHub has been sunset. All code review activity has officially ceased." (bot notice, PR #4514, 2026-08-01). |
    > | Copilot review | **🛑 CORRECTED 2026-08-30 — reviews DO arrive, and are RATIONED.** Measured first-hand on `qou#6122` (~3 min) and `folio-assistant#153` (~4 min), both from `copilot-pull-request-reviewer[bot]`, both with substantive findings — and on qou#6104/#6116, where the reviews landed minutes AFTER those PRs were merged on this row's old guidance, carrying six findings including a real correctness regression. **A quota exists**: five requests across two repos in ~30 min returned *"reached their quota limit"*, so do NOT re-request after every push. The mechanism for the historical zeros is UNSETTLED (three candidates weighed in [`docs/audits/2026-08-30-copilot-review-works-again.md`](../../docs/audits/2026-08-30-copilot-review-works-again.md), bean `qou-gwe9` **reopened**); note `get_check_runs` still returns `total_count: 0`, so that signal does not discriminate and must not be read as "no review is coming". Superseded text follows: Measured n=5 (bean `qou-gwe9`): requested explicitly via `request_copilot_review` on #5474, #5495, #5411, #5459, #5482 — **zero** reviews every time, and `get_check_runs` returns `total_count: 0` rather than a queued `copilot-pull-request-reviewer` run, so nothing is ever enqueued. Re-requesting after a force-push does not help; the cases span new Lean, a 20-file revert and a beans-only change, so it is not file-type-conditional. |
    >
    > **🛑 So the Phase-4 gate table now has ZERO live external gates, not
    > one.** All three original gates are gone. The agent's own verification
    > is not the last gate standing — it is the *only* gate. Act accordingly:
    > state the verification you actually ran. (The "do not wait on Copilot" that
> stood here is corrected above — reviews arrive, subject to quota.)
    > `prepare-merge-auto` Phase 1b still prescribes a 15-minute poll for a
    > check run that is never created; that wait can only expire, so skip it
    > and record why (citing `qou-gwe9`) rather than burning the window.
    >
    > **Phase-4 verification gate (replaces "CI green").** Because CI
    > is unavailable, the agent's own verification *is* the gate — this
    > is the merge-time application of §"QA is agent-owned; CI is a
    > backup". Before merging, state the evidence explicitly in the PR:
    >
    > - **Lean changed** → `lean`-direct **exit 0** on every changed
    >   file, built against its **real import cone** (not a stubbed
    >   harness), plus `#print axioms` on the new declarations showing
    >   no `sorryAx`. Note that a **library** file under
    >   `content/<paper>/lean/QOU/**` has no `.qa.json` sidecar and is
    >   **not** covered by `lean-content-siblings.yml` (which gates
    >   content-block siblings only) — nothing but the agent checks it.
    > - **Content blocks changed** → [`scripts/check-sidecars.sh`](../../scripts/check-sidecars.sh)
    >   clean + `qa-sweep` on the touched criteria; math-bearing `.md`
    >   also needs the render-QA gate. **Its knowledge-graph step is
    >   BLOCKING** (owner, 2026-11-25, after the photon PRs left 11 block
    >   nodes stale): it runs `scripts/gen-block-jsonld.sh --check --paper
    >   <paper>` for every paper the branch touches and exits 1 on a stale
    >   or missing `<block>.jsonld`. Regenerate with
    >   `scripts/gen-block-jsonld.sh --paper <paper>`. The wrapper refuses
    >   (exit 3) on the light platform, which would rewrite every node; the
    >   session-start hook now replays `index.lock.json` so the root mounts
    >   are there.
    > - **Compute changed** → the producer re-run + witness refreshed.
    >
    > Do **not** write "CI green" in a PR or merge rationale unless a
    > run actually exists — say which verification you ran instead.
    > If a workflow *is* wanted for a specific PR, it must be kicked
    > manually (`workflow_dispatch`).

    **No shortcuts.** Do NOT `gh pr merge` immediately after
    creating a PR. Do NOT skip reviews because "the change is
    trivial". Do NOT merge on an *unverified* branch — the pipeline
    exists to catch mistakes that the author's own session missed,
    and with CI down the verification gate above is the only thing
    standing in for it, so skipping it defeats the purpose entirely.

    The only exception is if the user explicitly says "merge now,
    skip reviews" on the specific PR.

### Exception: batch audit-job runs

When an integration-watcher (`compute-integration-watcher`,
`canonical-watcher`, `proof-integration-watcher`,
`detangler-integration-watcher`, `one-voice-integration-watcher`)
runs a **mechanical sweep** across many blocks / scripts /
witnesses, a single bulk commit ("regenerate N sidecars after
checker fix") is acceptable and preferred:

- The mechanical change is uniform; granular commits would just
  fragment the same fix.
- Cherry-pick is rarely useful for sweep results (you want all or
  none).
- The audit-doc + the bulk commit together convey the intent.

If you find yourself making a single commit that's > 50 files OR
> 1000 lines and the change is NOT a mechanical sweep, that's a
signal to break it up.

### Why this matters

The repository has had merge churn in the past where one branch
held weeks of uncommitted work; when it finally pushed, sibling
agents had stepped on the same files. Early-branch-and-PR makes
intent visible from minute 1.

PR-level visibility also activates the integration-watcher infra
(`.claude/skills/local/integration-watch.md`) and the
coordinate-skill sweep (§7-§8 of `coordinate.md`), so sibling
agents triage your work automatically.

## 🟥 CONTRIBUTION POLICY AND ATTRIBUTION (owner directive 2026-11-23) — STRICT

The repository is being prepared for public release. The policy is in
[`CONTRIBUTING.md`](../../CONTRIBUTING.md) §"Contribution policy"; agents enforce it
and must not weaken it.

- **Issues need evidence.** From anyone other than the owner (`litlfred`), an
  issue must carry a Lean counterexample, a failing Python test, or a pinpoint
  citation (theorem/equation number and page). Otherwise it is closed
  (`issue-policy.yml` does this automatically). Do not open evidence-free
  issues on behalf of others, and do not reopen one the check closed.
- **A non-owner's merged PR earns authorship.** When an agent merges (or
  prepares the merge of) a PR whose author is not `litlfred`, it must, in the
  same PR or an immediate follow-up: add the contributor to
  `paperIdentity.authors` in
  [`folio/meqou-foundations/identity.ts`](../../folio/meqou-foundations/identity.ts)
  and a row to [`CONTRIBUTORS.md`](../../CONTRIBUTORS.md) naming the PR. Ask the
  contributor how they want to be named; default to their GitHub login.
- **Agent attribution is not authorship.** Commits and PRs written by agents
  carry their `Co-Authored-By` / session trailers as now; an agent is never
  added to the paper's author list. The authors' note records the use of
  language models.
- **License.** Everything in the repository is CC BY 4.0 ([`LICENSE`](../../LICENSE)).
  Do not add files under another license without asking the owner, and keep
  third-party code's own notice beside it.
- **KG validation** rules and tooling are documented in
  [litlfred/folio-assistant-core](https://github.com/litlfred/folio-assistant-core);
  point contributors there rather than restating its rules.
