---
thread: Fix the MathlibExt namespace regression
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMNLtgHqG2YbvZ1srnynDMVG
state: review_ready
updated: 2026-12-05T09:06Z
---
# Fix the MathlibExt namespace regression

## Goal and state
Drain every QOU.* namespace out of the MathlibExt layer, so that `python3 scripts/mathlibext-namespace-audit.py --check` passes with an empty baseline (docs/audits/mathlibext-namespace-baseline.json, drain-only, never `--write`). Earlier merged PRs took the count from 321 to 84. The 8-PR stack below takes it from 84 to 0. All the work is done and every PR is queued with the merge thread, in order, behind the physics-gap batch. Nothing is left to derive; this is a pure rename and refactor, with no statement changes and no sorry.

## Open PRs and branches (merge in this order)
- qou#11650 Archimedean leaves (84→74)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-shared-2026-12-04 && git pull
- qou#11657 Common + 5 families (74→65)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-families-2026-12-05 && git pull
- qou#11666 Coproduct/QPochhammer/FiveTwo/FormalGroups (65→57)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-families2-2026-12-05 && git pull
- qou#11680 11 per-file leaves (57→46)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-families3-2026-12-05 && git pull
- qou#11691 bare QOU.Mathlib + QBessel (46→38)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-mathlib-2026-12-05 && git pull
- qou#11698 KZHolonomy (38→32)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-kz-2026-12-05 && git pull
- qou#11705 Schensted + QStep (32→18)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-schensted-2026-12-05 && git pull
- qou#11742 QOU.CentralExtension → CentralExtension + block-file opens (18→0), head 061edf9
  reset; cd ~/space_cats/qou && git fetch && git switch claude/strangle-mathlibext-centralext-2026-12-05 && git pull

## Next step
Watch the stack land. On a conflict, merge origin/main into the head; no rebase. After #11742 merges, confirm that `--check` passes with a 0 baseline, and then close out. The Čech/PL stack (#11546 → #11653, thread cmsg_01CLiYvjTLE97k3bqmy2GDQMKRCdC2HtEb9tQrNik9DVi1) must also rename QOU.CentralExtension → CentralExtension in QOU/Core/Cech/*. That thread said it will do this after #11742 lands.

## Waiting on Carl (cards and taps)
- None open. Doing #11742 before the Čech stack: Carl's "Go", msg cmsg_01CLiYvjTLE97k3bqmy2GDQMLg3BiogJzShSeuVPwZqyrr.

## Beans
- None of this thread's own. The ratchet script and baseline track the work.

## Notes for the next session
- Memory note: /channel_private/mathlibext-namespace-drain.md (recipe + traps).
- Recipe: a namespace owned only by MathlibExt files gets a per-file leaf. A namespace shared with extenders needs a whole-namespace rename across every declarer, which keeps dot notation working.
- Renames must also cover the content-block sibling .lean files in folio/<chapter>/*.lean (lib QOUBlocks).
- Inside QOU.*, write `open _root_.X`. If you see "unknown namespace _root_.QOU.<parent>", drop that open.
- Red Wenzl/CoCasimir builds were stale oleans; force-rebuild the closure before blaming main.
