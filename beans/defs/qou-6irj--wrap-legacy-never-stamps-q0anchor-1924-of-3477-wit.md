---
# qou-6irj
$schema: bean/1.0.0
title: 'wrap_legacy never stamps q0Anchor: 1,924 of 3,477 witnesses (55.3%) are invisible to every q0-anchor audit; 384 of them carry a q0 value'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T03:21:09Z
updated_at: 2026-12-29T23:26:04Z
parent: qou-5vkl
---

## Measured 2026-09-04 (branch claude/standard-model-terms-status-ftoejr)

    witnesses                        3477
      no q0Anchor key                1924  (55.3%)
      ...and carry a q0 value         384
    producers using wrap_legacy       282

Reproduce (both numbers, from the repo root):

    grep -rl "wrap_legacy" --include=*.py computations/ | wc -l
    python3 - <<'PY'
    import json, glob
    PRE = ["1.1099785827513808","1.1099785956427390","1.1099785955541805",
           "1.1099785955573347","1.109978595"]
    def carries(o):
        if isinstance(o,str):  return any(p in o for p in PRE)
        if isinstance(o,(int,float)): return str(o).startswith("1.109978")
        if isinstance(o,dict): return any(carries(v) for v in o.values())
        if isinstance(o,list): return any(carries(v) for v in o)
        return False
    tot=unst=q0=0
    for f in glob.glob("computations/**/*.witness.json", recursive=True):
        try: d=json.load(open(f))
        except Exception: continue
        if not isinstance(d,dict): continue
        tot+=1
        if "q0Anchor" not in d:
            unst+=1
            if carries(d): q0+=1
    print(tot, unst, q0)
    PY

## The mechanism

`WitnessBuilder.wrap_legacy` documents exactly what it adds: `scriptHash`,
`scriptCommitSha`, `engine`, `engineVersion`, `computedAt`, `durationMs`.
`q0Anchor` and `q0Value` are NOT in that list, and `wrap_legacy` does not
route through `stamp_staleness_metadata`. So a `wrap_legacy` producer never
gets a q0 stamp no matter what it imports -- importing `q_parameter` does not
help, which is the thing an agent is most likely to try, because that IS how
the stamp arrives on the `save()` path.

Worked case: `a3_magnitude_parity_orthogonal_probe` imports `q_parameter`,
reads `Q_50_DIGIT_STR`, and its witness still has no `q0Anchor` -- because
line 158 is `WitnessBuilder.wrap_legacy(...)`.

## Why this matters more than the raw percentage

Every q0-anchor audit in the tree keys on `q0Anchor` / `q0Value`. Those audits
therefore see at most 44.7% of the corpus, and report a clean bill on the rest
-- not "unknown", but silence indistinguishable from "fine". The 384 that
demonstrably carry a q0 value in their payload are the actionable subset: they
are provably q0-dependent AND provably unstamped.

Examples (first six found): `chain-binding-closed-form`, `d-from-scratch`,
`multi-level-jet-sum`, `spectral-coordinates-all-atoms`,
`per-irrep-pole-neutron-h3`, `sublemma-2-1-alpha-shift-extract`.

## Not proposing the fix here

Adding a q0 stamp to `wrap_legacy` would change 282 producers' output at once
and is exactly the shape of sweep AGENTS.md says needs scoping first (the
2026-08-19 breakage took `main` red at 208 producers). The measurement is the
deliverable; the sweep is a separate decision.

## Scope note

384 is a LOWER bound on q0-dependence, not the count of q0-dependent
witnesses. It counts witnesses whose payload contains a q0 LITERAL. A witness
that consumes q0 and publishes only derived quantities is q0-dependent and is
not in the 384 -- the same detector-blindness class this bean is about, one
level down.

