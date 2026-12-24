---
# qou-q5pf
$schema: bean/1.0.0
title: 'Second laundering surface: pasted decimal literals in high-dps files (153 candidate files, defect rate UNMEASURED)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-09-03T20:22:55Z
updated_at: 2026-12-22T17:46:07Z
parent: qou-9nnz
---

## Where this came from

Raised by the author of #6457 on #6489, from a real instance in their own
branch: `mp.mpf(str(mp.mpf("4.18598136329")))` for `E_0` in a 50-dps file,
where `E_0` is derivable as `m_e/(q_0(q_0-1))` off `codata_constants`. Their
point: a drain that greps for `q_parameter import Q` cannot see a pasted
constant, so it is a **second surface** to the `LAUNDERED` tier drained in
`qou-b7cf`.

## Measured extent — CANDIDATES, not defects

AST scan of `computations/**/*.py` (excluding `_deprecated`) for
`mp.mpf("<decimal>")` whose significant-digit count is at least 8 below the
working `mp.mp.dps` the file sets:

    files: 153   sites: 309

**The defect rate in that population is UNMEASURED, and the discriminator is
not mechanical.** A pasted literal is legitimate when the quantity is an
*experimental input* that genuinely has that many digits, and is a defect
when the quantity is *computable* and was pasted instead of derived. Sampled:

| site | verdict |
|---|---|
| `mpf("137.035999177")` in a 60-dps file | **legitimate** — CODATA alpha^-1, exactly 12 digits of input datum |
| `mpf("206.7682830")` in an 80-dps file | **legitimate** — CODATA m_mu/m_e |
| `mpf("1.109978595557334719899...")` (48 digits) | **legitimate** — a recorded q_0 |
| `mpf("7.327722906465")` in a **110-dps** file | **legitimate, and it is the trap** — `borromean_volume_100dps.py:132` pastes the ATLAS literature value at exactly its published precision, on purpose, to test whether a 1.85e-6 gap is a precision artefact. Deriving it would destroy the comparison. |

I picked the Borromean one out as the clearest suspect on shape alone — 13
digits in a 110-dps file — and it is a false positive. That is the same
lesson as class (b) in `qou-b7cf`: **measure the instance before calling the
shape a defect.**

## What a real drain would need

Not a grep. Per site: is the quantity computable from something already in
scope? That is a triage judgement, so the honest unit of work is a sampled
audit that estimates the defect rate first, and only then a drain scoped to
whatever that rate justifies. 309 sites at an unknown rate is not a sweep to
launch blind.

## Related

- `qou-b7cf` — the `LAUNDERED` tier (35 sites, drained).
- The upstream-refill problem #6457 names in the same comment: their fresh
  instance landed **while** `qou-b7cf` was reaching zero and was outside its
  file list. A drain that reaches zero on a moving `main` has not closed the
  class; only re-running the detector shows the live count.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8388, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Detector scripts exist (scripts/known-constant-literal-audit.py); the sampled defect-rate audit this bean asks for is not on main. Taken as a non-math chore in this drain. Grouped under non-math chore.

## 2026-12-15 — sampled defect rate measured (PR #14598, issue #14597)
Scan on main 129211883: 3,045 sites / 810 files; 750 with >= 6 digits. Seeded sample of 40: D computable pasted 13 (rate 0.33, 0.20-0.48; ~240 sites), R datum typed not imported 16 (~300), L legitimate 11. CODATA 2018 alpha^-1 typed in 62 files. Audit docs/audits/2026-12-15-pasted-decimal-literals/. Done-when of the measuring step met; the drain itself is a separate, owner-visible task.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.


