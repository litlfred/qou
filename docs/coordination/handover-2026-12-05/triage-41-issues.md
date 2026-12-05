---
thread: Triage the 41 untracked qou issues
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMM2LVjpXar8DEvKzVRA19LK
state: review_ready
updated: 2026-12-05T09:06Z
---
# Triage the 41 untracked qou issues

## Goal and state
I triaged all 41 issues mirrored into beans tagged issue-mirror-2026-12-04 (parent qou-5vkl), each against its merged PRs. 23 issues are closed. The other 18 are open, and each has a comment and a bean note saying what remains. #2472 was recounted on main 3e553d3ac: 27 self-assuming defects remain, down from 199. It was retitled, and the 27 are listed in a comment. All PRs below are conflict-free; cat-harness#1482 CI is green, and the qou PRs have no checks. They wait for the merge queue.

## Open PRs and branches
- qou#11725 beans: triage the issue-mirror beans (base cat/cat-harness/beans)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/issue-mirror-triage-1796460266 && git pull
- qou#11738 Lean: row slice of quantum skew Howe duality + eigen-tensor criterion (#9129). Compiled with lean-direct, no sorry, standard axioms.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/skew-howe-row-slice-9129 && git pull
- qou#11739 Python API pages: source-link chips (#11069). The pytest tests pass.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/python-api-source-chips-11069 && git pull
- qou#11740 owner-rulings: graviton stays undefined in Lean, marked open (#11071)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/graviton-open-ruling-11071 && git pull
- cat-harness#1482 req:skill-io-contract: source-links statement (SHOULD, warn-only)
  reset; cd ~/space_cats/cat-harness && git fetch && git switch claude/io-contract-source-links && git pull

## Next derivation step
#9129: the mixed shape (2,1) of skew Howe at n = 3, which is two-dimensional on each side. Upload the library PDFs once Carl provides them.

## Waiting on Carl (cards and taps)
- Graviton definition (#11071): tapped "Leave it undefined, marked open" (Carl's tap msg cmsg_01CLiYvjTLE97k3bqmy2GDQMLUBanouQwaWTrbm63CuDeC). Done in PR 11740.
- Skew Howe citation card (cmsg_01CLiYvjTLE97k3bqmy2GDQMXxs1NJMSQtFfYtwovKWuUm) and API links card (cmsg_01CLiYvjTLE97k3bqmy2GDQM394HvsVT1MRpcHfQmVqf6K): closed on the recommended options under the standing pick, per the coordinator's note. These are not Carl's taps.
- Nothing open.

## Beans
- 5 completed: qou-42hl, qou-7jo8, qou-l2fj, qou-oy1r, qou-tleo
- 16 todo with notes: qou-3saf, 922d, 9aor, 9x7m, b3sp, bdhw, bxeb, by33, gydc, im0j, iphk, jq13, rqg9, t941, z7oh, zqp4
- qou-rlqb, qou-2tcm: open for one red gate on main, owned by another thread

## Notes for the next session
The epic beans for #7550 (qou-thkm, 9bxg, moj0, 6lx4, slz5, 5knn) are gone from beans/defs, so the issue is the only tracker. Lean cache restore recipe: memory note lean-cache-restore.
