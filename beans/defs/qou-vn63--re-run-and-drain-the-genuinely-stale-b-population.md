---
# qou-vn63
$schema: bean/1.0.0
title: Re-run and drain the genuinely-stale B-population producers
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T15:06:29Z
updated_at: 2026-12-27T14:45:00Z
parent: qou-5vkl
---

Drained 5 of 20 PRIMARY candidates (B cleared in all 5). The other 15 are blocked: 6 on absent upstream witnesses (qou-f8rr), 2 on real producer defects (qou-ozts, qou-s7g0), 3 unmeasured timeouts (qou-m8s9), 3 UNCHANGED (nothing to drain), 1 legit-muon.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-28 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 handoff from thread "Finish library ingests and translations" (PR 15831, qou-7aum)
These witnesses are stale: a re-run moves recorded values, so each refresh needs a numbers check before it is committed. charm-mass-tower, me-additive-term-structure, takata-fig8-recurrence-hunt (Nmax 60 to 26), whitehead-c-sigma-hiprec, em-linking-invariant-scoping, option-e-v8-hecke-involution-isospin-mirror, option-e-v9-all-symmetries, borromean-kashaev-positive-sum-probe, deltalambda/saturating-shared-channel, ground-state-ordering-argmin-sweep, nv-pslq-extended-basis, sublemma-2-1-deuteron-branching, probes: bpp-higher-a-sparse, count-channel-carrier-locus, gswz_psi_section_division, gt-matrix-pslq-probe, pair-locality-shortfall. Note: nv-pslq-extended-basis and gt-matrix-pslq-probe also appear on qou-6irj batch-1 leftovers.

## 2026-12-19 re-run of the handed-over stale list (PR 15771, commit 1f539a0a4a; thread "Drain witness hygiene beans", session https://claude.ai/code/session_0151ZZK1QTmAWw1e9irdJJ2H)
Committed (no value moved): charm-mass-tower, borromean-kashaev-positive-sum-probe, gswz_psi_section_division, deltalambda/saturating-shared-channel. Fixed the gt_matrix_pslq_probe print crash (abs_err is a string now).
Left, because the re-run moves values (needs the owner of each to accept):
- me-additive-term-structure: q3 best-fit coefficient 6.00000124 -> 5.999999997 (deviation from 6: 1.24e-6 -> -2.6e-9); q2_separation_ratio 806420 -> 381947825; residual_vs_codata_ppm moves about 2e-7 relative.
- takata-fig8-recurrence-hunt: producer default Nmax 26 vs witness 60; four grid cells CERTIFIED/no-recurrence -> insufficient-N. Needs a run at Nmax 60, not a refresh.
- whitehead-c-sigma-hiprec: default N grid smaller than recorded; best_match_digits 20 -> 16. Same: needs the original run parameters.
- option-e-v8-hecke-involution-isospin-mirror: best_mirror_err -75.5 -> -36.8; best formula changes (mu0 M_asym -> m_pi M_sym).
- option-e-v9-all-symmetries: base quantities move by 10-99% (dim M_asym 67.7 -> 0.477).
- ground-state-ordering-argmin-sweep: closed_form and corpus both move about 27-30% (e.g. -0.9294 -> -0.6770); still agree with each other.
- count-channel-carrier-locus: n_pair 1483044 -> 55614155, n_triple 5399947 -> 202497969 (x36.5).
- nv-pslq-extended-basis: CODATA inputs move about 4e-8 (G_F 1.1663788e-11 -> 1.1663787e-11); the re-run also drops a hand-added auditOnly.
- pair-locality-shortfall: exits 1; assertion 5 now fails on -2.25e-72 (a sign test on a zero at working precision).
Not re-run: sublemma-2-1-deuteron-branching (no producer writes that file name; sublemma_2_1_alpha_shift_extract writes a different witness), bpp-higher-a-sparse (resumable long driver).

2026-12-19 16:41Z: partial drain merged in PR #15771; the remainder is still open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 (thread "Clear stalled milestone items, part 1"): re-measured. What remains is only witnesses whose values move on a re-run, which need the owner's acceptance, the same class as the list on qou-agvb. That list is being diagnosed by thread "Update the shape-of-a-drum work for the vacuum ring"; these belong on the same card.

## 2026-12-24 no owner question left (thread "Clear stalled milestone items, part 1")
The ruling of 2026-12-22 22:07:01Z ("Refresh, work items for bugs") covers moves that trace to an owner ruling, a constants update or run noise; PR #17734 applied it. A further moved value needs its cause traced, not a new card, unless the cause is none of these.

## Progress 2026-12-24T13:18:09Z (PR #18855 open; Worker 12 forensic audit)

- **PR #18855** (OPEN, Ready, `antigravity/vn63-stale-b-population`): stamps 15 baseline-grandfathered producers (`qou-6irj`) and records the complete `qou-vn63` forensic triage.
- **Forensic finding (Worker 12):** 0 stale PRIMARY B-population producers remain; the only moved producer is `em_linking_invariant_scoping.py` (7% Coulomb value shift).

## Progress 2026-12-24T14:25:28Z (PR #18855 merged; kept open for sole moved producer)

- **PR #18855** (`eedceeee4d6`, MERGED): landed full `qou-vn63` forensic triage — 0 stale PRIMARY B-population producers remain; kept open solely to dispose of `em_linking_invariant_scoping.py` (7% Coulomb value shift).


## 2026-12-27T14:20:00Z (thread "Drain stability beans, slice 5 of 5")
Claimed by thread "Drain stability beans, slice 5 of 5" (milestone qou-5vkl drain, last fifth).


## 2026-12-27T14:45:00Z (thread "Drain stability beans, slice 5 of 5")
Closed. The one producer this bean was kept open for, `computations/probes/em_linking_invariant_scoping.py`, is no longer stale: its committed witness (`computations/em-linking-invariant-scoping.witness.json`, computedAt 2026-12-24T15:17Z, after the 14:25Z note) carries scriptHash a59c5f994747, which equals the hash of the script on main 801f7d798f. Re-run here on main with mpmath 1.3.0: every `data` and `assertions` value is byte-identical, allPassed true; only computedAt and the commit stamps differ (and the fresh run wrote a shorter q0Value string, so the re-run was not committed). What caused the 7 % move recorded on 2026-12-24 was not traced here: the clone is shallow, so the history before #20140's merge is not reachable. With 0 stale PRIMARY producers (PR #18855) and this one current, nothing in the B population is left to drain.
