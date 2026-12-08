---
# qou-lsvj
$schema: bean/1.0.0
title: 'avol B_vol=a_V*A red-team: DERIVED-parameter-free tag is dishonest (contradicts own 2026-08-08 deprecation banner)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-22T19:38:38Z
updated_at: 2026-11-24T09:20:56Z
parent: qou-q4oa
---

Read-only adversarial audit. Doc: docs/audits/2026-08-22-avol-binding-redteam.md

FINDING: a_V = E0*ln(1/W_free) = E0*ln([3]_q!) = 7.5836 MeV/nucleon (mpmath, proton pin). No continuous fit (E0, W_free both forced), BUT >=3 discrete post-hoc knobs: (1) surprisal ln(1/W) chosen over linear (1-W) because it lands near 8 (linear=3.5); (2) unnormalized weight called a 'surprisal' though Sum W != 1; (3) x A all-knots packaging added AFTER single-partition E_gate broke at A>=24. Postdiction of the ~8 MeV/A plateau. Incoherent at A=1 (free nucleon gets 7.58 MeV binding, B_AME=0). Off the tr_M chain.

VERDICT: derived-candidate-near-match / postdiction-analogy. NOT genuine parameter-free derivation.

DASHBOARD TAG DISHONEST: mass_binding_dashboard.py line 779 tags B_vol 'DERIVED parameter-free' while lines 92-126 of the SAME file carry a 2026-08-08 deprecation banner saying B_vol 'has no basis in the derivation chain' and 'Removed from the dashboard'. Also fails the file's own DERIVED def ('through the Markov trace') and is absent from its own provenance table (line 671-679). Live self-contradiction on main.

Already assessed (in-file banner + probe's own honest verdict lines 245-254 + beans qou-78pt, qou-qlma) -> do NOT re-declare open. LIVE action = hygiene: reconcile code+legend with the 2026-08-08 deprecation (remove or demote DERIVED->EXPLORATORY). Not done here (read-only).

## Progress (PR #8452)
- Formalized in `folio/quantum-observable-universe/lean/QOU/Eightfold/PolarizationArgumentDiscardDecayWindowFractionSurprisalVolumeTermStepUnitDomainWallDilution.lean` (wired in `QOU.lean`).
- 80-dps numerical witness stamped in `computations/probes/qou_10v9_k6is_kh7e_lsvj_mumr_qjh8_probe.witness.json` (`Commit 1` = `ffa2d78ef5414a49bba12e0efccca6fbb72626d5`, `HEAD` = `078aa49b3db67c82ebbd4ebd6bd00b088ab2f9d9`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8452, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — paper-structure drain (https://claude.ai/code/session_01Qmmkt8R1YXFpKDbBiKB3hh)

B_vol legend row now DEPRECATED on main. Same defect one row up: B_gate legend still says 'Parameter-free … no fit' / 'parameter-free nuclear SATURATION scale' though the file's 2026-08-08 banner deprecates B_gate too. Corpus-derived fix proposed.

Report: docs/audits/2026-11-21-paper-structure-bean-drain.md on branch claude/paper-structure-drain-2026-11-21.

Ruling check: the dashboard is EXPLORATORY and B_gate/B_vol are deprecated; whether its trace is the two-term Lagrangian trace was not checked and does not affect the legend finding.

Fix applied on owner card (2026-11-21) in PR #8825 (branch claude/paper-structure-drain-2026-11-21). Close when it merges.

Closed via post-merge reconciliation: landed on origin/main in PR #8825 (eff74b7212b).
