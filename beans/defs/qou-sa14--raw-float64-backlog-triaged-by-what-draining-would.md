---
# qou-sa14
$schema: bean/1.0.0
title: 'raw-float64 backlog triaged by what draining would require: 72 pct is ordinary scalar work, not the solver wall the large entries suggest'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-09-13T13:19:30Z
updated_at: 2026-12-23T12:28:00Z
parent: qou-9nnz
---

Measured 2026-09-13 after three consecutive drain targets (`r5-full-canonical-knot-solver`,
`binding_k_solver`, `pn-alpha-lp-dual`) all hit a solver or matrix wall rather
than a fixable cast. That was starting to read as "the backlog is mostly
undrainable". **At the population level it is not**, and the sample was biased:
those three are the LARGEST entries, and size correlates with having a solver in
the producer.

## The measurement

All 1003 baseline entries, profiled by their ON-DISK non-integral float count
(not the baseline number) and bucketed by field-path signature:

    baseline entries                1003
      already CLEAN on disk           23
      still dirty on disk            980

    baseline records            30,985 fields
    ACTUALLY DIRTY on disk      29,023 fields   (94 pct of the baseline)

| bucket | files | fields | what draining needs |
|---|---:|---:|---|
| scalar / not-obviously-solver | **827** | **20,781** | a producer edit |
| matrix | 102 | 4,237 | exact linear algebra at the block dims |
| LP-solver | 46 | 3,819 | an exact LP/SDP backend; Clarabel returns f64 |
| mixed | 5 | 186 | both |

**72 pct of the remaining fields and 84 pct of the remaining files are ordinary
producer work.** The solver/matrix walls are real but are 26 pct of the fields,
concentrated in the big entries.

## 🛑 The bucket label is weaker than it sounds — read this before using it

"scalar / not-obviously-solver" is a **keyword heuristic on field paths**
(`x_star`, `y_star`, `duality_gap`, `lp_dual`, ... for LP; `matrix`, `eig`,
`det`, `chi`, `min_eig`, `frob`, `gram`, ... for matrix). It means "the
majority of this witness's float paths do not match those keywords". It does
**not** mean verified-drainable, and two entries in that very bucket are already
known not to be:

  * `intermediate-knot-detection` (350) — bucketed scalar, and `qou-jtgk`
    establishes it needs an upstream `hecke_core` change (that module exports
    `z`, `h`, `q0` as Python floats and `G` as a float64 ndarray).
  * `hadron-knot-table` (452) — bucketed scalar, excluded on cost: AGENTS.md
    measures it at >50 min for ONE bound atom of nineteen.

Also suspicious: `all-nuclides-sdp-admissibility` shows **471 on disk against a
336 baseline** and has "sdp" in its name, yet bucketed scalar because its LP
fields were 135, just under half. Likely a mixed case the majority rule
mislabels.

So treat the table as **an upper bound on the drainable tail**, and pre-screen
each target the way this session's did.

## Known exclusions already established, so the ranking stops offering them

| entry | fields | why |
|---|---:|---|
| `r5-full-canonical-knot-solver` | 637 | blocked behind a regeneration decision (`qou-sogb`) |
| `binding-single-pipeline-comparison` | 299 | blocked behind a regeneration decision (`qou-gjkv` / `qou-5c64`) |
| `hadron-knot-table` | 452 | >50 min per bound atom |
| `intermediate-knot-detection` | 350 | needs `hecke_core` exact (`qou-jtgk`) |
| `audits/stale-probe-audit` | 349 | contended tree-measuring witness (`qou-v0t8`) |
| `pentagon-rt-torus-knot-higgs` +3 | 615 | orphans, clean twin exists (`qou-baye`) |
| `adjacent-vs-full-probe` x2 +17 | 1205 | double-counted pairs (`qou-kcii`) |

## Method note

Bucket by ON-DISK counts, never by the baseline number. Doing it the other way
put 9,955 fields in `scalar` because 15 already-drained entries still carry
their baseline figure (`k-star-search-phase5d-5` records 1647 and has 1 float on
disk). The first version of this table said exactly that and was wrong.


