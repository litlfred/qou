---
# qou-pin5
$schema: bean/1.0.0
title: 436 producers write witnesses with a raw json.dump — 14 pinned witnesses are one rerun away from losing their pin
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T21:40:00Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-9nnz
---

Found by causing it. On 2026-08-08 I fixed `t25_cinquefoil_deltalambda_sign_probe`'s
cross-layer fallback, re-ran the producer to check it still worked, and **silently
dropped its `q0Anchor: proton`** — visible only because the consistency audit's
counts moved by one on a later run (`Q0_OK` 566→565).

## The mechanism

`t25_cinquefoil_deltalambda_sign_probe.py` writes its witness with a raw

    with open(out, "w") as f:
        json.dump(witness, f, indent=2)

It never goes through `WitnessBuilder.save()`. So **neither** of the two
mechanisms that maintain the pin ever runs:

- `build()`'s stamping of a positively-declared pin, and
- `save()`'s preserve-forward of a recorded pin.

Its `q0Anchor: proton` had therefore been **backfilled by a sweep**, not written
by the producer — and the first regeneration after that backfill drops it. The
witness had carried a correct pin that nothing was keeping alive.

## Scale

    producers writing a witness via raw json.dump (no WitnessBuilder) : 436
    pinned witnesses whose producer writes that way                   :  14

Those **14 are each one rerun away** from the loss. They are not wrong today;
they are unmaintained. And since `witness.py`'s own comment records that only
184 of ~780 producers call `stamp_staleness_metadata`, this is the same root
cause seen from the other side.

## Fixed here (1 of 15)

`t25_cinquefoil_deltalambda_sign_probe` now stamps its own pin via
`WitnessBuilder.stamp_staleness_metadata(...)` — the documented helper for
exactly this case ("used when the legacy filename is non-standard and
`wrap_legacy().save()` cannot be applied without breaking consumers"). Also
declared `physical_proton` (inert; it already resolved proton). Verified: the
witness now reads `q0Anchor: proton` **written by the producer**, so it survives
regeneration.

Implementation note for whoever does the rest: import
`from qou_substrate.witness import WitnessBuilder`, **not** the `witness_base`
shim — many subdirectory producers put only `tools/qou-substrate/python` on
`sys.path`, so the shim in `computations/substrate/` is not importable from
them. The first attempt here failed exactly that way.

## Next step

Identify the remaining **14** (the scan in this bean's history: pinned witnesses
whose `scriptFile` stem belongs to the direct-writing set) and give each the same
one-call fix. That converts a backfilled, decaying pin into a produced one.

The broader 436 mostly carry no pin at all, which is a tolerated state — they do
not need converting unless and until someone wants them audited. Do **not** bulk-
convert: the point is that a pin should be *produced* by whatever writes it, not
that every witness needs a pin.


--------

## 2026-08-16 — three of the 436, tracked from the churn side on `qou-pg2r`

`qou-pg2r` now carries a named work item for three specific probes in this
bean's 436:

    computations/probes/qbeta_nz_even_series_fourone_probe.py
    computations/probes/qbeta_sdeformed_leading_bound_probe.py
    computations/probes/sdeformed_channel_signflip_probe.py

Same root cause, seen from the other end. This bean measures the **pin-loss**
consequence of raw `json.dump` (14 pinned witnesses one rerun from losing
`q0Anchor`); `qou-pg2r` measures the **overwrite-churn** consequence (no
`_witnesses_substantively_equal`, so every re-run rewrites and every re-run
looks like drift).

**One fix serves both** — routing a producer through `WitnessBuilder.save()`
restores the preserve-forward of the pin *and* the preserve-if-unchanged
path. Whoever works either bean should say whether the move generalises
across the 436 rather than fixing three and closing.

*(Cross-linked 2026-08-16.)*

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8384, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.

## 2026-12-19 re-measure (thread "Move mass producer to mpf end to end")
Scan over computations/**/*.witness.json carrying q0Anchor whose producer (scriptFile/producer) uses json.dump/write_text and none of WitnessBuilder, stamp_staleness_metadata, atomic_write_json, q0_stamped, .save(): 48. Of those 43 already write q0Anchor in their own source (hand-rolled stamp in the payload), so their pin is produced, not backfilled. Genuinely unstamped producers: 5 witnesses / 4 producers: probes/aomega_m3_pretzel_stokes_x_exact_probe.py (2 witnesses, --write argv path), probes/beta_residual_shell_locus/mirror_probe.py and probes/pairing_strand_scale/count_probe.py (write mirror_result.json / count.witness.json in cwd, not the committed edge_link_closure/ witness names), probes/alpha_placement_disjoint_tets/joint_probe.py (writes joint.json, committed witness is boost_tiering_gap_uses/boost-tiering-joint). For those three the committed witness path is not what the producer writes, so a one-call stamp would not keep that pin alive without also fixing the output path. No change made.

## 2026-12-22T10:00Z drained (thread "Work the backlog, lane 1 of 3 (evening)")
Re-measured on main 9676a20141, matching each witness to the producer in ITS OWN folder: 0 witnesses with a q0Anchor have a producer that writes with a raw json.dump and no stamp. The five left on 2026-12-19 were: aomega_m3_pretzel (2), now q0_stamped; and three matched by file name alone to the wrong folder (edge_link_closure/mirror_probe.py, count_probe.py and boost_tiering_gap_uses/joint_probe.py are the real producers, and all three stamp). 8 pinned witnesses have no Python producer in computations/ (3 Rust, 1 in scripts/, 4 with none on disk: chi-helium-4-h12-at-q0-50dps-binding, keystone-qdeform-projector-shift, keystone-wrt-schurweyl-plancherel-4count, q-beta-predicted). Those cannot lose a pin by a re-run; the missing producers are the provenance backlog (qou-w3dm).