2026-12-19 (thread Drain witness hygiene, PR #15771, commits 37ff4247b3 + 922374b254): E0 derived via qbeta_e0.tower_summed() in 7 probes; LT1 read from witness in light_end_orbit_entropy; Q_beta, |tau_DG(5_2)| and a_D(n) derived in mirror_pair / takata / mixed_cluster_count (dps 30 -> 70). Moves: R3 0.88219662->0.88219732; mixed_cluster B 31.192867->31.192408 MeV. OPEN: S_TARGET {muon 0.00968298, proton -0.03945936} in qbeta_dladder_ecalle_phib_resummation.py and qbeta_c3_barodd_determined_solve_probe.py is c3+Vol(4_1) on RETIRED c3 values (live 0.3189 / 0.2694); not changed because it alters meaning, route to c_3 thread. light-end-orbit-entropy witness stale (re-run moves B 7.5 %), not regenerated. Remaining candidates: network_conductance targets, input_alignment 1.15231061899392, qmobius C1_BAND.


2026-12-19 batch 3 (727ee2499d, PR #15771): input_alignment_round2 reads 1.15231061899392 from strand_level_audit; C1_BAND read from qbeta-borel-conformal-pade A_range in qbeta_dkappa_bridge and qmobius probes. Found: qmobius_contact_tower_borel_action_probe fails on main (KeyError '3', conformal-pade witness carries kappa 5,6 only).


2026-12-19 batch 4 (73e7b2f19d, PR #15771): truncated Vol(4_1) (11-18 digits) replaced by 2*clsin(2,pi/3) in 6 producers. Only proton_brane_tower_correction_probe moved: R-1 1.2425e-11 -> 2.8518e-12 (the 11-digit Vol dominated it). Measured surface 2026-12-19: 610 mpf("x.{11+ digits}") literals in computations/, 162 distinct values also present in some witness JSON (CODATA copies, q0 pins incl. retired 1.1099785955573347, Vol constants, Borromean 7.3277...). Still undrained.


2026-12-19 batch 5 (888d3128de): Vol(8_11) / Vol(Borromean) typed copies in 7 producers -> substrate/knot_volumes. Only em_linking_invariant_probe moved (8-digit 8_11). Remaining: CODATA copies (e.g. 0.51099895069 in ~20 probes; equal to CODATA 2022, zero-move, provenance only).


2026-12-19 batch 6 (7821049c34): m_e typed copies -> codata_constants.M_E_MEV in 135 producers; 50 witnesses refreshed (provenance only); 31 restored because re-run moved values for unrelated upstream reasons (stale witnesses, owners' arcs); 8 producers exited non-zero on re-run (pre-existing, logs /tmp only).

_2026-12-22T11:57:43Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — batch 1-2 (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
PR #17293 (issue #17292). The remaining sampled D-class sites from the 2026-12-15 audit: d* (1.4746198) and the needed strengths c (2.987793, 2.912916, 10.04277, 9.545716) are read from their producers in five probes, now emitted at 30 digits. CODATA copies from witness-value-copy-audit: diatomic_e0_chain m_e (typed 510998.95, a real truncation; E0 moves 1.35e-9 rel), hlike_ie_ladder (same digits). Of the 13 sampled D sites, the other 7 were already drained on main (12-19 batches). The full value-based audit (scripts/known-constant-literal-audit.py over computations/) does not finish in 90 min single-core here; the next batch should use the witness-value-copy-audit findings (33 NARROW, 152 SHARED). Stays in-progress until the PR merges, then todo for the rest.
Checked against qou `main` at `fdee86f009`.

## 2026-12-22 — batch 1-2 merged (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
PR #17293 merged. Released to todo for the remaining sites (next: witness-value-copy-audit NARROW findings).
Checked against qou `main` at `694c1af3fe`.

_2026-12-22T15:07:52Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — Q_beta(n) copies and a batch-6 regression (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
PR litlfred/qou#17378 (issue #17377), head 9a5f460939: 9 probes read qou_substrate Q_NEUTRON_MEV_STR instead of "0.78233340931" (no output moves). Also found: q5pf batch 6 (7821049c34a, 2026-12-19) left 25 producers dying on `No module named codata_constants`; fixed by adding computations/substrate to sys.path. Four witnesses are stale on main for other reasons (l1-ceiling-d-frame-remeasure, electron-mass-origin, qbeta-binding-law-options, qbeta-network-dispersal-threshold) — not re-committed; need their own refresh.
Vol(4_1) copies reviewed: 20 files carry the literal; 16 are cross-checks against a computed 2·Cl₂(π/3) or comments, 1 is the SnapPy float expected value (atom_branch, kept), 1 is a PSLQ candidate (sleak), 2 are exploratory sympy inputs (generation_length_scale, generation_partition_functions) at 16 digits beside an unnamed 12-digit census volume 2.989120282930. Left as is: no output reaches a witness at a precision the truncation affects. Open PRs on this bean: #17323, #17332, #17378.
Checked against qou `main` at `b8421f26e5`.

## 2026-12-22 — #17378 merged; follow-up witnesses (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
The four witnesses left stale by the batch-6 crash are refreshed in PR litlfred/qou#17446. The value moves are not from q5pf: l1 ceilings from the qou-92u9 chi regen; electron-mass P1 and tau_n from the vev sigma=+1 ruling.
