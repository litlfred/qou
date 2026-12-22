---
# qou-w3dm
$schema: bean/1.0.0
title: 'MAIN-SIDE: drain witness_provenance_audit PROV_MISSING advisory backlog & dashboard-consumed scriptHash drift'
status: completed
type: task
priority: high
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-08T07:40:00Z
updated_at: 2026-12-22T18:34:25Z
parent: qou-5vkl
---

Found during the PR #4513 prepare-merge gate check. **This is a main-side
condition, not caused by #4513** — recorded so it is not lost inside the
narrower bean `qou-p2ka`.

## How it surfaced

The Phase-4 gate ("compute changed => producer re-run + witness refreshed")
flagged `computations/probes/qbeta-3bp8-annihilator-continuation-w1.witness.json`
as stale against #4513's producer edit. Checking whether reverting that edit
would restore the match showed it would NOT:

    witness scriptHash        1f36cf6623d1
    producer on origin/main   40a4ab595325   <- already mismatched
    producer on the PR head   26fafbd3b5b0
    witness computedAt        2026-08-01

The witness was **already stale on main**. That prompted a corpus-wide scan.

## Measurement

Scanned every `computations/**/*.witness.json`, resolving each witness's
producer and comparing `sha256(producer)[:12]` against the recorded
`witness.scriptHash`:

    witnesses scanned          2749
      no scriptHash recorded    427
      producer not resolvable    91
      scriptHash DRIFTED        508      (18% of scanned)

Examples: `atom-mass-atomic-braid`, `chi-inter-and-nchir-rank`,
`delta-lambda-dominant-pin-probe`, `feynman-qou-comparison`,
`he4-canonical-tr-m-block-fingerprint`, `he4-sdp-compositional-probe`.

## HONEST SCOPE — 508 is a CANDIDATE count, not a confirmed one

The producer for each witness was resolved by `scriptFile`/`script` field when
present, else by stem matching (`<name>.py` / `<name>_probe.py`). That
heuristic can mis-resolve — a witness pointed at the wrong file reports a
spurious drift. So:

  * **508 is an upper bound on real drift**, needing per-item confirmation.
  * The 91 "producer not resolvable" and 427 "no scriptHash recorded" are
    separate sub-classes, each worth its own look — the second especially,
    since a witness with no `scriptHash` cannot be staleness-checked at all
    and is invisible to this whole discipline.

This overlaps the P30 provenance work landing on main (`#4715`, `#4717` —
"does the claimed producer actually write the witness? 3, not 324"), which is
attacking the same `scriptFile`-accuracy problem from the other side. **Check
that work before draining this**: its discriminator is probably the right
producer-resolution oracle to use here, and would turn this candidate count
into a confirmed one.

## Why it matters

A drifted `scriptHash` means the recorded numbers were produced by a version of
the script that no longer exists. The witness may still be correct — or may
silently encode superseded values, which is exactly the failure `qou-vbw1`
documented (a q0 unit conflation that made nine probes stale, invisible until
re-run). At 18% the discipline is not currently load-bearing.

## Suggested first step

Re-run the scan using the P30 provenance discriminator instead of stem
matching, split the result into (a) confirmed drift, (b) mis-resolved producer,
(c) no-hash, and size each. Do NOT mass-regenerate: that is a large compute
sweep and needs scoped sign-off, and some producers are hours-long (see
`qou-p2ka`).

---

# ATTACK VECTORS (2026-08-08)

## Where it sits in the chain

Not on the derivation chain at all — this is the **provenance layer** that
guards every step of it. A witness is the serialized output of one chain step;
`scriptHash` is the only mechanism asserting that the recorded numbers came from
the code currently in the tree. It intervenes between **a compute step and every
downstream consumer of its numbers**.

That placement is why 18% drift matters more than it looks: a stale witness does
not announce itself, and consumers read numbers, not provenance.

## AV1 — confirm the count with the P30 oracle, do not re-measure with mine