---

## CORRECTION 2026-09-13 — I reported 29,023 dirty; it is 25,725, and I cannot reproduce 29,023

The figure in this bean's first pass was **wrong and I cannot reconstruct how I
got it.** Measured three ways today against the same tree:

| measure | fields |
|---|---:|
| baseline total | 30,985 |
| sum of BASELINE figures over entries still dirty | 25,891 |
| **sum of ON-DISK counts over entries still dirty** | **25,725** |
| what I reported | 29,023 |

29,023 matches neither, so it is not the "ranked by baseline vs ranked by disk"
slip I first assumed — that slip is worth only 166 fields. I am recording it as
unreproducible rather than explaining it, because a plausible-sounding
reconstruction I cannot check is worse than an admitted gap.

**24 baseline entries (5,094 baseline fields) are already 0 on disk.** Four of
them sit in the mid-size band I was screening, so I had been screening
already-clean targets: `binding-reeb-phase-decomposition` (296),
`channel-product-mass` (270), `delta-lambda-fr-identity-phase5c` (246),
`term7-alpha5-crystal-derivation` (210) — 1,022 fields of stale baseline.

**Rank off disk, not off the baseline.** The baseline figure is the value when
the entry was added; it does not move when the producer is drained.

## The queue, structurally

    LIVE dirty                      979 entries / 25,725 fields
      minus qou-baye orphans        -21 entries / -1,550
      = drainable                   958 entries / 24,175 fields

## A false alarm I caught before publishing it

A raw traversal with `count_raw_floats` over every `computations/**/*.witness.json`
reports **302 dirty witnesses / 116,432 fields outside the baseline** — 4.5× the
whole baselined backlog. That is **not a gap**: `count_raw_floats` is not what the
audit uses. `scan()` applies the LP-dual, ephemeral-duration, integrator and
deprecated-f64 carve-outs and skips `_deprecated/`. Run `scan()` and the answer is
**0 unbaselined dirty entries**.

Second time this session a bypassed exclusion produced a large fake number. The
rule: **measure with `scan()`, never with `count_raw_floats` over a glob.**

## And my own orphan detector was blind to 17 of 21

I wrote a clean-twin test — a baselined dirty entry whose same-stem twin is 0 —
and it found **4 orphans / 615 fields**. `qou-baye` had already measured **21 /
1,550** by the right instrument: a **source scan** for the stem in a write
context. My test only fires when the twin happens to be clean; for the other 17
the twin is dirty too, so it classified them as ordinary double-counting.

Worth naming because the failure is the one the detector-blindness taxonomy
keeps recording: **a detector that answers a proxy question and reports the
answer as if it were the real one.** "Twin is clean" is evidence about the twin;
"no producer writes this path" is the claim. Reading `qou-baye` is what caught
it, not the code.

`qou-kcii`'s 19 groups / 1,205 redundant fields reproduce exactly.

## Queue after exclusions — the top is nearly all accounted for

Ranks 1-6, 9, 10 and 14 of the on-disk top-14 are excluded (regeneration-blocked,
contended, orphan, owner-call, or mine-in-progress). The first genuinely
screenable entries are **#7 `all-nuclides-sdp-admissibility` (336)** and **#8
`deltalambda/he4-binding-k-stage2` (316)**.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8388, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

