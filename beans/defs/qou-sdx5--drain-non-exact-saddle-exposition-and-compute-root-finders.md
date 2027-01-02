---
# qou-sdx5
$schema: bean/1.0.0
title: 'Drain non-exact saddle exposition (Lean docs, paper) and compute root finders'
status: todo
type: task
priority: low
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2027-01-02T00:50:00Z
parent: qou-sdx0
---

Baseline at introduction: 42 Lean files with saddle docstrings saying numerically / ≈ / measured / truncated (88 lines), 8 paper files stating a saddle with a decimal, 82 compute scripts locating saddles with a root finder (214 calls). Many are values not locations, or probes checking an exact point; each should cite the exact form or say why a number is the right output. First easy one: WhiteheadSaddleClausen says the saddle was validated numerically though whiteheadFunctional_le proves y = π/4. Re-run scripts/saddle-exactness-audit.py --rebaseline after each drain.

2026-12-04: WhiteheadSaddleClausen now cites the exact critical point instead of 'validated numerically'; FiveTwoEnvelopeInstance's grid decimal gone (sdx2). Saddle Lean baseline 42 → 41 files.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 claimed (thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). scripts/saddle-exactness-audit.py on 893b683db6: Lean 6 files / 26 hits, paper 7 / 7, compute 65 / 190 (at introduction 42, 8, 82).

2026-12-22 (thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): ten 5_2 probes now take the roots of rational polynomials from exact_algebraic; re-run, no value moved. The compute gate was red on main (3 files); one is drained, two are excluded with a reason, and one paper hit is excluded (a scattering length, not a saddle). Baselines after: Lean 6 files, paper 6, compute 54. Held for the next compute PR.

## 2026-12-22 slice merged, claim released
PR #17570 is on main. Ten saddle probes take their roots from the exact polynomial solver. Baselines after it: Lean 6 files, paper 6, compute 54. Still open: those.

- **2026-12-23 (antigravity swarm):** Claimed (`todo -> in-progress`) for batched drain of remaining `saddle-exactness-audit.py` compute scripts (replacing numeric saddle root-finders with exact algebraic roots / certified brackets; zero edits to Lean docs, paper prose, or shared baseline JSON in parallel PRs).
- **2026-12-23 Compute Batch 1 (`#17978`, head `390e6f46b7af`, Ready, Refs `#12609`):** Drained **9 compute scripts / 15 saddle-exactness hits** (`saddle-exactness-audit --scope compute`: `44/119 -> 36/104`, 8 files -> 0; 8/8 witnesses `max_rel = 0.000e+00`, all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 231 open PRs; zero `.lean` or `folio/` edits). Exhausts 100% of fast runnable open-PR-free algebraic/real-bracket saddle compute rootfinders (remaining 36 compute files triaged: 23 in open PRs, 4 historical-filename imports, 6 non-rootfinder exclusion candidates, 3 complex/slow/pre-crashing).

- **2026-12-23T06:52:00Z (antigravity swarm):** Compute Batch 1 PR `#17978` (9 compute scripts / 15 saddle hits drained) **MERGED** onto `origin/main`. Releasing claim (`in-progress -> todo`) since remaining items are Lean/paper docs or exclusion/open-PR items.

- **2026-12-23T11:01:00Z (antigravity swarm):** Post-merge Ready PR **`#18256`** (`Refs #17527`, `Refs #12609`, branch `antigravity/sdx8-rootfind-identify-saddle-batch2-2026-12-23`, head `d1555d06931d`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 177 open PRs): drained **19 non-exact hits** (`6 saddle-compute + 1 rootfind + 8 fit + 1 identify + 3 precision`) across 5 probes (`tetraplectic_nahm` `saddle-compute 6->0`, `which_functional` exact Kronecker LP `gap -> 0.0`, `wedderburn_sdp_extreme_point` spectral certificate, `qbeta_residue_followup_pslq_periods` Legendre CF, `regular_rep_modulus_spread` exact H_3(q) Wedderburn-Artin `1+1+2+2` error `6.5e-20 -> 2.3e-41` & `>120s -> 22.6s`). Exhausts 100% of fast/moderate genuinely drainable `rootfind`/`identify`/`fit`/`saddle-compute` targets.
- **2026-12-23 (Compute Batch 3, PR #18404, Ready):** Drained 11 `compute:rootfinder` hits across 6/6 files (`mu_kashaev_reading_probe`, `qbeta_5two_theorem3_shape_u_probe` [rigorous `flint.acb` Krawczyk ball], `qbeta_ohtsuki_kappa_vs_ck_direct_comparison` [`117s->7s`], `whitehead_saddle`, `qbeta_g3_5two_sector_prony`, `qbeta_substrate_meridian_branchpoint_probe`; `25/67 -> 19/56`, 0 diffs across 6/6 regenerated witnesses, `0` overlaps, `KG-UPDATE: PASS`).

## 2026-12-27 11:10Z claimed (thread "Prove TL normal forms are a basis", session https://claude.ai/code/session_0151ZZJzzBmrxzJFkLCriZmQ)
On main 3 scopes: Lean 6 files / 26 hits, paper 6 / 6, compute 21 / 60. Working the compute scope; skipping the two files in open PRs (borromean_kashaev_positive_sum_probe in #20017, qbeta_dladder_ecalle_phib_resummation in #15875). Plan: fix at source where an exact form exists, exclude with a checkable reason where the hit is not a saddle location (e.g. discrete argmax proved in Lean).

## 2026-12-27 11:40Z PR #20549 (issue #20548)
Tooling-only: 17 compute files excluded with checkable reasons (Kashaev discrete argmax proved in Lean, import name of a solver already on certified quartic roots, route36 crossing = real root of r^5-r^3+1, finite-set extrema, measured-data inverses, comments). Compute 21/60 -> 4/9. Paper gate was red on main (N28 row, ratios at q0, not a saddle) -> green. Baseline locks earlier drains (compute 54 -> 4 files, paper 6 -> 5). Remaining genuine: koide whitehead Dehn-filling Newton, v3_from_borel_poles Pade poles, two files in open PRs #20017/#15875; Lean 6 files/26 hits and paper 5 files still open. Bean stays open.

## 2027-01-02 00:50Z PR #20549 salvaged into main by Merge Train 18l (3f7a9cebd0, 15 non-saddle compute exclusions); PR closed. Claim released (in-progress -> todo). Still open: remaining genuine compute hits, Lean 6 files, paper 5 files.
