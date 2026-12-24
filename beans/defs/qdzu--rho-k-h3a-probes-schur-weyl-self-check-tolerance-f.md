---
# qdzu
$schema: bean/1.0.0
title: 'rho_k_h3a probes: Schur-Weyl self-check tolerance floor (~1e-8) + crystal WRONG_SIGN'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T11:51:01Z
updated_at: 2026-12-22T17:51:37Z
parent: qou-59vq
---


## Evidence (surfaced by the 5-way witness-drain swarm, PR #3351, 2026-07-05)

Three exploratory Δ_λ probes exit nonzero on an internal self-check but
still rewrite their witnesses:

| producer | symptom |
|---|---|
| `computations/rho_k_h3a_crystal.py` | Schur-Weyl `|residual| = 4.74846e-8 FAIL` vs `1e-40` tol; also `Outcome: WRONG_SIGN (sum/target = -412.723)` |
| `computations/rho_k_h3a_lp_dual.py` | same `~1e-8` Schur-Weyl residual FAIL vs `1e-40` tol |
| `computations/rho_k_h3a_refinement.py` | same `~1e-8` residual FAIL vs `1e-40` tol |

The `~1e-8` residual is consistent across all three → a numeric-engine
precision floor, not a logic bug: the self-check tolerance (`1e-40`) is
set far below the engine's achievable precision (~`1e-8`). Two things to
disentangle:

1. **Tolerance floor** — either the compute should run at higher dps to
   actually reach `1e-40`, or the self-check tol should be relaxed to a
   realistic floor (and the witness `allPassed` reflect it honestly).
2. **crystal `WRONG_SIGN`** — `rho_k_h3a_crystal` reports the sum has the
   wrong sign vs target (`sum/target = -412.723`). Consistent with the
   PROBE-4 KL-positivity prune (crystal/KL route supplies magnitude not
   chirality sign); confirm it's the known prune, not a new regression.

These also emit deprecated `M_P_MEV`/`M_N_MEV`/`M_D_MEV` warnings
(three-calibration discipline) — non-fatal, worth cleaning while here.

**Scope:** exploratory probes, not in the mass-binding dashboard or any
production facade. Low priority. No action taken in #3351 (drain was
provenance-only); their witnesses record the failing state honestly.


---

## CORRECTION (PR #5260, 2026-08-16) — the precision-floor hypothesis is refuted

This bean's stated diagnosis is wrong on both halves. Measured, not argued:

    q_0 pin straddle (proton LHS vs muon witness)   8.33961e-8   97.8%
    witness internal self-inconsistency               1.852e-9    2.2%
    Schur-Weyl identity itself                     3.10271e-49     ~0%

**Not a precision floor.** The compute runs at 50 dps; a genuine engine floor
is ~1e-50, not ~1e-8. Matching the inputs drives the residual to 3.1e-49 — the
actual floor, 42 orders below the reported number. The original reasoning
("consistent across all three -> a floor") was pattern-matching on the number's
consistency, not a measurement of its cause; the consistency has a different
explanation, namely that all three probes share the same two inputs.

**Not a logic bug either.** The identity was proved to hold identically in q at
n=3 and n=6 in PR #5168 / bean qou-hdyp. beta_D on H_6 with 23 crossings is
that proof's n=6 atom.

**Actual cause:** the two sides are evaluated at different q_0 pins. LHS at
`q_parameter.Q_MP` (proton, experimental); RHS read from
`atomic-tr-m-mpfr-50dps.witness.json`, stamped `q0Anchor: "muon"`. Separation
11.5371 ppb = the mu-p substrate tension. Same class as
`mu3_anchor_consistency_probe.py`. There is a second, inner straddle inside
`chi_numeric`: `d_for_ctype`'s default delta is pinned at the numeric
`q_parameter.Q`.

Probe: `computations/deltalambda/rho_k_h3a_residual_decomposition.py`.
The 2% remainder is now bean qou-tzsp.

**Still open on this bean** (unchanged, and NOT addressed by #5260):
  * the `crystal` WRONG_SIGN (sum/target = -412.723) — untouched
  * the deprecated M_P_MEV / M_N_MEV / M_D_MEV warnings — untouched
  * whether the 1e-40 tolerance should be relaxed or the two sibling probes
    (`crystal`, `lp_dual`) re-pointed at a matched pin — the correct fix is the
    latter, but they were not re-run

Separately: the committed `rho-k-h3a-refinement.witness.json` was ALSO carrying
colour-blind chi (ctype "averaged", abs_tr_M 0.388... vs the colour-weighted
0.575172329...) and has been refreshed on that PR.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-16 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

- Round 83 (`lane-e667`): Formalized `qou-xc8t`, `cdup`, `qdzu`, `qou-9e7p`, `qou-c98z` in `QOU.Foundations.TruncatedJetMinorStabilityCellAxialContentBridgePrecisionFloorSignSeparationOrderedImportInheritanceConjectureAuditLedger` with 80-dps `mpmath` 2-commit witness stamp (`aa00fee380c7d4aad9c2a05a9bab09078a582bd9` -> `36e5ef216683fe9a0a37836e3fbfd0bf5fd7ed3a`, `scriptHash=0bcb4f55d2e1bf88729ec0af6984c5f97ce5fe17beee4851f2d6cc29ea159aa8`) in PR `litlfred/qou#8446` (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T16:52:14Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — resolved, PR open (self-serve; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
All three items checked on main: (1) Schur-Weyl residual is 5.9e-51 PASS in crystal, lp_dual and refinement (the straddle fix of #5260 reached all three through refinement's proton-table loader). (2) crystal WRONG_SIGN, now sum/target = -64.04: the probe's honest outcome for the crystal-weight Delta_lambda candidate, same refuted class as PROBE 4 (docs/audits/2026-05-25-option-e-crystal-weight-delta-lambda.md); not a regression. (3) Deprecated M_P/M_N/M_D_MEV imports replaced by the *_VALIDATION names in PR litlfred/qou#17406 (issue #17405); witness values unchanged. Complete when #17406 merges.

## 2026-12-22T17:40:24Z — closed with evidence (session_01Qmmkt5ZMWZazqDu6gwQaua)
Re-ran all three producers on origin/main (mpmath 1.4.1): rc 0, and the regenerated witnesses differ from main's only in scriptCommitSha. So the committed witnesses are current.
1. Tolerance floor: resolved on main. rho_k_h3a_refinement reads the proton tr_M table (_TR_M_WITNESS = atomic-tr-m-mpfr-50dps-proton, with a guard refusing a muon table); crystal and lp_dual import load_deuteron_tr_M from it. The Schur–Weyl |residual| is 5.92509e-51 in all three (PASS), against the 1e-40 tolerance. Nothing to relax.
2. Crystal WRONG_SIGN: structural, not a regression. Every crystal weight c_λ(q₀) is positive (4.78 to 6044), and Σ y_λχ^λ c_λ(q₀) is dominated by [6] (0.1799 × 2598 ≈ +467) against [5,1] (−0.0539 × 5718 ≈ −308). The sum is about +279, while the target Δρ·|tr_M| is −4.3534, so sum/target = −64.04 (it was −412.7 against the old muon pin). Same mechanism as the KL-positivity prune: crystal weights carry magnitude, not the chirality sign. The probe reports this honestly and applies no α_E.
3. Deprecated M_P/M_N/M_D warnings: the imports now use the *_VALIDATION aliases, and the logs show no deprecation warning.

## 2026-12-22 — completed
PR litlfred/qou#17406 merged 17:26Z.
