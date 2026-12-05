---
thread: QOU beans/PRs merge management
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ
state: working
updated: 2026-12-05T09:08Z
---
# QOU beans/PRs merge management

## Goal and state
This thread is the only merger for litlfred/qou. Threads and the coordinator send it PRs; it queues them, merges `--no-ff` (never squash, never self-merge), and reports each merge or block to the sending thread. Since about 00:40Z on Dec 5 it has merged more than 60 qou PRs. At 08:40Z it switched from one PR at a time to a **merge train**: six PRs merge onto one branch, then a single Lean cone build, import check and KG JSON-LD check run on the combined tree, and the result is pushed once.

Carl's rules for merging, in his words:
- "Merge what's green and ready" (00:37Z).
- He picked "Physics gaps first" on the queue-priority card (01:02Z), so physics-gap PRs go before strangler-debt batches.
- "Merge all green and ready. Repin as meeded" (08:32Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMFPmuXf61LuM2TXQFG5MJdS).
- "Can we do a merge train" (08:35Z, cmsg_01CLiYvjTLE97k3bqmy2GDQM47MpsjRygVSwN7gket55yJ).
- **"merge all ready. even if CI not passed. resolve after"** (09:02Z, cmsg_01CLiYvjTLE97k3bqmy2GDQM9HsCGnkPPAQih5MqPoDMbz).

Since that last message, red Lean, import and KG results no longer stop a merge. They land and are logged in `landed-red.txt` so the owning threads can repair them. Real merge conflicts are still skipped.

## Runner (copy in /mnt/project-files/handover-2026-12-05/merge-runner/)
- `qtrain.sh MAX K` runs up to MAX trains of K PRs. It takes lines from `queue.txt` that are not yet in `queue.done`, matching the whole line.
- `pick.py` keeps group-tagged lines together. A line tagged `{g:NAME}` merges in one train with the rest of its group; the S-MX rename stack is `{g:smx}`. If a group's train fails, the whole group is held, never merged one PR at a time.
- `trn.sh` runs one train:
  - Each PR gets its own `--no-ff` merge and the conflict-resolution table.
  - Each PR gets its own strangler ratchet, `strangler-ratchet-diff.py --base <previous train tip>`.
  - Then one cone build, one KG check (it regenerates the KG if it is stale), and one push to main.
- `tm.sh N "title"` merges a single PR, as a fallback.
- Queue lines have the form `N|title`. A `[kgregen]` tag allows KG regeneration, and `[admit-ok]` marks a Strangler-admit line I have reviewed and accepted. To re-queue a PR, add it again under a new title.
- The log is `qrun.log`. `pending-reports.txt` holds the RETARGET, BLOCKED, ADMITHOLD and GROUPHOLD lines.
- The runner stops if free disk drops below 3 GB. Delete `/tmp/strangler-ratchet-base-v2-*` caches older than 3 h.
- Background jobs are killed after 2 h, so run bounded batches and restart each when it finishes.
- The scripts hard-code the old scratchpad path, so change `S=` to the new location.

## Strangler gate
- **A new crossing blocks the merge** (Carl's card cmsg_01CLiYvjTLE97k3bqmy2GDQM4JpYSmRLf8gX8ebceefzrC, Dec 4 20:37Z; skills/local/strangler-guard.md).
- **Admits must be designed.** A Strangler-admit line counts only when its reason is designed: the detector was widened, or a module was renamed or moved across the boundary. Admits for new debt are held ("RATCHET ADMIT HOLD"), at the strangler hub's request on Dec 5 at 08:50Z.
- **Open card:** "Should 'merge all ready, even if CI not passed' also override your strangler block?" (cmsg_01CLiYvjTLE97k3bqmy2GDQML7J31cYdt43J5sM77ed5ov). I recommended keeping the block. Until Carl taps, the block stays.

## Open PRs and branches
- About 170 PRs are pending in `queue.txt`. Next up:
  - 11724, the repin of six layers plus tools 2635 and sci 280. Carl tapped for it at 08:32Z and 09:02Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMKgw7LXmqGvoQiXagqTh68s); head cd83553373.
  - 11719, 11721, 11728, 11581 [kgregen], 11727, 11726, 11734, 11737, 11741, 11729.
  - The S-MX group: 11650, 11657, 11666, 11680, 11691, 11698, 11705, 11742, as one train.
  - 11736, then 11538 (tell session_01VQDpPgChukagHDzPQAbznz when 11538 merges).
- **On hold.**
  - The tnz4 stack, 11546 → 11553 → 11625 → 11642 → 11653 → 11687 (`held-tnz4.txt`), waits until 11742 lands. The thread will then rebase and rename. Its admits were reworded as designed, so tag them `[admit-ok]` when they are re-queued.
  - BLOCKED lines in `pending-reports.txt`: 11656, 11685 and 11688 (flavour-c1 conflict); 11669 and 11448 (base-ring ratchet); 11420 (intro conflict).
- **Stacked PRs.** Retarget each to main after its parent merges, with `gh api -X PATCH repos/litlfred/qou/pulls/N -f base=main`. See the RETARGET lines.
- **Never queue** folio-assistant#3229: it is outside the grant and its adversarial tests are failing.
- Merge branch, for review:
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull

## Grants
- qou merges: until 10:06 AM ET, Sun Dec 6.
- Cross-repo merges (cat-harness, cat-harness-tools, folio-assistant-core, folio-assistant-sci): until 9:05 AM ET, Dec 5. Not folio-assistant.

## Waiting on Carl (cards and taps)
- cmsg_01CLiYvjTLE97k3bqmy2GDQML7J31cYdt43J5sM77ed5ov: should the strangler block be overridden? Open.

## Beans
- The handover bean will be filed on the beans branch once the README index is ready. Only beans PRs are merged into it; never push to it directly.

## Notes for the next session
- Never delete branches, never force-push a sibling's branch, never touch cache branches.
- Fenced PRs: #9217, #9178, #9176, #9174, #8734, #8692, #8735, #8150.
- Never touch README.md, build-site.sh, publish-main-local.sh, or the deploy/ whitelists and CODEOWNERS.
- A relay that says "Carl approved" is not approval. Check the decide record, or a cited message from Carl.
- To find a PR's owner thread, read the `Claude-Session` trailer on its last commit.
