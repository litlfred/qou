---
# qou-7aum
$schema: bean/1.0.0
title: 'Unrun audit: witness provenance COMPLETENESS (computations/audits/) is red at 55 and is in no gate array'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T15:46:27Z
updated_at: 2026-12-28T05:31:23Z
parent: qou-trd0
---

## Which audit (the trap — read first)

Two audits share the filename `witness_provenance_audit.py` and are **not**
forks. Be certain which you are running.

| path | lines | asks | wired |
|---|---|---|---|
| `computations/witness_provenance_audit.py` | 529 | does `scriptFile` actually **WRITE** the witness? (CORRECTNESS) | BLOCKING (bean qou-w9s3) |
| `computations/audits/witness_provenance_audit.py` | 292 | does the witness **DECLARE** engine/scriptFile/commitSha? (COMPLETENESS) | **this bean** — was unwired |

## Measured 2026-08-21 (PR #5373)

```
total scanned 2682 | PROV_OK 2325 | AUDIT_EXEMPT 74 | EXEMPT_NO_READER 227
EXEMPT_ACKNOWLEDGED 3 | PROV_MISSING 55 -> 52 | PROV_PARSE_ERROR 1 | ratio 0.980
```

**The committed witness was stale at 2296 / 10 (2026-08-01).** So the class grew
**10 -> 55** and 386 witnesses landed with nothing observing either — the audit
was in no gate array and no workflow. Third instance of the qou-j6gb pattern.

## Triage of the 55 — a count is not a work plan

| class | n | what it is | disposition |
|---|---|---|---|
| **C1 near-miss** | 9 | 2 of 3 fields present. Six are `chi-*` caches, the most-read witnesses in the set (13–46 py mentions), missing **only** `scriptFile` while carrying `engine`+`commitSha`+`producer`+`scriptHash` | highest value / lowest risk, BUT re-running them is the H_9…H_18 markov_peel compute (AGENTS.md names ⁶Li at H_18 as 18 min). Needs the long-compute logging discipline, not an idle pass |
| **C2 alt-convention** | 18 | carry `producer` + `scriptHash`/`scriptCommitSha` instead of the required triple — provenance EXISTS under other key names | **the real question**: is this a corpus convention the audit should recognise, or one that should be migrated? Answering it is worth more than draining C4. Do not silently widen the checker to accept `producer` without deciding |
| **C3 audit-only-as-field** | 11 | declare `audit_only`/`auditOnly` as a **field**; the exemption is a **filename glob** (`*-audit`/`*-scan`/`*-compliance`), so these are structurally invisible to it | **NOT exempted, deliberately.** qou-w9s3 hit this exact question on the sibling audit: *"I did NOT make the audit skip auditOnly witnesses — that would suppress a true finding by widening the checker."* Same call |
| **C4 bare** | 17 | no provenance of any kind | mechanical WitnessBuilder migration at the producer. **3 drained in #5373** |

Plus **1 PROV_PARSE_ERROR** (in none of the above): bean `qou-2ht2`.

## Done in #5373

- `completeness_ratio` carried as `mpf` + `_precision.fmt` — the audit was
  tripping the raw-float64 ratchet **on its own output**. Corpus
  dirty_witnesses 1539 -> 1538.
- 3 C4 producers wired through `WitnessBuilder.wrap_legacy` and re-run
  (55 -> 52). Verified zero lost keys, full `environment` (not the
  stripped-env defect of qou-y0xk), `start_time` at import so `durationMs`
  is real.
- Wired **ADVISORY** into `scripts/precision-gates.sh`. Not blocking: it is
  red on arrival, and that file's own header says a red-on-arrival gate gets
  skipped. Flip to blocking at PROV_MISSING 0.
- Corrected the stale all-clear in watcher-queue entry `63a90056cb57` + bean
  `e4cz` ("32 files, PROV_MISSING=0" — no longer true).
- Found + beaned `qou-j9yk`: `wrap_legacy` destroys a payload `computation`
  method-description.

## Next, in the order I would take it

1. **C2 (18)** — decide the convention question. Highest leverage: it is a
   third of the backlog and the answer is a ruling, not a sweep.
2. **C1 (9)** — the six chi-* caches want only `scriptFile`. Check whether the
   producer can stamp it without recomputing the payload; if it must re-run,
   budget it as long-compute with a teed log.
