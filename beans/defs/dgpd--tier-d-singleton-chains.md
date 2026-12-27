---
# dgpd
$schema: bean/1.0.0
title: 'Tier D: singleton chains — per-compute authoring (the bulk)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-18T21:00:00Z
updated_at: 2026-12-15T13:00:00Z
parent: dgap
---

Parent dgap. 1233 production witnesses, each with its own producer. This is the irreducible
bulk and it does NOT parallelise mechanically: a chain is only honest if its author
understands that specific compute.

Suggested sequencing: by domain cluster (qbeta/, deltalambda/, alpha_em/, substrate/), each
taken by an agent already loaded on that domain, rather than by a single sweep. List a tier:
  python3 computations/audits/derivation_gap_categorize.py --tier D-singleton

ANTI-LAUNDERING: do not author a chain for compute you have not read. A chain asserting a
trust_basis it cannot support is worse than no chain — it converts an honest gap into a false
claim of provenance.


## 2026-12-03 — re-parented (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-trd0` -> `dgap`. This bean's own body says "Parent dgap", and `dgap` (the derivation-chain drain feature) is its tier programme; a task under a feature is a legal parent. No content change.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 Derive N26 thread (short end)
Local commit a03ed530d14 (branch claude/dgpd-short-chains-2026-12-19, not pushed: this session pushes only claude/project-thread-z5xvy2; carried there after PR 14243 merges). Patch: /mnt/project-files/dgpd-short-chains/.
Chains: delta-q-h-bracket-identity (Lean-proven general k), interface-quadratic-identity (Lean TwoRoutes.averaged_crossing_squared_scalar; excludes the measured extremal-R comparison), weak-symmetric-normalization-value (factorisation only; conjecture not promoted), delta-lambda-dim-weight-proof (Burnside; Lean n=3..6), delta-lambda-sign-rule-proof (Macdonald I.1.5). Validator: all five pass.
Tool fix: derivation_gap_categorize.py now imports the validator's SCRIPT_REGEX; its own regex was case-sensitive and kept trailing punctuation, so "script: foo.py." counted as unbacked. D-singleton 1794 -> 1788.
Skipped: binding_ghost_gram_quadratic.py (float64 exploratory on the old Gram, not a clean derivation).
2026-12-19 06:45Z: second local commit on the same branch: chains for cyclotomic-boundary-certificates (Lean boundary n<=20; D(n)->P_n Lean-derived only n<=9) and cyclotomic-boundary-cumulant-integrality (Billey-Swanson test, one-sided). D-singleton 1788 -> 1786. Skipped as not chainable honestly: quintic_zeta5_monodromy_phase.py (numerology targeting an observed angle), z2bn_prolongation_qdifference_constraint.py (exploratory).

- 2026-12-19 13:50Z (thread N26): ninth chain s4-genus3-competitor-fermat (exact Z[i]; Klein side cited). D-singleton 1775 -> 1774 on current main. PR 15872 head a15869164c9; all three pre-merge checks clean, handed to merge steward. Skipped markov_identity_symbolic_probe (superseded atom_braid_word_3A) and h4_markov_character_decomposition (self-described duplicate of h4_markov_weights_closed_form).

- 2026-12-19 14:20Z (thread N26): five more chains committed locally, held until PR 15872 merges (patches in /mnt/project-files/dgpd-short-chains/): s4-marked-pair-obstruction, s4-genus3-pencil-infinite-family, ocneanu-parameter-is-fibre-qdim (identity only), form-stabilizer-genericity-su3-routes, state-space-natural-three-sym2-gate. D-singleton 1774 -> 1769.

## 2026-12-27 thread "Drain stability epic, second sibling" (PR #20787 part 3)
Landed the five unlanded N26 patches from /mnt/project-files/dgpd-short-chains/ (ocneanu-parameter-is-fibre-qdim, form-stabilizer-genericity-su3-routes, s4-genus3-pencil-infinite-family, s4-marked-pair-obstruction, state-space-natural-three-sym2-gate). Each producer and witness exists on main; each chain is derived steps plus one script-cited step. derivation_gap_categorize: D-singleton 2194, C-family 34, E-orphan 374. The bean stays open: 2194 singletons remain.