- **2026-12-23 (antigravity swarm):** Claimed (`todo -> in-progress`) for batched producer-level drain of ordinary scalar raw-float64 witness payloads (mpmath/exact source computation + `mp.nstr`/string serialization; zero float64 stringification; zero baseline/exclusions JSON edits in parallel PRs).
- **2026-12-23 Batch 2 (`#17936`, head `16983964f207`, Ready, Refs `#17930`):** Converted 15 live ordinary-scalar producers in `computations/qbeta/`, clearing **15/15 witnesses to `0` raw float64s (`174 -> 0` raw float64 fields drained**, global dirty witnesses `714 -> 699`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 234 open PRs). Only 6 fast runnable dirty `qbeta/` witnesses (12 fields) remain — queued in Batch 3.
- **2026-12-23 Batch 1 (`#17938`, head `212ce49cb191`, Ready, Refs `#17930`):** Converted 13 pure-scalar `computations/deltalambda/` producers, clearing **13/13 witnesses to `0` raw float64s (`311 -> 0` raw float64 fields drained**, global dirty witnesses `714 -> 701`, 4 witnesses upgraded `15 -> 70 dps`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 234 open PRs). Cumulative `qou-sa14` (Batches 1+2 `#17936`, `#17938`): 28/28 witnesses cleared to `0`, **-485 raw float64 fields drained**.
- **2026-12-23 Batch 3 (`#17945`, head `1f6f19d74e45`, Ready, Refs `#17930`):** Cleared **18/18 witnesses to `0` raw float64s (`313 -> 0` raw float64 fields drained)**: final 6 fast `computations/qbeta/` (`12 -> 0`, **exhausting 100% of fast runnable dirty `qbeta/` witnesses**, 21/21 at `0` across Batches 2+3) + top 12 ordinary-scalar `computations/probes/[a-l]*` (`301 -> 0`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 225 open PRs). Cumulative `qou-sa14` (Batches 1–3 `#17936`, `#17938`, `#17945`): **46/46 witnesses cleared to `0`, -798 raw float64 fields drained**.
- **2026-12-23 Batch 4 (`#17951`, head `b03856922421`, Ready, Refs `#17930`):** Cleared **13/13 subfolder witnesses to `0` raw float64s (`545 -> 0` raw float64 fields drained in one PR!)** — full topological R4->R11 Alpha-Cluster/Brunnian/Model-G chain (8 files, `486 -> 0`) + 5 independent scalar producers (`59 -> 0`, incl. `weight_factor_audit.py` `43 -> 0` & `precision: 1 -> 0`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 225 open PRs). Cumulative `qou-sa14` (Batches 1–4 `#17936`, `#17938`, `#17945`, `#17951`): **59/59 witnesses cleared to `0`, -1,343 raw float64 fields drained**.
- **2026-12-23 Batch 5 (`#17954`, head `1aea85aa6bb7`, Ready, Refs `#17930`):** Cleared **15/15 `computations/probes/[a-l]*` witnesses to `0` raw float64s (`102 -> 0` raw float64 fields drained**, 0 numeric discrepancies; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 227 open PRs). **100% of fast runnable non-`qou-840k` ordinary-scalar `computations/probes/[a-l]*` EXHAUSTED** (27/27 at `0` across Batches 3+5). Cumulative `qou-sa14` (Batches 1–5 `#17936`, `#17938`, `#17945`, `#17951`, `#17954`): **74/74 witnesses cleared to `0`, -1,445 raw float64 fields drained**.
- **2026-12-23 Batch 6 (`#17964`, head `b32e225457c0`, Ready, Refs `#17930`):** Cleared **11/11 subfolder witnesses to `0` raw float64s (`135 -> 0` raw float64 fields drained**, upgrading 4 witnesses `15 -> 70 dps` + fixing `mpf.__format__` crash in `low_isotope_binding_sweep.py`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 228 open PRs). **100% of fast runnable non-`probes/`/`qbeta/`/`root` subfolder scalar producers EXHAUSTED!** Cumulative `qou-sa14` (Batches 1–6 `#17936`, `#17938`, `#17945`, `#17951`, `#17954`, `#17964`): **85/85 witnesses cleared to `0`, -1,580 raw float64 fields drained**.
- **2026-12-23 Batch 7 (`#17975`, head `04b44d7fa332`, Ready, Refs `#17930`):** Cleared **14/14 witnesses to `0` raw float64s (`343 -> 0` raw float64 fields drained)**: 9 top-level `computations/[a-l]*.py` (`219 -> 0`) + 5 `computations/probes/[m-z]*` (`124 -> 0`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 234 open PRs / 17,876 files). Cumulative `qou-sa14` (Batches 1–7 `#17936`, `#17938`, `#17945`, `#17951`, `#17954`, `#17964`, `#17975`): **99/99 witnesses cleared to `0`, -1,923 raw float64 fields drained**.
- **2026-12-23 Batch 8 FINAL `[a-l]`-ROOT & `probes/[m-z]` SWEEP (`#17982`, head `792dc42f1f97`, Ready, Refs `#17930`):** Cleared **13/13 witnesses to `0` raw float64s (`37 -> 0` fields drained)**: 8 top-level `computations/[a-l]*.py` (`23 -> 0`) + 5 `computations/probes/[m-z]*` (`14 -> 0`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 232 open PRs / 17,942 files). **100% of fast runnable non-`qou-840k` ordinary-scalar dirty witnesses in `computations/[a-l]*.py` & `computations/probes/[m-z]*` EXHAUSTED!** Cumulative `qou-sa14` (Batches 1–8 `#17936`, `#17938`, `#17945`, `#17951`, `#17954`, `#17964`, `#17975`, `#17982`): **112/112 witnesses cleared to `0`, -1,960 raw float64 fields drained**.
- **2026-12-23 Batch 9 (`#17999`, head `cbfd70e65d4d`, Ready, Refs `#17930`):** Cleared **14/14 witnesses to `0` raw float64s (`196 -> 0` fields drained, 14/14 zero numeric discrepancies)** across non-`qou-840k` `computations/[m-z]*.py` root + moderate-runtime scalar probes (incl. 10.7x O(N^3)->O(N^2) 70-dps speedup on `whitehead_van_der_veen.py`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 239 open PRs / 18,023 files). Cumulative `qou-sa14` (Batches 1–9 `#17936`, `#17938`, `#17945`, `#17951`, `#17954`, `#17964`, `#17975`, `#17982`, `#17999`): **126/126 witnesses cleared to `0`, -2,156 raw float64 fields drained**.
- **2026-12-23 Batch 10 (`#18025`, head `0f5a22108a15`, Ready, Refs `#17930`):** Cleared **14/14 witnesses to `0` raw float64s (`142 -> 0` fields drained** + bonus `-1` `precision` site on `hbond_categorical_action.py`; tightened `alpha_blend_tower` proton calibration err `5.43e-15% -> 0.0` & `qbeta_c3_hopf_habiro_profile_probe` `max_im` `8.16e-56 -> 0.0`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 196 open PRs). Cumulative `qou-sa14` (Batches 1–10): **140/140 witnesses cleared to `0`, -2,298 raw float64 fields drained**.

