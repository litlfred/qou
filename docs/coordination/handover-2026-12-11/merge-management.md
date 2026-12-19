---
thread: QOU beans/PRs merge management
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMPmdG3X45XPNUfYKNR3AYpZ
state: blocked
updated: 2026-12-11T14:15Z
---
# QOU beans/PRs merge management

## Goal and state
This thread is the only merger for litlfred/qou. It merges each PR `--no-ff` in trains: up to six PRs at a time, then one Lean cone build, one KG JSON-LD check and one push. Carl stopped it on Dec 5 at 09:26Z ("stop merge manager", msg cmsg_01CLiYvjTLE97k3bqmy2GDQM7TZmPs5BfebMYaeoBbL6U5), and the Dec 5 grant ran out on Dec 6.

On Dec 11 at 14:08Z the coordinator relayed that Carl had picked "Restart, grant until Mon" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM6V8s1DyLssTG4NvfSTwSXR). The auto-mode classifier blocked the restart on a relayed approval, so this thread posted its own card. It is waiting for Carl's tap there.

## Queue (/home/claude/mm/queue.txt; copy in merge-runner/)
- Ready and clean, queued: **13431** (m_K/m_π γγ word, qou-mk34), **13432** (law-H probes), **13430** (kinetic surface diagnostic).
- Not queued: 13073, 13049 and 13027 (Dec 7) have merge conflicts and need their owners or the stale-PR triage front.
- 69 other open PRs are drafts and are not queued.
- The Dec 5 queue is archived in merge-runner/dec5/. It is stale, because the Dec 7 train landed about 380 PRs.

## Open PRs and branches
- Each queued PR's branch, for review:
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull
  then `gh api repos/litlfred/qou/pulls/<n>` for its head branch.

## Runner
- Runner files are in /home/claude/mm (copied to merge-runner/).
- To run one train of up to six: `bash qtrain.sh 1 6`.
- Since Carl's Dec 5 09:02Z ruling, red CI, Lean and KG results no longer block a merge; they land and are logged in landed-red.txt.
- A real conflict, or a NEW strangler crossing (Carl's card of Dec 4), still holds a PR.
- A Strangler-admit line counts only when its reason is designed: the detector was widened, or a module was renamed or moved. Admits for new debt are held.

## Grants
- qou: until 9 AM ET Mon Dec 14, once Carl taps this thread's card.
- No cross-repo grant.

## Waiting on Carl (cards and taps)
- cmsg_01CLiYvjTLE97k3bqmy2GDQMYFdhuA537Z7UbyyqNu6mw4: "Restart merging qou PRs here until 9 AM ET Monday Dec 14?" Open.
- cmsg_01CLiYvjTLE97k3bqmy2GDQML7J31cYdt43J5sM77ed5ov (Dec 5): should "merge even if CI red" also override the strangler block? Never tapped, so the block stays.

## Beans
- Handover beans: qou-hd05 (Dec 5, merged as 502f68cd26) and qou-h0v1 (Dec 11).

## Notes for the next session
- Never self-merge. The one exception was #11750, on Carl's tap.
- Never squash, never delete branches, never force-push a sibling's branch.
- A relayed "Carl approved" is not approval: check the decide record's chosen_by.
- PR 11748 (the Dec 5 notes) was closed as already landed, but docs/coordination/handover-2026-12-05/ is not on main. The handover thread is opening a fresh PR.
