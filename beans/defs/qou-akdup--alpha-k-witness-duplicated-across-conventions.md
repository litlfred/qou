---
# qou-akdup
$schema: bean/1.0.0
title: alpha-k witnesses duplicated at root and alpha/, in DIFFERENT conventions
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-19T20:30:00Z
updated_at: '2026-12-27T15:40:00Z'
parent: qou-5vkl
---

`alpha-k-jones-markov-h3.witness.json` and `-h4` exist at **two paths**, and the
copies are not stale duplicates of one computation — they are in **different
trace conventions**:

| | `computations/` (root) | `computations/alpha/` |
|---|---|---|
| `z` | **0.4993203341836944** | **0.6126880371464652** |
| convention | `√q/(q+1)` = **C** (excised 2026-08-15) | `q³/(q²+1)` = **D** (canonical) |
| q₀ | muon (h4 `substrate.q_0` = 1.10997859…) | proton, declared (`q0Anchor`, `q0Value`) |
| timestamp | 2026-05-30 | 2026-08-14 |

Verified against the definitions at q₀ = 1.1099785827513808:
`z_C = 0.4993203341836945`, `z_D = 0.6126880371464653`. The match is exact.

The root copies are the pre-refactor artifacts the Phase-5 subdirectory move
left behind; `alpha/` holds the current regeneration.

## Live consumers read the ROOT (convention-C) copy

`base = Path(__file__).parent` in both cases, so the bare filename resolves to
the root copy:

- `computations/codata_reconciliation.py:177`
- `computations/h4_markov_weights_closed_form.py:300` (`Path(__file__).with_name(...)`)

**Not over-claimed:** `codata_reconciliation`'s actual check is
`α_2 − z²` — the Markov axiom (M2), which holds for **any** `z`. It is
convention-*invariant*, so no corrupted number reaches its output. What is
wrong is the provenance label and the fact that a `z` read from that file would
be the excised convention.

## Why this is NOT fixed here

Pointing the consumers at `alpha/` is directionally right under the D ruling,
but two things block a drive-by fix:

1. **The h4 copies are different payloads, not the same payload at two
   conventions.** The root h4 carries `substrate`, `wedderburn_h4` and
   `wedderburn_h3_crosscheck`; the `alpha/` h4 carries none of them — and
   `h4_markov_weights_closed_form.py:380` reads exactly
   `{XCHECK_SOURCE}:substrate.q_0`. Repointing breaks the read; deprecating the
   root copy destroys data the replacement does not have.
2. **This is a C→D migration step**, and AGENTS.md scopes that as a tracked
   sweep needing sign-off, not something to start inside a drain PR.

## Related, and probably the same tranche

`alpha-k-h3-{0,1,2,3}.derivation.json` — four **fully-trusted** chains — carry
convention-C numeric leaves: `alpha-k-h3-2` has `target_value 0.24932079597942414`
and `0.4993203341836944² = 0.2493207…`. Under the D ruling these need the same
scope label the c_k ladder got (bean `qou-cds1`), or re-derivation. They are not
wrong *as recorded* — they are C-frame and unlabelled.

## Suggested disposition

1. Decide which h4 payload is canonical (or merge them).
2. Repoint the two consumers; deprecate the superseded root copies.
3. Label the four `alpha-k-h3-*` chains C-frame, per the c_k precedent.

Found while draining tier C (bean `dgpc`), PR #5289.


---

## Do NOT close this with a derivation chain — measured 2026-08-23 (PR #5584)

Draining tier C of the derivation-chain gap (`dgpc`) took C-family from 14
witnesses to **4**, and the 4 that remain are exactly this bean's two pairs.
The obvious next move — author one chain per producer and drain them — is
**wrong here, and would actively make things worse.**

`derivation_chain_validator.py` matches a chain to witnesses by **producer
basename**. Both copies of each pair declare (or resolve to) the same producer
name, so a single chain for `alpha_k_jones_markov_h3.py` backs the root copy
and the `alpha/` copy alike. Since the two are in **different trace
conventions** — root is C (`z = 0.4993203341836944`, excised 2026-08-15),
`alpha/` is D (`z = 0.6126880371464652`, canonical) — such a chain would
certify a **convention-C witness under a convention-D derivation**. The count
would go down and the corpus would be worse.

That generalises past this bean, and is worth stating on its own: **the
derivation-chain mechanism has a convention blind spot.** One chain per
producer basename means any producer whose output exists in two conventions
gets both certified by whichever convention the chain happens to describe.
Nothing in the validator can see the difference.

### The asymmetry, re-measured on today's main

The two copies are not peers, and this settles the direction of the fix:

| | root `computations/` | `computations/alpha/` |
|---|---|---|
| h3 | 16 keys, `q0Anchor` **absent** | **18 keys**, `q0Anchor: proton` |
| h4 | **10 keys**, `q0Anchor` absent, **`scriptFile` absent** | **19 keys**, `q0Anchor: proton` |

