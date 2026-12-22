---
# qou-bake
$schema: bean/1.0.0
title: 'GAP: five keystone witnesses are hand-written — no script emits them, and probes read them as inputs'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T12:36:18Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-5vkl
---

## The finding

Five committed witnesses under `computations/` are produced by **nothing**:

    keystone-habiro-wrt-s3-2i.witness.json
    keystone-qdeform-projector-shift.witness.json
    keystone-schurweyl-dual-sides.witness.json
    keystone-schurweyl-su2-rowcount.witness.json
    keystone-wrt-color-schurweyl.witness.json

Each **names its producer** in the `computation` field — all five point at a
`docs/audits/scripts/keystone_*_probe.py` — and **all five of those probes are
print-only**: no `WitnessBuilder`, no `json.dump`, no `write_text`, no `.save()`.
A repo-wide grep for each filename returns only READERS (other probes citing
them as input) and, for `keystone-schurweyl-dual-sides`, nothing at all.

So these are **hand-transcribed records of printed output**, not generated
artifacts.

## Correcting my own earlier claim

The `qou-tekx` triage put these in a "producer not found" bucket on the strength
of `scriptFile: None`. **That read the wrong field.** The provenance was there
all along in `computation`. What is actually missing is not the producer's
identity but the *generation path*: `scriptFile`, `scriptHash` and `q0Anchor`
cannot be populated by re-running, because re-running writes nothing.

Also recorded so the next agent does not repeat it: **git cannot attribute these
in an agent clone.** `git log --diff-filter=A` names `df5a7ee4e5a` for all five,
and `git rev-list --count df5a7ee4e5a` is **1** — it is a grafted shallow-boundary
root, so everything looks new there. The attribution is an artifact of the
shallow clone, exactly the hazard AGENTS.md records for `scriptCommitSha`.

## Why it matters beyond provenance

All five carry **B** (CODATA-2018 muon, `1.1099785955541805`), and they are
**read as inputs by live probes**. `keystone_wrt_schurweyl_plancherel_4count_probe.py`
hardcodes `WRT`/`CANON_W` read off `keystone-wrt-color-schurweyl.witness.json`
(the "#2603 witness") — which is why PR #6202 deliberately did NOT migrate that
probe's `Q0`. The chain closes: an un-produced, hand-written, B-pinned witness
is the reason a live probe cannot move to the canonical pin.

## The fix, and why it is its own tranche

Teach the five probes to emit their own witness via `WitnessBuilder`, which
stamps `scriptFile`/`scriptHash`/`q0Anchor` for free. Then they are reproducible,
the audits can see them, and `plancherel_4count` can migrate once its input does.

**This moves numbers** — the probes now read the proton pin (PR #6202) while the
committed witnesses hold B, so a generated witness will differ from the
hand-written one by ~11.5 ppb, and any difference beyond that is a transcription
error worth knowing about. That comparison is the whole value of doing it, and
it needs its own PR with a field-by-field diff, not a side effect of a pin fix.


## First regeneration check found one bad witness (2026-08-30) — see `qou-j3u0`

Before writing emitters, the five were checked by re-running each producer
pinned to the witness's own q₀ and comparing. Result:

- `keystone-wrt-color-schurweyl` — **reproduces faithfully** (one field recorded
  at 13 sig figs vs 14 printed; a truncation, not an error).
- `keystone-schurweyl-dual-sides`, `keystone-schurweyl-su2-rowcount` — one
  number each, both reproduce.
- `keystone-habiro-wrt-s3-2i` — one number not located by a string scan;
  **unchecked**, the scan over-reports across precisions.
- `keystone-qdeform-projector-shift` — **CONTRADICTS its producer at the same
  pin**: T_electron differs by 16 orders of magnitude, δ by 47 %, and the
  bar-parity conclusion flips. Bean `qou-j3u0`.

This changes the emitter plan: do **not** regenerate that one into a committed
witness until it is established which computation is correct. Emitting would
silently overwrite a recorded conclusion with a different one.

In-progress in Round 101 PR litlfred/qou#8450.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.


## 2026-12-19 — claimed and finished in PR https://github.com/litlfred/qou/pull/15816 (session https://claude.ai/code/session_0151ZZJxXqwNyFCdQEmYHcSo)
On main the premise is mostly overtaken. qdeform-projector-shift emits via WitnessBuilder (PR 8226). The other four witnesses were retired as orphans to fsh-guts on 2026-12-15 (647d6e5, qou-q0dr), and no live script reads them. The remaining defect was the plancherel 4-count probe: it hardcoded the WRT components from the retired witness at the frozen CODATA-2018 muon pin, in float64. PR 15816 computes those components live via psi_component, moves the probe to the proton pin, carries mpmath end to end and writes through WitnessBuilder. At the old pin the components reproduce the transcribed values to 2e-14, so there was no transcription error. At the proton pin they move by about 2e-8, and the verdict is unchanged. Complete this bean when 15816 merges.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
PR #15816 is merged; keystone_wrt_schurweyl_plancherel_4count_probe.py on main computes the WRT components with psi_component instead of hardcoding them.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
