---
# qou-pr5b
$schema: bean/1.0.0
title: 'Witness sweep shard-02: 5 producers refuse to run on purpose (convention-C inputs or unresolved c_k)'
status: in-progress
type: task
priority: normal
tags:
    - stabilization
    - witness-sweep
created_at: 2026-12-22T17:20:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-trd0
---

Witness sweep shard-02, main 8e2a805994. Each prints a REFUSED / BLOCKED / DASHBOARD MOVED guard and exits 1 by design, because its inputs are convention-C rungs or the c_2..c_10 rungs are recorded unresolved. The committed witness stays as the historical run. Done when each is either re-derived under convention D once its inputs exist (see qou-cds1) or retired to fsh-guts.

- `computations/probes/qbeta_braid_nf_sdp_offset_probe.py`: `     numbers. See gram_mp_path_convention_d_migration_probe.py.`
- `computations/probes/qbeta_closed_form_wiring_n4_to_n10.py`: `REFUSED: no valid input. q-beta-operator-valued-N3.witness.json is now a proton-pinned, z_D-substituted ladder, and the closed-form c_k below are convention-C r`
- `computations/qbeta/qbeta_ck_q_difference_kernel_on_corrected_probe.py`: `BLOCKED: qbeta-decay-sdp-extended-ck.witness.json has no extracted value for c_2, c_3, c_4, c_5, c_6, c_7, c_8, c_9, c_10 — those rungs are recorded unresolved.`
- `computations/qbeta/qbeta_ck_recurrence_first_cut.py`: `BLOCKED: qbeta-decay-sdp-extended-ck.witness.json has no extracted value for c_2, c_3, c_4, c_5, c_6, c_7, c_8, c_9, c_10 — 9 rungs are recorded unresolved. The`
- `computations/qbeta/qbeta_constant_residue_character_doubling_probe.py`: `DASHBOARD MOVED: witness Q_beta = 0.349878974933203847104572759489618059110582176494603761111911, this probe's prose was written against 0.651856310060. Re-read`

## 2026-12-27 22:10Z claimed
Claimed by thread "Drain stability beans, slice 4 of 5" (PR #20785). Starting with the DASHBOARD MOVED probe (re-run under the 2026-12-15 re-run ruling), then a card on the other four.

## 2026-12-27 22:40Z progress
- qbeta_constant_residue_character_doubling_probe: re-run on the live Q_beta cell (0.349879 MeV), 7/7 pass; stale typed muon c_3 replaced by c3_muon_extracted; PR #20785 commit 61e0c4df10.
- Card raised on the other four (recommend: retire braid_nf_sdp_offset and closed_form_wiring_n4_to_n10 to fsh-guts; keep the two c_k recurrence probes waiting on qou-cds1).

## 2026-12-27 22:55Z retire 2, keep 2 (swarm manager pick under owner rule 2026-12-06)
- Retired to fsh-guts (bin aabba7d35d; PR #20785 commit 72344334d8): qbeta_braid_nf_sdp_offset_probe, qbeta_closed_form_wiring_n4_to_n10. Witnesses kept as records. braid_nf helper copied into qbeta_lorentzian_gram_offset_probe (payload identical).
- Remaining open: qbeta_ck_q_difference_kernel_on_corrected_probe and qbeta_ck_recurrence_first_cut, waiting on qou-cds1 (c_2..c_10 rungs). Bean stays open until they run.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-5glq` to nearest legal ancestor `qou-trd0` (`task` cannot have a `task` parent).