3. **C4 (14 remaining)** — mechanical, same wrap_legacy recipe as #5373, but
   watch the `computation`-clobber (qou-j9yk) on each.
4. **C3 (11)** — leave until 1–3 land; the disposition is a judgement about
   what `audit_only` means, not a fix.



## Reasons for Scrapping

Duplicate of `qou-2r42` (work-plan reorganisation 2026-10-04). Evidence: [M] same audit: witness provenance completeness red at 55, in no gate array, same day
Content is untouched; only this work item is closed.

## Reopened 2026-12-19 (bean e4cz re-run)
This bean and `qou-2r42` were each scrapped as a duplicate of the OTHER on 2026-10-04 (`qou-w9s3` also points here), so the I14 drain had no live tracker. Reopened as the one carrier; `qou-2r42` and `qou-w9s3` stay scrapped as its duplicates.
Re-run on origin/main c8987eabca, 2026-12-19, `computations/audits/witness_provenance_audit.py`: total scanned 4638, PROV_OK 3648, AUDIT_EXEMPT 105, EXEMPT_NO_READER 717, ACKNOWLEDGED 0, **PROV_MISSING 168** (was 52 in August, 160 in the committed witness of 2026-12-06), PARSE_ERROR 0, completeness ratio 0.964. The class keeps growing because the audit is still in no gate array. The refreshed witness was NOT committed: this container lacks scipy and pyhecke_native, so its environment block would be weaker than the one on disk.

## 2026-12-19 drain, PR 15831
Blocking `--ratchet` gate added to `precision-gates.sh`, with a drain-only baseline at `computations/audits/provenance-missing-baseline.json`. Drained 168 → 126 by re-running producers and checking payload identity:
- batches 1 and 2: 14;
- batch 3: provenance stamp added to 7 raw-JSON probes;
- batch 4: root fix in `qou_substrate.witness.q0_stamped` (setdefault engine, scriptFile, scriptHash, commitSha), 21 drained.

Left: about 19 stale-value witnesses (a re-run moves numbers; for the hygiene owner), about 16 producers that do not write their witness, and raw-JSON producers that use `atomic_write_json` or write in several places. Stays open until the baseline is empty.

## 2026-12-19 batch 5, PR 15859 (stacked on 15831)
Second root fix: `atomic_write_json` now fills the provenance triple, with `setdefault` on a copy. It does this only for `*.witness.json` written by a `__main__` script under `computations/`. 20 witnesses drained, baseline 126 → 106.

Not drained:
- Over the 10-minute cap: light-nuclei `binding-scale-tl` and `a3-all-pairs`, Leray Galerkin, `rev-e-infinity-xbot-relaxation`.
- Producer did not write its witness: `chi-neutron-h3`, `one-loop-c-sigma-percusp`, `sequential-capture-smallness`, `markov-trace-two-row-tower`.
- Payload moved on re-run: `m1-kappa-n-exact`.

The remaining 106 need per-producer triage: stale values, a producer that does not write its witness, or a slow producer.

## 2026-12-19 batch 6 (PR #15893)
- computedAt now filled by `_setdefault_provenance`; duplicate in witness.py removed.
- 7 drained; baseline 106 -> 93; ratchet 0 new.
- Stale (payload changes on re-run, owner call): cyclotomic-boundary-certificates, m1-edge-ratio-decomposition, m1-kappa-large-n-sampler, m1-telescoping-route, rev-e-infinity-edge-limit, rev-e-infinity-search-reduction, nucleon-blocks.
- Timeout: m1-kappa-site-distribution, m1-opp-sign-large-n, rev-e-infinity-block-sup-relaxation, rev-e-infinity-xbot-lnatural, gg-ntower, nucleus-link-jones.
- Not written: p-shell-term-ratio, ground-state-readout, l10n36-genus, one-density-three-radii, classical-arms, weyl-surface, qbeta-route76-modstd-reach.

