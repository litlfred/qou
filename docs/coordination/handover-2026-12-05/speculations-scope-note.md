---
thread: Add scope note to speculations document
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM1D6qcdvai7Q3YaQAMXTZyg
state: review_ready
updated: 2026-12-05T09:08Z
---
# Add scope note to speculations document

## Goal and state
Carl asked for a note at the top of the speculative open-problems paper. It says the paper does not try to prove the Millennium problems; the aim is to formalize QOU infrastructure, and the tooling is shared. The note is block `folio/speculative-open-problems/introduction/speculative-purpose.md`. It covers the volume conjecture, di/polylogarithms, zeta and Hecke, divided powers, located cuts, base ring R, the strangler fig pattern applied to Lean, the constructivist aim, and links to the QOU book for the reasoning. Writing is done; the PR is approved and only needs to merge.

## Open PRs and branches
- qou#11523 Speculative paper: purpose note (shared tooling, not proofs). Approved by Carl, CI green at head 4f87e97b2, not merged yet (in the merge-management thread's queue).
  reset; cd ~/space_cats/qou && git fetch && git switch claude/speculative-purpose-note && git pull

## Next derivation step
None. Confirm that 11523 merges (the merge-management thread owns it), then tell Carl and resolve this thread.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQM9yhhVCFPNTktqDqYSKbXeN, first version: "Merge as written" tapped. Superseded by the wording changes below.
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMKxYm5qr1qrGq8iuLuVWgCY, updated version: "Merge as updated" tapped 2026-12-04 20:46Z. This is a card tap, so the decision id is the card id; there is no separate message id.

## Beans
- none

## Notes for the next session
Carl's wording asks: msgs cmsg_01CLiYvjTLE97k3bqmy2GDQM8d35YFRZDHd4J56T81f2Mh (strangler fig pattern from software, applied to Lean), cmsg_01CLiYvjTLE97k3bqmy2GDQM7ZW1JYzCCKSRxvzmYiL5Rp (constructivist), cmsg_01CLiYvjTLE97k3bqmy2GDQM2VqZwtc4ja4VUmqypyn3Ep (see QOU for reasoning). JSON-LD check: scripts/gen-block-jsonld.sh --check --paper speculative-open-problems (it needs the .github/mount-from-lock.sh + bun install root mounts).
