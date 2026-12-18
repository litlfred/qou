---
thread: File beans for citation Lean blocks
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMWGtxWVNpPk7jhvG3ezmE6Y
state: review_ready
updated: 2026-12-11T14:50Z
---
# File beans for citation Lean blocks

## Goal and state
Owner rule (#13421): a provedIn citation counts as a proof but needs a bean to formalise it in Lean. Scan of main 08df7223 found 53 provedIn blocks. PR 13435 (base cat/cat-harness/beans) adds epic qou-pcit + 52 child beans; prop:confinement-sdp is already covered by qou-yc05. 10 blocks' caveats named never-filed bean ids (7vxl, 37dd, 1js9, yhwl, xa8x, ry2a, 07pq, 2820, x4wf, rzug); their beans take those ids. references.bib bean already existed as qou-rbib (issue #13427); its 4 entries are still missing on main.

## Open PRs and branches
- qou#13435 beans: Lean-formalisation beans for all provedIn blocks — open, ready for the merge steward (beans-branch PR)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/provedin-lean-beans-2026-12-11 && git pull

## Next derivation step
After the #13419 drain stack lands, re-run the scan (block .ts files with `provedIn:`) and add children to qou-pcit for any new provedIn block without a bean.

## Waiting on Carl (cards and taps)
- None.

## Beans
- qou-pcit EPIC: formalise in Lean every result proved by citation — todo (52 children)
- qou-rbib references.bib 4 entries without source JSON — todo (filed by steward)
