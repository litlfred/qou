# Merge and CI timing: where the time goes (2026-12-05)

Measured from the GitHub Actions API on 2026-12-05 ~16:00Z, covering about the last 1.5 to 2 days of runs
(first run 2026-12-03 to 2026-12-04 depending on the repo, 325 to 472 non-skipped runs per platform repo).
Per job: queue = started_at minus created_at; run = completed_at minus started_at.
Scripts: scripts/ci-timing/job_timing_by_workflow.py and job_time_totals_by_conclusion.py (usage: python3 <script> <repo-name>, needs gh auth).
Not measured: branch protection / required checks (the API returned 403 for the session token; the owner must read those in repo settings).

## 1. Headline: runner queue is NOT the main cost

Median job queue is 2 to 3 seconds in every repo; p90 is 3 to 8 seconds for nearly every job.
Total queue time versus total run time over the window (hours of job time):

| repo | jobs with a run | run hours (success) | queue hours (success) | queue share |
|---|---|---|---|---|
| qou | 119 | 11.6 | 0.13 | about 1% |
| folio-assistant | 625 | 36.5 | 2.0 | about 5% |
| folio-assistant-core | 551 | 47.0 | 2.4 | about 5% |
| cat-harness | 663 | 42.0 | 1.0 | about 2% |
| cat-harness-tools | 669 | 22.8 | 2.0 | about 8% |
| folio-assistant-sci | 628 | 54.5 | (timestamp glitch in the data; per-job p90 is 5 to 9 s) | small |

Queue bursts exist and are bounded: a few jobs wait 100 to 310 s when many PRs push together
(cat-harness-tools "Push on main" CodeQL p90 about 200 s, core head shards 3 and 4 about 260 to 310 s, merge-guard trigger jobs up to 313 s).
One real outlier: folio-assistant "Writer records (bean fwtz)" waited 4154 s (69 min) in the queue, then was cancelled after running 9015 s.

## 2. Where the wall time actually is: run time of a few heavy jobs on the PR critical path

| repo | job | p50 | p90 | max |
|---|---|---|---|---|
| cat-harness | Prepare the main side | 20 s (cache hit) | 2674 s | 3031 s |
| cat-harness | Prepare the PR side (and typecheck) | 107 s | 2330 s | 3015 s |
| cat-harness | base tests and gates | 338 s | 1087 s | 1208 s |
| folio-assistant-core | base tests, shards 1 to 5 | 1152 to 1898 s | 2089 to 2999 s | up to 3718 s |
| folio-assistant-core | Prepare the main side | 0 (cache hit) | 2268 s | 2806 s |
| folio-assistant-core | head tests, shard 1 | 781 s | 906 s | 906 s |
| folio-assistant | Code-quality gates: Repository gates (workflows, skills, knowledge) | 488 s | 5058 s | 6967 s |
| folio-assistant | Code-quality gates: QA working copy | 1482 s | 1994 s | 2146 s |
| folio-assistant | Code-quality gates: skill-registration chain | 935 s | 1467 s | 1555 s |
| folio-assistant | Feature Staging stage job | 1757 s | 3435 s | 3459 s |
| folio-assistant | Docs site build-and-deploy | 4089 s | 4864 s | 4864 s |
| cat-harness-tools | bun test base 1/4 | 539 s | 693 s | 848 s |
| qou | Site publish (after merge) | 2682 s | 3123 s | 3557 s |
| qou | Paper PDF (after merge) | 433 s | 485 s | 558 s (failed 14 of 15) |

The pattern: every platform PR runs the tests twice (base = main side, head = PR side) and compares them for "no new failures".
The base side is skipped when main's answer is cached, but a cache miss costs 20 to 50 minutes of shards (core), 45 minutes (cat-harness prepare).
That miss happens whenever main has moved, which is every few minutes during a merge train.

## 3. Waste: failed and cancelled work

| repo | cancelled jobs | cancelled hours | failed jobs | failed hours |
|---|---|---|---|---|
| folio-assistant | 77 | 7.4 | 119 | 18.8 |
| cat-harness | 111 | 0.7 | 21 | 0.1 |
| cat-harness-tools | 99 | 1.0 | 3 | 0.0 |
| folio-assistant-core | 60 | 0.2 | 9 | 0.0 |
| folio-assistant-sci | 90 | 0.8 | 16 | 0.1 |
| qou | 5 | 0.2 | 24 | 2.9 |