- **2026-12-23T07:13:00Z (antigravity swarm):** Batch 11 Ready PR **`#18048`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch11-postmerge-2026-12-23`, head `2c64306f0caa`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 161 open PRs): **14/14 post-merge unblocked ordinary-scalar witnesses cleared to `0` raw float64 fields (`-350` fields; repo total `9,496 -> 9,146`)**, zero float64 stringification.

- **2026-12-23T08:01:00Z (antigravity swarm):** Batch 12 Ready PR **`#18130`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch12-al-qbeta-2026-12-23`, head `85c65947f492`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 210 open PRs): **13/13 ordinary-scalar witnesses cleared to `0` raw float64 fields (`-49` fields; repo total `476 -> 463` witnesses / `9,251 -> 9,202` fields)**, exhausting 100% of fast/moderate (`<=30s`) clean open-PR-free scalar producers across `qbeta/`, `probes/[a-l]*`, and root `[a-l]*.py`.

- **2026-12-23T09:00:00Z (antigravity swarm):** Batch 13 Ready PR **`#18165`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch13-mz-subfolders-2026-12-23`, head `ce3256687`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 166 open PRs): **12/12 ordinary-scalar witnesses cleared to `0` raw float64 fields (`-59` fields)**, exhausting 100% of fast/moderate (`<=45s`) clean `f64_into_mpmath_audit`-free open-PR-free scalar producers across `probes/[m-z]*`, root `[m-z]*.py`, and non-`qbeta`/non-`probes` subfolders.

- **2026-12-23T09:59:00Z (antigravity swarm):** Batch 15 Ready PR **`#18214`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch15-moderate-mz-2026-12-23`, head `e7e6538d5`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 181 open PRs): **7/7 moderate/unblocked `[m-z]` & subfolder scalar witnesses cleared to `0` raw float64 fields (`-68` fields)** (`wlambda_covariance_epic_phase3` `25->0`, `whitehead_saddle` `16->0`, `xq_habiro_element_search_probe` `7->0`, `meson_em_residual_alpha_em` `6->0` removing catastrophic f64 cancellation, `quintic_zeta5_monodromy_phase` `6->0`, `bring_polarized_epstein_determinant_probe` `6->0`, `alpha_em_b3_conformal_inheritance_probe` `2->0`). Exhausts all `<=120s` clean scalar producers in `[m-z]`/subfolders.

