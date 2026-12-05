---
thread: Land the platform chain (stalled-swarm takeover, Brief D)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMV2ygVLx38YVan44jtfQAQ7
state: review_ready
updated: 2026-12-05T09:05Z
---
# Land the platform chain

## Goal and state
Land the platform chain: core, cat-harness, tools and sci, then repin folio-assistant (PR 3229) and qou. Carl's rule for 3229: "Fix the gates first, then merge". Every gate fix is merged: core 945–951 and 947, cat-harness 1473–1481, tools 2629–2635, sci 272–280. folio-assistant 3229 passes every check except 3 adversarial-review bun tests (shard 2/4). Those tests wait on another session's adversarial review, and agents may not write their own attestations. The merge thread holds 3229: folio-assistant is outside its cross-repo grant, and the PR is not fully green. The qou repin (11724) is queued on the merge train.

## Open PRs and branches
- folio-assistant#3229 repin to current platform mains. Head b536daa37c, standing consent. Waiting on the adversarial review and on someone allowed to merge it.
  reset; cd ~/space_cats/folio-assistant && git fetch && git switch claude/repin-cat-harness-1470 && git pull
- qou#11724 re-pins all six platform layers. Head cd83553373. At the head of the next merge train.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/repin-platform-1205 && git pull

## Next step
Once 11724 merges, nothing is left here except 3229. When the adversarial review lands, re-run 3229's bun shard 2/4. If more platform PRs merge first, re-run `bun run cat mount:repin:standing` on 3229. After 3229 merges, rerun the failed jobs on sci 264/270. When sci 264 merges, move mathlib4's sci pin back to main (see memory mathlib4-site).

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMP9Wrw4XnKhDQbVcDQLcM5h "Keep fixing all of 3229's old test failures before it merges?" Still open. Work proceeded on the recommended option.
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM9DLQX64ybNsX5ffKtTMeTS "Tap to let me record your consent and repin qou now". TAPPED by Carl 08:41Z. Used for 11724.
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMKgw7LXmqGvoQiXagqTh68s "Repin qou again for tools 2635 and sci 280". TAPPED by Carl 09:02Z. Folded into 11724.
- Carl's own message cmsg_01CLiYvjTLE97k3bqmy2GDQMFPmuXf61LuM2TXQFG5MJdS (08:32Z): "Merge all green and ready. Repin as meeded".

## Beans
- None of this thread's own. The adversarial tests belong to another session's review of merge-conflict-patterns.

## Notes for the next session
- qou and mathlib4 have NO standing repin consent. Repin them with `bun run cat mount:remote --seed <layer>=litlfred/<repo>@<sha> --consent-by litlfred --consent-on <date> --evidence "..."`, then `bun run cat mount:remote` to rewrite the lock. The auto-mode classifier blocks this unless Carl tapped a card naming those versions; relayed messages don't count.
- folio-assistant has standing consent. Delete the mount dirs, run `bash .github/mount-from-lock.sh`, then `bun run cat mount:repin:standing`.
- Staging-build lesson: a Markdown source line that begins with `<tag>` opens an HTML block. Everything after it publishes as raw text (fixed in sci 279).
- Older backlog not started: abstract/TOC layout ("abstrac/TOC layour still not right"), smart-base stale pin (repo returns 403).