* folio-assistant: "Code-quality gates" on push to main ran 14613 s (4 hours) and failed; Docs site push builds ran 7416 s.
  Code-quality gates also fail 13 of 22 times on the cheap "Repository gates (hard)" job, which means the expensive jobs run on a tree already known red.
* qou: Paper PDF failed 14 of 15 runs; Site publish failed 6 of 15. These run after merge, so they do not block merging, but they burn 8.5 h of runner time in the window.
* sci PR 257 (the stuck case): attempt 2 of "Harness PR checks" was created 15:42:23Z but its first job did not start until 15:58:38Z, a 16 minute gap that is a rerun/concurrency wait, not a runner queue.
  The PR was closed at 16:00:41Z and the run was then cancelled. PR 257 was closed unmerged, so it never needed a derive:publish result. I did not find a derive:publish job in the 2-day window; the name may belong to a job I should be pointed to.
* Merge guard jobs are cheap (21 s median) but 33 of 193 (cat-harness) and 18 of 145 (sci) were cancelled by a newer push; harmless.

## 4. qou itself

qou has no heavy PR gate: a recent merged PR head shows only a skipped "dispatch" check. qou PRs merge within minutes of becoming ready.
The slow parts on qou are the merge thread's own prep (rebuilds, repins, QA by hand) and the post-merge Site publish (45 min) and Paper PDF (8 min).
The PR 11904 case (95 min open to merge) was agent time, not CI time.

## 5. Design options

### Option A: Minimal required set, everything else a post-merge QA report (recommended)
Required to merge: the merge guard and the index.json / JSON-LD publish check, in every repo. All tests, gates, shards, the base-versus-head comparison, CodeQL, staging, docs run after merge on main as one "Post-merge QA of main" report.
folio-assistant already has that workflow ("Post-merge QA of main", currently failing within 25 s, so it needs a look before it can be trusted).
* Pros: removes 20 to 90 minutes from every PR in core, cat-harness, folio-assistant, sci. No more base-side recomputation per PR. Fits the owner's stated goal.
* Cons: a break lands on main before anyone sees it; needs a fast revert or repair path and an actionable report (exact item, where, evidence, how to clear).
* Commits to: the report becomes the quality signal, so it must be run (not just passed) and every message actionable.

### Option B: Agent-run merge prep, CI as backup
The merge thread (or the authoring agent) runs the checks locally in its own container before tapping merge, records the run (command, tree sha, result) in the PR as a verdict, and CI only verifies the verdict is present for the head sha. The repo already has a "Verdict reuse" job in folio-assistant; this extends that idea.
* Pros: uses the agent's own container instead of a shared runner pool; no waiting on shards.
* Cons: agent containers are slower per shard than 5 parallel runners for core (47 min of shard time); trust issue if a verdict can be forged; needs a signed or tree-hashed record.
* Commits to: agents run QA before merge, consistent with the existing "QA is agent-owned" rule.

### Option C: Keep gates, speed them up
Cache main's answer per tree (not per main sha), skip the head shards when the PR touches only docs, run the cheap "Repository gates (hard)" job first and cancel the rest on failure, shard core further.
* Pros: no change to what is required.
* Cons: keeps the 20 to 90 minute floor for any cache miss; the miss rate rises during merge trains.

Recommendation (my judgement): A as the target, with B as the merge-prep layer for risky PRs, and one immediate C-type fix: make the cheap "Repository gates (hard)" job a precondition of the heavy folio-assistant jobs, since 13 of 22 runs failed there while the 4-hour jobs ran anyway.
Default if the owner says nothing: nothing changes.

## 6. Open items before any change
* Branch protection and required checks cannot be read by the session token; the owner or an admin needs to list them (settings, branches) so the minimal set can be checked against what is required today.
* "derive:publish" in sci was not found in the window; point to the run if it is still stuck.
* The folio-assistant "Post-merge QA of main" workflow fails in 25 s; fixing it is a prerequisite of Option A there.
