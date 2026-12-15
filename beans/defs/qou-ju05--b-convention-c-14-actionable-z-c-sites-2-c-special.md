---
# qou-ju05
$schema: bean/1.0.0
title: 'B (convention C): 14 actionable z_C sites + 2 C-specialised closed forms'
status: scrapped
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-25T16:31:28Z
updated_at: 2026-12-15T12:33:19Z
parent: qou-cdx1
---

## Result 2026-08-25 (PR #5767): 14 -> 11, and 11 is the FLOOR for a mechanical drain

Migrated 3: `lepton_tower_core.markov_z` (the one genuine live producer; now
delegates to the canonical definition rather than holding a second copy),
`pauli_young_spin_isospin_delta_lambda_probe` deuteron block, `probes/probe_alpha`.

The remaining 11 are **not a queue**:

- **9 in the qbeta/decay cone — z-swap FORBIDDEN, not merely unreviewed.**
  `QOU.QBeta.decayLadder_zC_threeRow_ne_zero` (sorry-free) makes the C-frame
  ladder and the mass channel's two-row forcing mutually exclusive. Needs the S1
  re-derivation (`qou-cds1`). Substituting z_D is invalid, not cheap.
- **1 adjudicated**: `probes/markov_reduction_h3_to_h4_verify.py` documents in its
  own header that it is deliberately left in C + float64 as the historical record
  the Lean docstring cites, with a live both-conventions companion. The detector's
  actionable flag is a FALSE NEGATIVE on `deliberate`.
- **1 needs re-derivation**: `deltalambda/mirror_split_milnor_one_third_probe.py`
  carries three C-specialised closed forms (sqrt(q0), q0**1.5) beside its z.

So the detector's ACTIONABLE count overstates the drainable surface. Treat it as
an alarm, not a work queue.


## Merged-tree state 2026-08-25: 9 actionable, and braid-registry retired

Post-merge the count is 9 (main's work removed 2 more and added a
'BLOCKED on C by design (registry)' bucket that formalises the distinction).

Additionally retired `computations/braid-registry/` -> `_deprecated/`: 269 JSON
records, 268 carrying z_markov = 0.4993200830735895 at q = 1.11 — which is C
evaluated at a rounded q that is NEITHER pin, so not even C's value at a real
anchor (z_C at the proton pin is 0.49932033418369445). Dead producer, zero
readers. Changes no detector count (the audit is AST-over-*.py; these are JSON)
— the risk it closes is the next person to grep the corpus for a C value and
conclude axis B reopened. Found by the sibling on PR #5765, verified here first.

CORROBORATION: their bean qou-lp5d reaches this bean's 'unmigratable by
substitution' conclusion by symbolic measurement — z_C is bar-EVEN, z_D is
neither, and ord(z - 1/2) at q=1 is 2 for C against 1 for D — where this bean
argued it from decayLadder_zC_threeRow_ne_zero. Two independent routes.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8357, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.



## 2026-12-15 — re-measured (milestone drain qou-sfms, batch A, theme card 'convC' option A)
Measured on main a9aa42ae43 (2026-12-15): scripts/convention-c-producer-audit.py → 18 actionable convention-C Markov-parameter sites (11 sites/9 files exploratory probes, 6 sites/6 files computations/qbeta blocked on qou-cds1, 1 site/1 file live producers; 137 deliberately C-named comparison sites not counted); scripts/convention-c-witness-audit.py → 2 witnesses (ak-lp-dual-face, 129 dead-block entries; y-lambda-macdonald-telescope, 14 half-integer-power expressions); scripts/convention-c-value-audit.py → 51 C-sqrtvar sites.
The residue is tracked on qou-wgta. This bean's own open items were not verified closed, so its status is unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua



## 2026-12-15 — convention-C theme, manager option A (milestone drain qou-sfms, round 2, batch compute-binding)
SCRAPPED (folded, not deleted): its site counts are superseded by today's measurement, kept on the single drain bean qou-wgta. Sites are not gone: 18 actionable (was 14), and the C-specialised closed forms are down to 1, a registry-measured false positive (was 2). Measured on main 088284e8f4 (scripts/convention-c-{producer,value,witness}-audit.py): producer audit 18 actionable z_C sites (11 in 9 probe files, 6 in computations/qbeta blocked on qou-cds1, 1 live producer) + 137 deliberately C-named comparison sites + 1 C-specialised closed form (probes/qbeta_5two_categorical_markov_volume_probe.py:133, registry-measured false positive); value audit 51 C-sqrtvar sites; witness audit 1 symbolic C witness (y-lambda-macdonald-telescope, 14 expressions) + 1 witness with 129 dead-block entries. Literal counts: 1.06530622861316 (C-frame tr_M(p)) in 15 files, 0.92323329718615 (C-frame neutron) in 4. Same numbers as the 2026-12-14 run. Session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua
