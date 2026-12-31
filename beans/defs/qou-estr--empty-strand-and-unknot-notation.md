---
# qou-estr
$schema: bean/1.0.0
title: 'Notation: ∅ for the empty strand, ◯ for the unknot, "the vacuum loop"; finish after PR 21542 and open the PR'
status: completed
type: task
parent: qou-s028
priority: normal
tags:
    - notation
created_at: 2026-12-29T16:40:00Z
updated_at: 2026-12-31T15:35:00Z
---

**Handed over 2026-12-29 20:20Z (owner: "agent taking over"). No PR is open.** The owner has approved one PR for this work; the merge manager merges it. PR 21537 is closed in favour of this branch.

**Branch** `claude/empty-strand-notation-2026-12-29`, head `0e6a1b2dd88`, main merged up to `d57512ef7c4`. KG check passes. Rulings: `docs/coordination/owner-rulings.md` on the branch (13:28Z, 13:44Z, 15:21Z, 18:58Z).

**Waits on** PR 21562 (F and N tables). PRs 21542, 21572, 21578, 21579, 21588 and 21590 are in main.

**Done**
- [x] unit for the tensor product `\emptystrand`, unknot `\unknot`, on every page of main `d57512ef7c4`; rows in the notation table
- [x] "the vacuum" = the empty strand; the unknot = "the vacuum loop"
- [x] reviews carried over for 105 + 19 results, by the owner's taps

**To do**
- [ ] When 21562 is in, merge main. In a shallow clone use `git merge-tree --merge-base=d57512ef7c4`. On page conflicts take main and convert again. On attestation conflicts keep the entries of both sides.
- [ ] Convert the pages main changed: scripts in `beans/notes/qou-estr-scripts/` (`unk1.py`, then `conv2.py`, which reads the list of changed files from `/tmp/mn.txt`; `unk1.py` wrongly touches `neutrino-knot.md` and the notation index, restore those). Bold 1 stays for algebra identities and for singlets beside **3**, **8**, **10**. Raw `\varnothing` inside tikz and in `.ts` titles.
- [ ] `same2.py` lists the pages whose change against main is more than symbols; read those.
- [ ] Fresh independent review of `prop:quantum-ideal-gas-law` (words changed, `agreement:stale`). The carry-over taps cover only the 124 named results; for any of those that go stale again by symbols only, `carry19.py <base>` re-records them. Others need a review.
- [ ] Regenerate the index: `bun run folio-assistant-sci/pipeline/generate-index.ts quantum-observable-universe --out notation/definition-index.md --headings h2`, then `bun scripts/gen-volume-indices.ts`.
- [ ] `scripts/kg-update-check.sh`, result-completeness ratchet, `scripts/paper-preflight.sh`, strangler ratchet. Four `lean-unresolved` findings (frobenius-relation, module-connection-twist, positive-definite-dagger, vacuum-restriction-braided) come from main's Lean split into MathlibContrib, not from this branch.
- [ ] Open one PR, ready for review. The move of 384 blocks to Volume I (thread "Move five chapters to Volume I") goes after it.

## 2026-12-31 — Verified Closed
PR `#21630` (`61a689ae08`, merged 2026-12-29) landed the `∅` empty-strand and `◯` unknot / vacuum-loop notation across the monograph (`253` files in `meqou-foundations` verified on `origin/main`).