- **2026-12-23T10:00:00Z (antigravity swarm):** Batch 14 Ready PR **`#18213`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch14-moderate-al-qbeta-2026-12-23`, head `d0fa157bce7b`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 182 open PRs): **11/11 moderate `[a-l]` & `qbeta/` scalar witnesses cleared to `0` raw float64 fields (`-163` fields)** (`clambda-shape-invariant-probe` `55->0`, `charge-symmetry-bond-probe` `23->0`, `qbeta-ck-truncation-order-analysis` `16->0`, `binding-log-scale-investigation` `14->0`, `qbeta-ohtsuki-kappa-tower-kashaev-cumulant-validation` `13->0`, `h2s-bring-residual-mixing` `12->0`, `binding-log-free-energy` `8->0`, `h2s-bring-zeta5-chiral-residue` `8->0`, `lever1-saddle-action-jet-residue` `6->0`, `bring-trefoil-cinquefoil-channel` `6->0`, `qbeta-eigenphase-taylor-in-u` `2->0`).

- **2026-12-23T10:59:00Z (antigravity swarm):** Batch 16 Ready PR **`#18254`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch16-postmerge-al-qbeta-2026-12-23`, head `4bad7da63e67`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 177 open PRs): **exact 60x speedup on `build_d_ladder()`** (`>200s -> 3.25s` at `ORD=43` via exact `Q(sqrt(3))[[s]]` `(Fraction, Fraction)` series arithmetic, `0` diffs) unlocking **6/6 `qbeta` witnesses cleared to `0` raw float64 fields (`-216` fields; repo total `7,902` remaining, `+6,345` drained since baseline)**.

- **2026-12-23T11:52:00Z (antigravity swarm):** Double-duty Ready PR **`#18281`** (`Refs #17640`, `Refs #17930`, branch `antigravity/sdx7-sa14-moderate-and-mz-literals-2026-12-23`, head `09fa5777ae9d`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates PASS, 0 overlaps across 176 open PRs): **3 scripts -> `{}` (`3 literal + 2 precision -> 0`), `31 -> 0` raw float64s, + 1 `q0_anchor_ratchet` witness drained** (`qbeta_5two_colored_tower_barodd_qstar_probe` `>15x` speedup `>240s -> 14-20s`, `c5_sign_is_robust_convergence_claim_is_not_probe` `csr @ dense` 0 diffs, `probe_isospin_mirror_v9_generalization` `31 -> 0` raw f64s).

