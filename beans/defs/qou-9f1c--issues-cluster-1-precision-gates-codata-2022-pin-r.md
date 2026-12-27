---
# qou-9f1c
$schema: bean/1.0.0
title: 'Issues-Cluster-1: Precision Gates, CODATA-2022 Pin Refresh & Retired Muon c3 (4 Open GitHub Issues)'
status: in-progress
type: task
priority: high
tags:
    - compute-accuracy
created_at: 2026-11-23T20:55:54Z
updated_at: 2026-12-27T20:52:47Z
parent: qou-xip2
---

Actionable GitHub Issues cluster (`4` open issues on `litlfred/qou`).

### Resolution & Closure Protocol
- Do NOT close any GitHub issue on partial progress (`Part of #...`); only close once 100% of stated deliverables have merged to `origin/main` with exact PR + commit SHA citations.
- **Special Guard on `#9154`:** Do NOT close `#9154` until BOTH Bilson-Thompson–Hackett–Kauffman 2009 `references.ts` registration (`#9157`) AND Chester–Arsiwalla–Kauffman 2025 (`arXiv:2501.03260`) library section ingestion have landed on `origin/main`.

### Open Issues in This Cluster
- **`#9104`**: Precision gates red on main: six blocking reds (q0 flip/drift, q0 refill, dps, reference-literal, value-copy) *(paired open PRs: #9105)*
- **`#8895`**: Retire muon c₃ = −2.0097 in 8 probes (qou-kt8o) *(paired open PRs: #8896)*
- **`#8010`**: Precision gates: 11 red ratchets on main
- **`#7589`**: rem-qstar-decay-sector-q0 quotes CODATA-2018 muon-pin figures *(paired open PRs: #7590)*


## 2026-11-23 — Worker 31 Issues-Cluster-1 Audit against origin/main (`e330ab6aa04`)

Verified all 4 open GitHub issues (plus guarded `#9154`) against `origin/main` (`e330ab6aa04`):
- **Closed now: 0/4** (none had 100% of deliverables already merged to `origin/main` at `e330ab6aa04`; strictly respected no-partial-close rule and `#9154` Special Guard).
- **Audited & linked with explicit status + tracking-bean comments on GitHub (4/4):**
  1. **`#9104`** (comment `#issuecomment-7118467548`): All 6 gates still red on `origin/main` `e330ab6aa04`; consolidated PR **#9237** turns 5/6 **GREEN** and drains `q0-anchor refill` `NEW: 63 -> 21`. Linked to `qou-9f1c`, `qou-1scg`, `qou-q0rf`, `qou-l7cy`.
  2. **`#8895`** (comment `#issuecomment-7118467931`): `qbeta_markov_trace_steps_4_5` `Q0_FLIP` fix is on `origin/main`; all 8 `c_3 = -2.0097` probes + witnesses are ported & full-dps upgraded in PR **#9237** (`Closes #8895` on merge). Linked to `qou-9f1c`, `qou-kt8o`, `qou-l7cy`.
  3. **`#8010`** (comment `#issuecomment-7118468322`): 5/11 ratchets (`import-time dps`, `raw-float64`, `CODATA stale-edition`, `docstring label carriers`, `mixed mpf/f64 -> serializer`) are **GREEN** on `origin/main`; remaining 6/11 match `#9104` (5/6 fixed in PR **#9237**). Linked to `qou-9f1c`, `qou-1scg`, `qou-q0rf`.
  4. **`#7589`** (comment `#issuecomment-7118468727`): `rem-qstar-decay-sector-q0.md` on `origin/main` still carries CODATA-2018 `80.3%` / `4.7e6` figures; paired PR `#7590` belongs to `PR-Drain-5` (`qou-i7r4`). Linked to `qou-9f1c`, `qou-iax1`, `qou-i7r4`.
  - **`#9154` Special Guard respected:** Kept open; PR **#9237** (`dd9498d6e10`, `Part of #9154`) registers BHK 2009 in `references.ts`, while CAK 2025 (`arXiv:2501.03260`) library ingestion awaits `#9095`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Four GitHub issues on precision gates and the CODATA-2022 pin; overlaps the proton-anchor migration thread. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".

## 2026-12-19 drain

2026-12-19 (drain thread): status of the cluster. #8895 and #9154 closed; qou-iax1 completed; PR #14630 merged; PR #7590 closed unmerged. Still open: #8010 and #9104 (precision-gate ratchets, tracked by qou-rlqb) and #7589 (rem-qstar-decay-sector-q0.md lines 7 and 30 still state 80.3 percent; content change, needs the owner).

## 2026-12-20 re-check (thread "Drain the stability backlog chores")
#7589 is now closed (owner-approved content fix, 2026-12-19). Still open: #8010 and #9104 (precision-gate reds), being drained in batches by another thread (#15798 batch 1, comment on #8010 2026-12-19) under qou-rlqb. Nothing left for this cluster item that is not tracked there; leave open until those two close.

- **2026-12-23 (antigravity swarm):** Claimed (`todo -> in-progress`) to turn the 3 red CI precision gates on `main` (`mpf_import_time_dps_audit.py --strict`, `never_raises_dps_audit.py --strict`, and the 2 remaining `h2plus` NEW dirty witnesses in `witness_raw_float64_audit.py --strict`) 100% green at the source (`Refs #8010`).
- **2026-12-23 Red CI Precision Gates Greened (`#18023`, head `4f033dea83d6`, Ready, Refs `#8010`):** Turned **2 entire red CI precision gates 100% GREEN** at the source (`mpf_import_time_dps_audit.py --strict`: `EXIT 1 (6 files/46 sites) -> EXIT 0 (0 files/0 sites)`; `never_raises_dps_audit.py --strict`: `EXIT 1 (4 NEW/14 sites) -> EXIT 0 (0 NEW)`) + drained `h2plus-hpos-large.witness.json` `145 -> 0` raw f64s (leaving only `certify_hpos_small.py` [21m on 1-vCPU] as NEW once `#17573` merged!) + drained `q0_anchor_ratchet.py --strict` NEW unstamped `31 -> 29` (9/9 witnesses regenerated cleanly on Step-1 HEAD: 8/9 bit-for-bit identical + 1/9 `max_rel = 0.00e+00`; all QA gates + `KG-UPDATE: PASS`, 0 overlaps across 194 open PRs).

- **2026-12-23T07:26:00Z (antigravity swarm):** Ready PR **`#18091`** (`Refs #8010`, branch `antigravity/9f1c-hpos-small-exact-2026-12-23`, head `1e965557ad99`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 185 open PRs): cleared `computations/probes/h2plus/h2plus-hpos-small.witness.json` **`367 -> 0` raw float64s** (368 fields across 73 cells verified `max_rel = 0.00e+00`, `q0Anchor = "independent"`, `ProcessPoolExecutor` + `--chunk`/`--assemble` resumable CLI). Together, PRs **`#18023` + `#18091`** turn ALL THREE red precision CI gates (`mpf_import_time_dps_audit`, `never_raises_dps_audit`, `witness_raw_float64_audit`) **100% EXIT 0 GREEN**.

- **2026-12-23T08:23:00Z (antigravity swarm):** Gate-Greening Batch 3 Ready PR **`#18153`** (`Refs #8010`, `Refs #17155`, branch `antigravity/9f1c-green-q0-anchor-and-never-raises-2026-12-23`, head `3224073fc8e5`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, 0 overlaps across 202 open PRs): turned **`never_raises_dps_audit.py --strict` EXIT 0 GREEN** (`1 -> 0` NEW via `gram_h3_det_factorization.py`), confirmed **`mpf_import_time_dps_audit.py --strict` EXIT 0 GREEN**, and drained **`q0_anchor_ratchet.py --strict` `26 -> 20` NEW** (`19` once `#18091` merges) across 6 fast producers (with `#18023` already MERGED onto `origin/main`!).

- **2026-12-23T09:06:00Z (antigravity swarm):** Gate-Greening Batch 4 Ready PR **`#18167`** (`Refs #8010`, `Refs #17155`, branch `antigravity/9f1c-q0-anchor-certifiers-batch4-2026-12-23`, head `7b96af3edce9`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, 0 overlaps across 166 open PRs): stamped `q0Anchor = "independent"` across 3 exact-rational certifiers (`r1_dirac_coulomb.py` sped up `>180s -> 96s` via exact geometric-sum closed form + rational `poly_x`, `hecke_mirror_probe.py`, `certify_c1.py`), 3/3 100% bit-for-bit identical, driving `q0_anchor_ratchet` NEW to `16` combined with `#18091` + `#18153`.

- **2026-12-23T10:00:00Z (antigravity swarm):** Gate-Greening Batch 5 Ready PR **`#18215`** (`Refs #8010`, `Refs #17155`, branch `antigravity/9f1c-q0-anchor-certifiers-batch5-2026-12-23`, head `c0b28a5d0af1`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 182 open PRs): **15-20x exact speedup on `certified_logint.py`** (100% bit-for-bit identical `2^-400` outward rounding) unlocking `certify_c5_darwin.py` (`>20m -> 262s`) & `certify_c5_expect.py` (`>40m -> 167s`) both stamped `q0Anchor = "independent"` (bit-for-bit identical), driving `q0_anchor_ratchet` NEW to `14` combined with `#18091`, `#18153`, `#18167`.

- **2026-12-23T11:57:00Z (antigravity swarm):** Gate-Greening Batch 6 Ready PR **`#18285`** (`Refs #8010`, `Refs #17155`, branch `antigravity/9f1c-sodium-like-q0-anchor-2026-12-23`, head `d922c06ff239`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 181 open PRs): exact Delta-E2 cancellation + `(l_a, l_b)` symmetry + bilinear Gram decomposition + hoisted Slater potentials in `sodium_like_second_order.py`, regenerating `sodium-like-second-order.witness.json` 100% bit-for-bit payload-identical with `q0Anchor = "independent"` (`q0_anchor_ratchet` NEW down to `13` combined with `#18091`, `#18153`, `#18167`, `#18215`).
- **2026-12-23 (PR #18394, Ready):** Stamped `q0Anchor = "independent"` on the final 2 runnable `h2plus-certified-c5-*` certifiers (`certify_c5_dboc.py` `706s->33.7s` 21x & `certify_c5_nonad.py` `1160s->31.1s` 37x via certified FLINT Arb + moment-table speedup), driving `q0_anchor_ratchet` NEW down to `11` (`0` overlaps, `KG-UPDATE: PASS`).


## 2026-12-27T14:12:00Z — claimed by thread "Drain stability epic, fourth sibling"

Owner 2026-12-27 14:07Z: one agent per epic in qou-5vkl. This thread owns epics qou-5bkr, qou-xip2, qou-nu9d. Re-measuring on main 801f7d798f before working.


## 2026-12-27T14:45:00Z — thread "Drain stability epic, fourth sibling"

Full precision-gates.sh on main 801f7d798f: RED on q0-anchor refill (2 NEW), never-raises-dps (3 NEW), raw-float64, reference-literal, witness shape guard (a side-effect of the gates rewriting audit witnesses in a fresh container), mpf json encoder (116 NEW candidates), docstring label carriers, y_lambda conflation. q0 flip is 0. The small reds are being worked now by PR #20591 (bean qou-2tcm) and PR #20785 (bean qou-po7i), so not duplicated here. Issues #9104 and #8010 stay open (not 100% done).

## 2026-12-27T17:30:00Z — thread "Drain stability epic, fourth sibling"

Re-measured on main 29edf2a17e and fixed three reds on PR #20804: docstring-label gate 1 → 0 (re-pointed five citations of the conjecture retired by PR 20769), reference-literal ratchet 3 NEW → 1 (AME literals in spin_isospin_pair_ratio), mpf json encoder 2 NEW → 1 (wigner_contact_count_oddodd). Left: bond-motion probes (PR #20543 retires them); complex_q0_alpha_test:71 is a false positive (the literal is Re q_c, not q0).

## 2026-12-27T20:52:47Z — thread "Drain stability epic, fourth sibling"

Full precision-gates.sh on the branch merged with main (eb953bd225): RED on never-raises-dps (1 NEW), raw-float64 (7 NEW), mpf json encoder (1 NEW), docstring label carriers (1 dead), and witness shape guard (a side effect of the run). Fixed the docstring-label red on PR #20804 (e1c5de6f85): prop:geom-universality, retired by PR #20903, re-pointed to the retired-label records §E. Every other red is the bond-motion and pair-word probes, which PR #20543 retires; that PR is ready-to-merge and clean. When #20543 merges, the blocking gates should be green apart from run side effects; re-measure then.
