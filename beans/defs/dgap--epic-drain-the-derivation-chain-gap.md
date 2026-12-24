---
# dgap
$schema: bean/1.0.0
title: Drain the derivation-chain gap (tiered, 1299 actionable)
status: todo
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-18T21:00:00Z
updated_at: 2026-12-22T22:34:35Z
parent: qou-trd0
---

Program: docs/coordination/derivation-chain-drain-program.md
Tool:    computations/audits/derivation_gap_categorize.py  (re-run; do not quote stale numbers)

The validator reported ONE number (~2.6k after the #5269 recursive-scan fix). True but not
workable: it mixed QA-tool outputs, exploratory probes and production compute, which need
completely different work. Tiered by the work each witness actually needs:

  A audit-only  737  EXEMPT (landed) — declares auditOnly; chaining a sorry-counter's output
                     is a category error. Reported as its own `audit-only-exempt` bucket in
                     the summary line, never dropped (hiding a gap inside the measurement is
                     the exact defect #5269 fixed).
  B probe       287  exploratory scope-(a), low priority
  C family       66  ONE chain drains the whole family (audit matches producers by basename)
  D singleton  1233  per-compute authoring — the irreducible bulk
  E orphan      186  no producer on disk; provenance triage before any chain

ACTIONABLE = C + D = 1299.

Landed this pass: canonical_isotope_witness family chain -> 122 witnesses drained
(2630 -> 1746 computational-only, of which 762 moved to the exempt bucket).

Children: dgpc (tier C families), dgpd (tier D singletons), dgpe (tier E orphans).
DISCIPLINE: a chain that CITES is not a chain that DERIVES. A composition chain records
assembly + provenance; it does not make its inputs derived, and must never be described as
if it did. Authoring a chain for compute you do not understand is laundering.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-18 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.



Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: drain the derivation-chain gap (tiered, 1299 actionable)

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — re-measured (thread "Drain the stability backlog chores")

`computations/audits/derivation_gap_categorize.py` on main 70bd0e450f: 4,693 witnesses in scope, 222 backed, GAP 4,471. A audit-only 951 (exempt), B probe 1,127, **C family 17** (was 66), D singleton 1,808, E orphan 568. ACTIONABLE (C+D) 1,825.
The family tier has 5 families left: chi_at_q_inv_via_native_mpfr.py (8), witness_raw_float64_audit.py (3), chi_4he_via_rust_lossless.py (2), tarski_sign_certificates.py (2), dn2m_stage8_species_d_scored_probe.py (2). witness_raw_float64_audit.py is an audit, so its 3 belong in tier A: a categorizer gap, not a chain to write. The rest are compute chains, which this item's own discipline says only an agent who understands that compute should author ("a chain that CITES is not a chain that DERIVES"). So nothing here is mechanical for a chore lane; the C and D tiers stay with dgpc and dgpd.