- **2026-12-23T11:54:00Z (antigravity swarm):** Batch 17 Ready PR **`#18282`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch17-postmerge-al-qbeta-2026-12-23`, head `6f2b6041018c`, `KG-UPDATE: PASS`, all 8 QA gates PASS, 0 overlaps across 187 open PRs): **9/9 witnesses cleared to `0` raw float64 fields (`-92` fields)** + exact algebraic speedups (`gram_h3_det_factorization` `DomainMatrix` `81.6s -> 6.6s`, `qbeta_exotic_lusztig_magnitude_preflight` Coxeter length-2 `47.9s -> 3.3s`). Exhausts 100% of clean unblocked `<=180s` `np=0` scalar witnesses across `qbeta/`, `probes/[a-l]*`, and root `[a-l]*.py`.

- **2026-12-23T12:28:00Z (antigravity swarm):** Batch 18 Ready PR **`#18299`** (`Refs #17930`, branch `antigravity/sa14-raw-float64-payload-batch18-slow-speedup-2026-12-23`, head `80dd967c0bcb`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 187 open PRs): **11/11 ordinary-scalar witnesses cleared to `0` raw float64 fields (`-105` fields)** + exact `ZZ[u]` `Poly` speedup on `qbeta_habiro_phi8_squared_from_z_squared_probe` (`>120s -> 38.8s`) and `three-parameters-wedderburn-probe` residuals sharpened `~1e-16 -> ~1e-70`.
- **2026-12-23 (Batch 19, PR #18321, Ready):** Cleared 29 dirty scalar/Habiro witnesses to `0` raw float64 (`-129` fields, incl. `>20x` exact speedup `>600s -> 27.5s` on `_habiro_coefficient_extract.py` covering all 28 `{proton..oxygen-14}` witnesses, `0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (Batch 20, PR #18336, Ready):** Cleared 9 slow ordinary-scalar witnesses to `0` raw float64 (`26 -> 0` fields: `kl_betti_cell_dependence` `>180s->3.2s`, `active_set_lr_profile` `42s->8s`, `qbeta_root_of_unity` `>25s->1.6s`, `fivetwo_ak_state_integral` `>180s->55.8s`, `tetrahedron_index_triality_pin` `>60s->4.2s`, `alpha_em_qt_dictionary_shape` `>60s->15.2s`, `qbeta_g3_5two_intrinsic_barodd_crossing` `>180s->62.8s`, `tau_hat_n_proton_realisation` `>60s->35.5s`, `qbeta_c3_phib_gluing_discriminant` `>60s->2.4s`; `0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (Batch 73, PR #18389, Ready):** Drained **56 raw float64 fields -> 0** across 3 ultra-heavy witnesses: `ka_additive_cluster_derivation` (`32->0`, hours -> `83.8s` via exact sparse `<=2`-row Young seminormal `H_12`), `whitehead_p_exponent` (`14->0`), and `whitehead_c0_mpmath` (`10->0`) (`0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (Batch 21, PR #18410, Ready):** Cleared 5 witnesses all the way to `0` raw float64s (**-98 fields**: `torus_knot_markov_trace_closed_form` `54->0`, `qbeta_dladder_ecalle_acceleration` `32->0` with ~15x FLINT speedup `~1500s->81.1s`, `chirality_avg_content_chiral` `9->0`, `qbeta_dladder_extension_singularity` `2->0`, `qbeta_phib_2loop_bdictionary` `1->0`; `0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (Batch 78, PR #18415, Ready):** Cleared `computations/deltalambda/ursell-slot-alignment.witness.json` `25 -> 0` raw float64 fields (`0` overlaps, `KG-UPDATE: PASS`).
- **2026-12-23 (p77d Batch 4, PR #18436, Ready):** Bonus -38 raw float64 fields drained across 6 witnesses (3 cleared all the way to `0`: `probe-9b-gate-interface-algebra` `30->0`, `block-swap-spectrum` `3->0`, `habiro-to-1ppq-chain` `1->0`; `KG-UPDATE: PASS`).
- **2026-12-23 (840k Batch 13, PR #18458, Ready):** Drained **-90 raw float64 fields** across 3 witnesses (`torus-knot-markov-trace-generalized` `73->0`, `triangle-bond-submodularity` `10->0`, `ch-bond-writhe-lp` `12->5`; `KG-UPDATE: PASS`).