My resolver used `scriptFile` when present, else stem matching. #4715/#4717
built an actual producer/consumer discriminator ("does the claimed producer
actually write the witness? 3, not 324"). Re-run the scan with THAT as the
resolver and split into: confirmed drift / mis-resolved producer / no-hash.
Only the first bucket is real work. Do this before anything else — the 508 may
shrink a lot.

## AV2 — the 427 no-hash witnesses are the more dangerous class

A witness with a drifted hash is at least VISIBLE to the discipline. A witness
with NO `scriptHash` is invisible: it can never be flagged stale, so it silently
passes every freshness check forever. This is the same shape as the
phantom-citation class (#4513) and the vacuity-audit gaps (#4712): **a check
that does not apply is indistinguishable from a check that passed.**
Prioritise backfilling `scriptHash` over regenerating drifted ones.

## AV3 — rank by blast radius, not by count

A drifted witness that nothing consumes is bookkeeping. One consumed by the mass
path or a dashboard is a live wrong-number risk. Cross-reference the drift list
against the no-free-parameter certificate's consumer set and the L2 dashboards,
and drain that intersection first.

## AV4 — make the gate mechanical

Once confirmed, a `--check-witness-freshness` mode that exits non-zero belongs
in the same place `check-sidecars.sh` runs, so this cannot re-accumulate. That
is the durable fix; regeneration alone just resets the clock.

## GUARD

Do NOT mass-regenerate. Some producers run for hours (see `qou-p2ka`, where A2
exceeded the container restart interval twice). Regeneration is a scoped compute
sweep needing sign-off, not an idle-time drain.


## 2026-11-23 — Q-Drain-1 Audit & Narrowing against origin/main (`e330ab6aa04`)
- **Landed on `origin/main`:** `computations/witness_provenance_audit.py --strict` (P30 `scriptFile` producer-write verification) is wired **blocking** and GREEN in `scripts/precision-gates.sh:463`; `computations/audits/witness_provenance_audit.py --strict` (`engine/scriptFile/commitSha` completeness) is wired **advisory** in `scripts/precision-gates.sh:513`.
- **Surviving open sub-problem:** Drain `PROV_MISSING` in `computations/audits/witness_provenance_audit.py` so it can flip to blocking, and cross-reference drifted `scriptHash` witnesses against active L2/dashboard consumers (respecting the GUARD against blind mass-regeneration).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-20 re-measure on main d50adb012f (thread "Drain the stability backlog chores", claimed)
- `computations/witness_dependency_drift.py --self-strict`: 4,627 witnesses checked, 1,147 self-stale (scriptHash differs from the current producer), 925 unverifiable. The drift class grew (was 508 of 2,749).
- Blast radius (AV3): only 3 of the 158 witnesses ACCURACY.md consumes are self-stale: level-3a-isobaric-symmetry-parabola, simplicial-hodge-binding-and-composite-qbeta, dn2m-stage8-species-d-scored-thomas-rescore.
- Re-ran the first two producers (12 s and 72 s, all assertions pass) on branch claude/w3dm-scorecard-witness-refresh-2026-12-20. No number quoted in ACCURACY.md moves. Data moved: the prod_bpred_q0sq_no_kin arm (e.g. Pb-208 dB −48.243 → −48.265 MeV) follows the current production B_pred; strong3d arms move only past digit ~45 although precisionMetadata claims 1e-60 (compute 95 dps), so the trailing ~15 output digits are not stable across input-precision changes (precision-lane follow-up).
- dn2m thomas-rescore left to its owner (producer changed by dn2m stage 9, ec7dad8237). Note: that producer builds d_sets via float(mp.nstr(...)), a float64 entry (qou-qrsp class).
- PROV_MISSING half: the --ratchet run shows 81 baselined, 5 NEW, 4 drained; the 5 new are averaged_strong_readout_budget witnesses, already being drained by open PRs #16038, #16039, #16043 (I14 batches). Not duplicated here.
- Remaining: confirm-or-scrap the 1,145 non-dashboard drifted witnesses needs scoped sign-off (GUARD: no mass regeneration); AV4 blocking freshness gate.

## 2026-12-20 PR #16092 merged; claim released (thread "Drain the stability backlog chores")
The 2 scorecard witnesses are refreshed. Left: dn2m thomas-rescore (its owner), the 1,145 non-dashboard drifted witnesses (needs scoped sign-off, GUARD), and the AV4 blocking freshness gate.

## 2026-12-20: 10 large self-stale movers found by the qou-jjge sweep
binding-per-block-magnitude-a3, triangle-bond-submodularity, bn-minus-bp-brane-tower-parity, delta-tr-attribution, alpha-em-qt-dictionary-shape, alpha-em-b4-classical-half-origin, alpha-em-f-t4-weight-value-transport, alpha-em-reality-consistency, rho-k-full-via-wenzl-lr, qbessel-reeb-order-justification. They move by large amounts on re-run (convention and q0-pin migrations). Record: project files, backlog-lanes-2026-12-20/jjge-sweep-2026-12-20.json. Several now fail their own assertions, so each needs a re-derivation, not a blind refresh.

## 2026-12-20: the 10 large movers triaged (thread "Drain the stability backlog chores")
Every one reads Markov weights through y_lambda_at, which has been convention D since 2026-08-09. The committed records were written in convention C.
- 4 re-run cleanly: PR #16347 (alpha-em-reality-consistency, binding-per-block-magnitude-a3, alpha-em-qt-dictionary-shape, qbessel-reeb-order-justification). Two verdict strings that hard-coded convention-C percentages now print the run's numbers.
- 1 had a convention-C literal in a check (tr_M(sigma) at q=4: 2/5 → 64/17): PR #16349 (alpha-em-b4-classical-half-origin). Verdict unchanged.
- 4 fail a check written in convention-C numbers: f-t4-weight-value-transport (has paper Lean HeckeTemperleyLieb/MarkovWeightValueTransport.lean), triangle-bond-submodularity (baseline from #4404), bn-minus-bp-brane-tower-parity (closed-form mismatch in the crossing words), delta-tr-attribution (compares against a record that was since refreshed). Owner card posted on migrating them.
- rho-k-full-via-wenzl-lr: a re-run without the hecke-tr-m-wenzl-lr binary degrades the record, so it is not refreshed.

## 2026-12-20: the 4 failing convention-C movers migrated (owner card "Migrate all 4")
PRs: #16386 (weight-value transport probe + HeckeTemperleyLieb Lean, convention D), #16392 (#4404 c3 baseline in convention D, 3 deltalambda probes), #16413 (probe-d attribution pins its historical value), #16461 (paper's V_(2,1) character difference restated for the canonical alternating-core words, owner card "Restate for current word"; the parity probe now passes).
Open follow-up for the owner: the q-beta §4a physical-weight harness (qbeta_jacobi_anger_tower_general.py, qbeta_reeb_tower_jacobi_anger_physical_weight.py, QOU/BraidsAndKnots/QBetaPerBlockChiClosedForms.lean, the qou-vtlj closed form in qbeta_delta_candidate_census_probe.py) still uses the grouped-word (2,1) bar-odd coefficients {1: 1/2, 3: -1/2}; on the canonical word its n=3 single-x residual is 255.57%, not 6.84%. qbeta_per_block_paper_closed_forms.py compares against a stale literal -0.14207293 (fails on main).

## 2026-12-20 evening: q-beta re-test and the unchanged-record refresh
- Owner card "Preregistered re-test first": preregistration docs/preregistrations/2026-12-20-qbeta-21-current-word-retest.md committed (449d489d06) before the probe; PR #16634. Both readings (classical Bessel; Hahn-Exton at p = q0^-2) fail the 1% single-x gate at both anchors (residuals 42-412%); all three predictions held. Follow-up card posted: move the q-beta scripts and census probe to the current word and correct three stale comments in QOU/BraidsAndKnots/QBetaPerBlockChiClosedForms.lean (the definition itself is already current-word, per qou-eddc).
- Owner card "Sweep, refresh unchanged only": read-only sweep log /mnt/project-files/backlog-lanes-2026-12-20/selfstale-sweep.jsonl (resumable, /tmp/sweep/sweep.py). Refresh batches re-verify each record on main (values identical with provenance set aside, no other file changed). Batch 1: PR #16654 (issue #16653), 50 records, self-stale 1,123 -> 1,073. Movers are listed in the sweep log and are not committed.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)

518 producers whose own script changed are being re-run; witnesses whose values do not move are refreshed, the rest go on qou-5glq. Thread 'Close the nuclear named-choice gaps' agreed to leave this class here.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
All 518 producers re-run; PR #17409 refreshes 275 witnesses whose values do not move. Moved: /mnt/project-files/milestone-drain-2026-12-22/witness-sweep/w3dm-moved.tsv (128). Failed, over 60 s, or wrote no witness: w3dm-failed-timeout-notwritten.tsv in the same folder.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
Done. PR #17409 merged (b8c4dc88b1d): all 518 producers re-run, 275 witnesses refreshed; 38 more are in the lane's third PR. The witnesses that moved and the producers that failed are tracked by qou-5glq (w3dm-moved.tsv, w3dm-failed-timeout-notwritten.tsv).