- **Round 96 (`litlfred/qou#8428`)**: Advanced in `feat/round96-milnororder-signrep-mirrorsplit-multibond-moebius-43c1` (Commit 1 `22d991a251c6bf1bcf86f7ea08f935c2c280b7b3`, Commit 2 `391eb320415cc99c2e005cd0ffab67710cb6bc1d`, probe sha256 `94f6f6be6af6f9daa73f3911e2df79962cba2a56eed95434d4d929e3d5348851`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Re-measured on main 2026-12-15: 290 producers in computations/ use wrap_legacy (was 282), and 1,448 of 4,516 witnesses carry no q0Anchor key (was 1,924 of 3,477). Still open; it overlaps the proton-anchor migration thread. Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Re-measured on main: 1,434 of 4,519 witnesses carry no q0Anchor (was 1,924 of 3,477). wrap_legacy producers: 290. Not closed.

## 2026-12-19 claimed (thread "Drain witness and exact-arithmetic hygiene beans", session https://claude.ai/code/session_0151ZZK1QTmAWw1e9irdJJ2H)
Re-measured on branch claude/project-thread-ehg9ex: 4,640 witnesses, 1,372 with no q0Anchor, 80 of those carry a q0 literal (was 384). build() already stamps payload-first (resolve_q0_anchor_payload_first, bean qou-aj91), and wrap_legacy goes through build(), so the mechanism this bean names is already fixed at the code. What is left is regeneration. Re-running the 56 producers behind the 80; keeping only re-runs whose numeric fields do not move.

## 2026-12-19 batch 1 (PR 15771, commit 522eed2946)
Regenerated 13 witnesses; each now stamps proton with no value moved. q0-anchor-missing-baseline 1461 to 1448. The other 43, left as they are:
No producer key in the witness (left): 23
- bn_minus_bp_brane_tower_parity_probe.py: exit 1
- delta_lambda_q_sweep_2row_dominance.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- crystal_transport_h3_verification.py: re-run moved values or fields
- nv_pslq_extended_basis.py: re-run moved values or fields
- li2q_phiq_bar_symmetry_witness.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- bn_minus_bp_winding_iterate_probe.py: re-run moved values or fields
- cal4_disguise_hunt.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- chirality_braid_average.py: re-run moved values or fields
- tau_hat_n_proton_realisation.py: re-run moved values or fields
- beta_ew_delta_I_eigenvalues.py: re-run moved values or fields
- normalization_reconciliation_phase5l2.py: re-run moved values or fields
- mass-from-q-symbolic.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- borromean_chi_independent_crosscheck.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- nv1_candidate_a_doubleprime.py: re-run moved values or fields
- derived_chi_catalogue_consumer_demo.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- q_beta_complex_q_test1_phaseA_v2.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- phase2a2_flavor_split_exact_correction.py: re-run moved values or fields
- A_operator_extract_reduced.py: exit 1
- charge_symmetry_bond_probe.py: re-run moved values or fields
- rep_jackson_identification_probe.py: re-run moved values or fields
- ksel2id_sw_identification_probe.py: exit timeout
- qborel_confluence_pos_probe.py: re-run moved values or fields
- borel_propertime_moment_attack_probe.py: re-run moved values or fields
- probe_mup_dressing_attribution.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- binding_production_route_C_vs_D_probe.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- gram_qtrace_hutchinson_probe.py: exit timeout
- ksel3_modular_double_probe.py: re-run moved values or fields
- ksel2id_u1_promotion_probe.py: exit timeout
- binding_sum_C_vs_D_per_isotope_probe.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- ksel1_singularity_selection_probe.py: re-run moved values or fields
- rep_tightness_probe.py: re-run moved values or fields
- probe_trace_convention_production_impact.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- ksel2id_friedrichs_selection_probe.py: re-run moved values or fields
- gt_matrix_pslq_probe.py: exit 1
- ksel2_favard_jacobi_probe.py: re-run moved values or fields
- alpha_em_pslq_uniqueness.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- drifted_witness_copy_audit.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- qbeta_decay_sdp_full_ck.py: exit 2
- qbeta_phib_2loop_deformed_gluing_and_f1_feed.py: re-run moved values or fields
- qbeta_c3_swing_gate_probe.py: re-run moved values or fields
- qbeta_sp2_diagonal_crossing_probe.py: exit 1
- qbeta_delta_tau_M_canonical_explicit_instance.py: re-run did not stamp (no recognised q0 in payload, not in manifest)
- qbeta_c3_boost_factor_normalization_probe.py: exit 1
Next: the "did not stamp" group needs a producer-side declaration (q0_anchor_manifest entry or save(extra=q0Anchor)); the "moved" group needs its owner to accept the new values.

## 2026-12-19 batch 2 (PR 15771, commit 2d538c3f2b)
Six producers declare q0Anchor at save(extra): proton (mass-from-q-symbolic, binding_production_route_C_vs_D_probe, binding_sum_C_vs_D_per_isotope_probe), comparison (qbeta_delta_tau_M_canonical_explicit_instance), independent (borromean_chi_independent_crosscheck, derived_chi_catalogue_consumer_demo). No value moved. Baseline 1448 to 1444. Left: delta_lambda_q_sweep_2row_dominance (custom atomic writer, needs a WitnessBuilder route), probe_trace_convention_production_impact (solves the muon pin from the CODATA-2018 ratio 206.7682830, so stamping it muon would mislabel; needs the owner of that probe), q_beta_complex_q_test1_phaseA_v2 (complex-q test, anchor unclear).

2026-12-19 16:41Z: partial drain merged in PR #15771; the remainder is still open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 claimed (thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). On 893b683db6, 1315 live witnesses have no q0Anchor key and 75 of those carry a q0 value (it was 1924 and 384). 24 more now declare it on local commits for the next compute PR (re-run, no value moved beyond rounding). Re-runs that DO move values, left alone: m-qclt-approx (one assertion turns red), normalization-reconciliation-phase5l2, probe-mup-dressing-attribution, qbeta-bring-embedding-magnitude, qbeta-c3-swing-gate. knot-operator-census-group-actions computes at a typed 1.10998, so stamping it proton would mislabel it. charge_symmetry_bond_probe and qbeta_sp2_diagonal_crossing_probe crash on re-run.

## 2026-12-22 slice merged, claim released
PR #17570 is on main. 24 witnesses declare their q0 anchor. Still open: the live witnesses with a q0 value and no q0Anchor key (75 before this PR), including charge_symmetry_bond_probe and qbeta_sp2_diagonal_crossing_probe, which crash on re-run, and knot-operator-census-group-actions, which computes at a typed 1.10998.



## 2026-12-24 07:40Z claimed
Claimed by 'Drain the exposition backlog lane' (refill after litlfred asked why threads sit idle). Any PR that changes a printed or predicted number must be marked needs-owner-merge.

## 2026-12-24: measured again, 18 labelled (PR #18834, issue in the PR)
On 31ec8cde0e: 1,055 of 4,697 stored results have no q0Anchor key and 26 of those contain a q0 value (75 before). `wrap_legacy` already stamps through `build()`; no code change was needed there. 18 are labelled from their own recorded value or from their script; no number moved.

Left, with reasons:
- computed at an older muon value, need a re-run first: `ksel2id-sw-identification`, `ksel2id-u1-promotion` (1.10997859555733...), `qbeta-decay-sdp-full-ck-derivation`
- solve q0 from the CODATA-2018 mass ratio: `probe-mup-dressing-attribution`, `probe-trace-convention-production-impact`
- no single pin: `delta-lambda-q-sweep-2row` (sweep), `q-beta-complex-q-test1-phasea-v2` (complex q), `qbeta-sp2-diagonal-crossing` (profile between the pins)

The three listed separately: `qbeta_sp2_diagonal_crossing_probe` crashes on re-run (not re-run here); `charge_symmetry_bond_probe` also crashes, but its stored result already has the proton label; `knot-operator-census-group-actions` computes at a typed 1.10998 and stays unlabelled.

## Progress 2026-12-24T13:18:09Z (PR #18855 open)

- **PR #18855** (OPEN, Ready, `antigravity/vn63-stale-b-population`): stamps 15 baseline-grandfathered producers (`-15` unstamped `q0Anchor` witnesses) alongside full `qou-vn63` triage.

## Progress 2026-12-24T14:25:28Z (PR #18855 merged; #18834 shrink-only fixed)

- **PR #18855** (`eedceeee4d6`, MERGED): stamped 15 baseline-grandfathered producers (`-15` unstamped `q0Anchor` witnesses).
- **PR #18834** (OPEN, Ready, `2eefe4a5a8c`): baseline made strictly shrink-only vs `main` (`1,420 -> 976`, `-444` drained, `0` added).

## Progress 2026-12-24T14:54:24Z (PRs #18862 and #18865 merged)

- **PR #18862** (`ee4cf50eef`, MERGED): drained 6 `Q0_INDEPENDENT_NO_REASON` + 30 `Q0_ANCHOR_MISSING` producers.
- **PR #18865** (`dc4983e72f`, MERGED): stamped 4 NEW `q0Anchor` producers alongside restoring `nonexact-compute-audit --check` to EXIT 0.

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.

2026-12-27T15:40:00Z: the two NEW unstamped witnesses (f18 Higgs doublet count, He-4 dropped row) were stamped on main by 62b600b95d; q0_anchor_ratchet --strict exits 0. The wrap_legacy root cause (this bean) is not addressed; released back to todo.

## 2026-12-27 19:25Z claimed
Claimed by thread "Drain stability beans, slice 4 of 5" (session https://claude.ai/code/session_0151ZZJxDaqkf3G7UHniERYX). Released by slice 1 at 15:40Z.

Re-measured on branch claude/project-thread-ss4mbr: 5157 witnesses, 849 without q0Anchor, **7** of those carry a q0 literal (was 384). The mechanism in the title is FIXED: build() now stamps q0Anchor/q0Value from payload evidence (resolve_q0_anchor_payload_first, bean qou-aj91), and wrap_legacy payloads go through build(). Verified with a throwaway wrap_legacy probe whose payload carries the proton q0: the witness comes out q0Anchor=proton with the 50-digit value. The 7 left all carry SEVERAL q values (pin comparisons, q sweeps, a complex-q intercept), which the resolver rightly refuses to collapse to one anchor. Working them now.

## 2026-12-27 20:05Z done (PR #20785, a910447fdf)
The title mechanism was already fixed on main (build() stamps from payload evidence, qou-aj91; wrap_legacy goes through build()). Of the 7 unstamped witnesses still carrying a q0 literal, 5 now declare their anchor in the producer and were re-run with no computed value moved: ksel2id-sw-identification and ksel2id-u1-promotion (comparison), probe-mup-dressing-attribution (comparison), delta-lambda-q-sweep-2row (proton), q-beta-complex-q-test1-phasea-v2 (muon, CAL-2 solved q0). Left: qbeta-decay-sdp-full-ck-derivation (producer refuses by design, C-frame input, qou-cds1) and qbeta-sp2-diagonal-crossing (producer crashes: Im u has no real solution at the proton pin now, im_vals[0][1] is None). 842 other unstamped witnesses carry no q0 literal; whether they depend on q0 is the q0 producer ratchet (qou-po7i) question, not this bean. Completed on merge of #20785.

## 2026-12-29 status-lag close (qou-y48h)
Closed on verified merge of [PR #20785](https://github.com/litlfred/qou/pull/20785) (merged `2026-12-28T02:57:08Z`, merge commit `8b6a3df1c0fbae39e49251c3901ac3041a4a32fc`), meeting the bean's recorded `Completed on merge of #20785` condition. Re-verified live on `origin/main` @ `34ebbd0a6ca1`: `WitnessBuilder.wrap_legacy` routes through `build()` / `resolve_q0_anchor_payload_first`, and across 5,197 witnesses (`856` without `q0Anchor`) all 5 runnable `q0`-literal witnesses from #20785 carry their declared `q0Anchor` stamp (only the 3 documented blocked/separate witnesses carry a `q0` literal without `q0Anchor`).