The `alpha/` copies are supersets on both counts. The root h4 copy carries no
producer field at all, so the categoriser reaches it only by slug — it is a
stale artifact, not a second computation.

### So the disposition is retirement, not backing

Retire the two root copies in favour of the `alpha/` ones, repoint any
consumer, and then the `alpha/` pair can be chained safely — at which point
one chain per producer is correct again, because only one convention remains
under each name. Doing it in the other order bakes the C copies in.

Left undone deliberately on #5584: retiring a witness that something might
read is not a drive-by, and the four are the last of tier C precisely because
they need this decision rather than more authoring.

In-progress in Round 100 PR litlfred/qou#8447.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.



## 2026-12-19 (thread Drain witness hygiene beans, PR #15771)
Root h3 copy gone, codata_reconciliation reads alpha/...-h3. Root alpha-k-jones-markov-h4 still read by h4_markov_weights_closed_form.py for a deliberate convention-C cross-check (substrate.q_0); retire-to-fsh-guts needs that repoint checked first.

2026-12-19 (thread Drain citation and exposition beans, session_0151ZZJyjnZMK9NuavehPVTU): claimed, coordinator assignment. Agrees with the note above. Owner card posted: move root h4 to alpha/ under a convention-C name and repoint XCHECK_SOURCE (recommended), retire it and drop the C arm, or leave it. Separate open item: alpha-k-h3-{0..3}.derivation.json cite bare alpha-k-jones-markov-h3.witness.json with C-frame leaves (z = 0.49932) while the only h3 witness is the D copy in alpha/; their builder build_alpha_k_h3_chains.py is not in the tree.


2026-12-19 (thread Derive N26 one strand per constituent): root alpha-k-jones-markov-h4 is already convention D / proton since #15124 (3c538b5944a); its payload equals the alpha/ copy. That broke h4_markov_weights_closed_form.py cross-check (rel 1.49e-07, exit 1) and consumer_control_arm_audit.py --selftest (its known positive is gone). Cross-check fixed on local branch claude/h4-xcheck-d-record-2026-12-19 commit ac4f82588a3 (unpushed; re-transcribed from the D record, exit 0, worst rel 1.05e-59). The audit selftest still needs a new known positive or a fixture. Told the owning thread.
Root h3 copy gone, codata_reconciliation reads alpha/...-h3. Root alpha-k-jones-markov-h4 still read by h4_markov_weights_closed_form.py for a deliberate convention-C cross-check (substrate.q_0); retire-to-fsh-guts needs that repoint checked first.

2026-12-19 (thread Drain citation and exposition beans, session_0151ZZJyjnZMK9NuavehPVTU): claimed, coordinator assignment. Agrees with the note above. Owner card posted: move root h4 to alpha/ under a convention-C name and repoint XCHECK_SOURCE (recommended), retire it and drop the C arm, or leave it. Separate open item: alpha-k-h3-{0..3}.derivation.json cite bare alpha-k-jones-markov-h3.witness.json with C-frame leaves (z = 0.49932) while the only h3 witness is the D copy in alpha/; their builder build_alpha_k_h3_chains.py is not in the tree.

## 2026-12-19 (this thread)
Root h4 witness is convention D since 12-16 (sibling finding). Old card withdrawn. h4_markov_weights_closed_form re-transcribed to the D record, exit 0, worst rel 1.05e-59 (commit 7915735ae1, PR 15767). Open owner choice: repoint XCHECK_SOURCE to alpha/ and retire root duplicate, or restore C-era record as a named fixture (would also restore consumer_control_arm_audit --selftest known positive, now failing).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22: root h4 copy retired (PR #17401)
It had the same payload as the alpha/ copy. h4_markov_weights_closed_form.py reads alpha/ now and its stale notes are corrected. Still open: alpha-k-h3-{0..3}.derivation.json.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)


## 2026-12-23 re-measure (lane 3, session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW, for qou-bstl)
On origin/main 25f7442672: both root copies are gone; only computations/alpha/alpha-k-jones-markov-h{3,4,12} remain; codata_reconciliation.py and h4_markov_weights_closed_form.py read alpha/. Still open, unchanged: computations/alpha-k-h3-{0..3}.derivation.json keep C-frame leaves (alpha-k-h3-2 target_value 0.24932079597942414) and cite the bare h3 witness name. Not closed.

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.

## 2026-12-27 15:10Z (thread "Drain stability beans, slice 1 of 5")
Last open item done on PR https://github.com/litlfred/qou/pull/20783 (commit b6b0ee8e1a): alpha-k-h3-{0..3}.derivation.json re-evaluated on convention D at the proton q0 and cite alpha/alpha-k-jones-markov-h3.witness.json. alpha_2 0.2493 -> 0.3754, alpha_3 0.5514 -> 0.6912; closed forms unchanged; agreement with the witness <= 8.4e-60. derivation_chain_validator PASS. Needs-owner-merge (recorded numbers change). Complete when it merges.

2026-12-27T15:40:00Z (thread "Drain stability beans, slice 1"): completed. Landed on main via PR #20783 (rebase-merged 14:48Z).