## 2026-12-19 batch 7 (PR #15955)
- 12 drained; baseline 93 -> 81; ratchet 0 new. Dict-literal writes wrapped in stamp_staleness_metadata(engine=None).
- Stale (owner call): l10n36-genus, error-attribution, closed-web-qilp, hecke-h3-exact-fingerprint, m1-kappa-site-distribution, m1-opp-sign-large-n, rev-e-infinity-block-sup-relaxation.
- Over 30 min: one-density-three-radii. Still running: rev-e-infinity-xbot-lnatural, gg-ntower, nucleus-link-jones.
- Env: scipy and snappy were missing in the container; several NOT_WRITTEN were environment, not producer.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-trd0` by the owner-approved 2026-11-22 rule (orphans get a topical epic): witness provenance audit; epic "Witness, probe and QA-gate integrity". Old parent: none.

## 2026-12-19 batch 9 (PR #16043)
Drained 5: whitehead-c-sigma-hiprec (re-run with its original args `100 400,600,900,1300,1700,2100,2500,3000`; a default re-run moves the payload), averaged_strong_readout/probe, pairing_strand_scale/structure, particle_dictionary/dictionary, q_ilp_ehrhart_extend_k12_m4. Also trimmed 4 entries already PROV_OK on main. Baseline 81 -> 72. Lesson: a PAYLOAD_CHANGED verdict can mean the producer was originally run with CLI arguments that no field records; check sys.argv defaults against the committed payload before calling it a real move. whitehead-c0-mpmath needs `--n12` (about 21 min).

## 2026-12-19 findings on two PAYLOAD_CHANGED witnesses (not drained)
- deltalambda/rev-e-infinity-xbot-lnatural: a full 42-min re-run moves 48 fields, every one at rounding level (best_plus_gain / best_minus_gain in frames_M5, shift_identity_max_err), all |x| <= 1.1e-23 at mp.dps = 25. Several gains flip sign (old -8.3e-25, new +5.8e-24). So the recorded "best move" gains are zero to working precision and their sign is noise; 10/10 checks still pass. Left undrained, since strict payload equality fails. A precision raise (dps 25 to 50) would make the gains a real signal; the probe asserts dps == 25 to match the relaxation probe, so that change would need both probes moved together. Before/after copies: /tmp/xbot-before.json, /tmp/xbot-after.json (container only).
- ground-state-ordering-argmin-sweep: re-run with its original `--max-a 16` still moves the physics. Every phi value shifts (e.g. results[0] -0.9294 -> -0.6770) and several argmin orderings change. This is upstream import-cone drift, not a provenance gap. Re-running would rewrite a result, so it needs the owning thread's call, not a drain.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 not worked further (session_01Qmmkt8g4fxNdSNvS5gDFek)
The notes above class what is left of the baseline as stale values that move on re-run (owning thread's call), producers over the time cap, or producers that do not write their witness. Not re-measured.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)
Baseline on main is 68. Re-running each producer that writes its witness; those whose payload is unchanged are drained.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
14 witnesses drained in the third PR, including 8 that were new on main; the producers now stamp their output. Left: 61 baseline entries that move, exceed 240 s, or whose producer does not write the witness, plus ground-state-exact-maximum, one-valence-second-order and sodium-like-second-order (producer fixed or already stamping, long re-run needed).

## 2026-12-22 — PR #17535 merged (85ab5dc3e1; thread "Clear the stabilization platform chores", lane R5-N4)
14 witnesses drained on main. Left as in the note above.

## 2026-12-22 — PR #17795 (issue #17794)
one-valence-second-order drained: its producer crashed on Fraction / mpf in the comparison step; fixed, full 20 min re-run gives the same payload. Baseline 68 -> 49. Left: 49 baseline entries, ground-state-exact-maximum (about 95 min) and sodium-like-second-order (over 2 h; it saves each part in /tmp and resumes).

## 2026-12-23 — sodium-like-second-order: 9 of 20 parts saved
Parts are in /mnt/project-files/milestone-drain-2026-12-22/sodium-parts/. To finish: copy them to /tmp/sodium_like_second_order_cache, then run the producer with --write; it skips saved parts. The settings N=12, L=6 need about 3 to 4 GB per worker, so four workers run out of memory on a 15 GB machine; use two. About two more hours, and it needs a machine that stays up that long.

## 2026-12-23 — codata-masses witness is out of date on main
computations/codata-masses.witness.json still stores the neutron mass 939.56542179 (AME-derived); its producer on main gives 939.56542194 (CODATA 2022) since a3db1b01f2 (#17730). Found while merging main into #17641, which carries the same old value. Prepared merges for the 14 conflicting Antigravity PRs are in /mnt/project-files/milestone-drain-2026-12-22/antigravity-merges/ (prep.bundle, branches prep/<PR>).

## 2026-12-26 batches 8 and 9 merged
PR #16039 (batch 8) and PR #16043 (batch 9, baseline 81 -> 69) merged 2026-12-21. Open leftovers unchanged: xbot-lnatural (rounding noise at dps 25, needs dps 50 and the relaxation probe) and ground-state-ordering-argmin-sweep (import-cone drift, owning thread to decide).

## 2026-12-27 14:45Z re-claimed (thread "Drain stability epic, second sibling", epic qou-trd0 owner)
Quiet since 12-26 01:15Z. Re-measured on main 801f7d798f: `--ratchet` 46 PROV_MISSING, 49 baselined, 0 NEW, 3 drained (green). Re-running the 21 producers whose script is unambiguous, 150 s cap, payload compared with provenance and timing keys masked. Only producers whose payload is unchanged get committed.

## 2026-12-27 15:50Z PR #20787 (thread "Drain stability epic, second sibling")
Four probes now stamp provenance with byte-identical payloads: photon_symmetry, tangent_followups, formal_bridge_a_three_strand_conj, markov/hecke_regular_nf_table (its _HERE_W line sat inside the Lean template string and emit_witness was never called; fixed, `--witness`). 46 -> 42, baseline shrunk by the 7 drained. Next: re-run the producers that failed only for want of python-flint.

## 2026-12-27 16:30Z second commit on PR #20787
bpp-higher-a-sparse, edge-share-unknown-mechanism re-stamped, values unchanged: 42 -> 40. With python-flint: hecke_h3_exact_fingerprint, weyl_surface_probe, sequential_capture_smallness_probe exit 0 but do not write their witness (print-only path); gg_ntower_probe and leray_dss_galerkin_search exceed 240 s; qbeta_route76_modstd_reach_probe needs Singular; route75 crashes. rev-e-infinity-edge-limit and rev-edge-relaxation-window MOVE on re-run: the upstream enumeration they read now stops at k = 10 (was 12), so not drained here.

## 2026-12-27 batch 3 (thread "Drain stability epic, second sibling", PR #20787)
Missing 40 -> 37: pair-locality-shortfall and m1-telescoping-route were re-run with payload unchanged; rev_e_infinity_xbot_lnatural_probe now stamps itself.
Numbers MOVED on re-run, so these were not committed and each needs an owner or arc decision: sublemma-2-1-deuteron-branching (LR breakdown terms change sign), probes/mtower_closed_web/closed-web-qilp (ratios move a lot, e.g. A=3 R1 share 0.7777 -> 0.2413), m1-kappa-large-n-sampler (payload moved; not yet inspected), binding-scale-tl (still moving at the 200 s timeout).
Over 200 s: m1-opp-sign-large-n, rev-excess-scaling-exponent, rev-e-infinity-block-sup-relaxation, rev-e-infinity-xbot-relaxation, one-density-three-radii.
Broken: chi_4he_binding_lossless.py (traceback at import). markov_trace_two_row_tower_probe needs positional args z n.
Not tried: no producer on disk for 4he-binding-full-pipeline, codata-2022-validation-masses (published data), alpha-cluster-recursion (_deprecated), dense-permutahedron-sweep, or the chi-*-h3/h6/h9 caches (the producer is unclear).

### 2026-12-27 17:35Z — thread "Drain stability epic, second sibling" (PR #20787)
- Mover closed-web-qilp: aggregate glob also read later state-<chart>-K files; fixed to herm only (dfb3ef4749). Reproduces.
- Mover sublemma-2-1-deuteron-branching: stale since 2026-08-24, before owner ruling 2026-09-05 (qou-hu1f, 7db032fb48) interleaving the nucleon word. Only chi^(2,1) moves; new value confirmed by an independent 2-dim Hecke rep. Refreshed (cf417d5c26). No owner choice needed: the ruling already decides it.
- Provenance missing 37 -> 35. Long producers (12) re-running in background (/tmp/wt).

### 2026-12-27 19:00Z — thread "Drain stability epic, second sibling" (PR #20787)
- Reproduced in full and stamped: route75, route76 (needs pip snappy+cypari, apt singular), m1-opp-sign-large-n, m1-kappa-large-n-sampler, rev-excess-scaling-exponent, rev-e-infinity-block-sup-relaxation, chi-helium-4 H_12 (needs pyhecke_native built from crates/pyhecke-native via maturin), markov-trace-two-row-tower (8 hand-assembled chains, 63 rows agree to 4.4e-48; stamped in place with a 'reproduced' record).
- Provenance missing now 27 (baseline). Still running: xbot-relaxation, one-density-three-radii, binding-scale-tl, m1-kappa-site-distribution, m1-edge-ratio, light-nuclei-a3, gg-ntower, leray-dss, witness-staleness-triage.

### 2026-12-27 20:40Z — thread "Drain stability epic, second sibling" (PR #20787)
- Also reproduced and stamped: rev-e-infinity-xbot-relaxation (~52 min; exits 1 by design, check R6 recorded negative), m1-kappa-site-distribution, m1-edge-ratio-decomposition, light-nuclei-a3-all-pairs. witness-staleness-triage reproduces unchanged.
- Provenance missing: 23 (baseline).
- Need > 40 min, re-running with 10000 s budget: one-density-three-radii, leray-dss-galerkin-search, binding-scale-tl, gg-ntower. Runner: /tmp/provrun/run2.py <tsv> <timeout>, one worktree per runner.

### 2026-12-27 22:50Z — claimed slice (thread "Drain public release and backlog epics", PR #20804)
By agreement with the epic owner thread: 4he-binding-full-pipeline, dense-permutahedron-sweep, the chi-*-h3/h6/h9 caches, alpha-cluster-recursion. Producer fixes only; witnesses never hand-edited.

### 2026-12-27 23:20Z — slice results (thread "Drain public release and backlog epics", PR #20804 5576aebbb3, f179763fd0)
- Stamped with unchanged payload: chi-proton-h3, chi-neutron-h3, chi-deuteron-h6 (per_irrep_pole_atom.py cache writer now stamps; chi strings identical after a from-scratch rebuild), alpha/alpha-cluster-recursion (deprecated producer crashed on mpf format and wrote beside itself; fixed), dense-permutahedron-sweep (Rust bench prints scriptFile+commitSha; exact fields equal, timings re-measured).
- 4he-binding-full-pipeline: to provenance-acknowledged-floor.json, per docs/audits/2026-08-30-tier-a-producers-status.md.
- Baseline 49 -> 40 on my branch (6 mine + 3 already drained on main). Expect a merge conflict with PR #20787 on provenance-missing-baseline.json: take the union of removals.
- chi-helium-3-h9 / chi-tritium-h9: rebuilding from scratch, about 12 min per partition now (recorded 353 s total), so hours.

### 2026-12-27 23:20Z — second sibling
- The four >1 h re-runs (one-density-three-radii, leray-dss-galerkin-search, binding-scale-tl, gg-ntower) were stopped when the container idled, with no result. Still open; each needs a run longer than 1 h.
- PR 20804 (public-release thread) took the Not-tried slice; its provenance baseline conflicts with PR 20787: take the union of removals.

### 2026-12-28 02:40Z — H9 caches not done (thread "Drain public release and backlog epics")
The from-scratch rebuild of chi-helium-3-h9 / chi-tritium-h9 was stopped with the container session at 5/30 partitions (about 27 min wall); files restored from git, nothing committed. per_irrep_pole_atom.py on PR #20804 already stamps provenance, so a full run (`load_or_build_chi_atom(2,1,"helium-3",q)` and `(1,2,"tritium")` after deleting each cache) drains both; it needs several hours per atom on 4 cores and should be run where it cannot be stopped. Not claimed by me any more.

## 2026-12-28T05:31:23Z — PR #20804 merged (thread "Drain public release and backlog epics")
My commits for this bean are on main.

## 2026-12-29 note (slice 4)
witness_provenance_audit --strict is red on main fad554921d with 1 NOT_A_PRODUCER: probes/markov-trace-two-row-tower.witness.json -> markov_trace_two_row_tower_probe.py, which writes only to --out (no witness name in source). Options: scriptFile to the collect script plus a witness-name mention, or a declared multi-run producer. Not changed here.
