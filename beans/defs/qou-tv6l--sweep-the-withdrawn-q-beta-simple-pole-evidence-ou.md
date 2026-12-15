---
# qou-tv6l
$schema: bean/1.0.0
title: Sweep the withdrawn Q_beta simple-pole evidence out of 8 durable artifacts
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-23T22:22:28Z
updated_at: 2026-12-15T11:57:41Z
parent: qou-avtq
blocked_by:
    - qou-cds1
---

qou-8ofm / qou-frch (2026-08-10) established that the SDP c_k extractor emitted the model's accuracy floor as data, and that R(q0) being a single scalar means at most ONE rung is determinable. Both fixed the producer; neither swept the consumers. PR #1727's simple-pole verdict was read off k=8,9,10, which are deep in the stalled range, so all three cited signatures (flat c_k*u^k, ratio test -> 1/u, branch-fit beta=0.999) are the same arithmetic identity, and residue A = 1.804e-15 is the floor rescaled by u_subst. Measured against the extractor's own quotients: |c_k u^k| = floor to 1e-21, ratio -> 1/u to 2.4e-15. Audit: docs/audits/2026-08-23-qbeta-simple-pole-evidence-is-the-residual-floor.md. NOT refuted: the pole's existence (independent support in PR #1713 radius-of-convergence and PR #2454 algebraic Q_A(silver)=0). Withdrawn: that this evidence establishes the pole TYPE or its RESIDUE. The Lean is a 3b-cond conditional class and is unaffected; only its docstring's empirical justification is. Artifacts to sweep: q-beta-radius-of-convergence-gate.lean:11 docstring; docs/coordination/1ppq-qbeta.md (rows 2026-06-02 / 06-03 / 06-22, dead-ends table, open-target table); the 2026-06-02 originating audit; 2026-06-04 residue-a-unblock-kernel-scope; 2026-06-04 precision-ceiling plan+verdict; 2026-06-04 residue-a-followup plan+verdict; 2026-06-04 mixed-chains-plan; 2026-06-22 two-pole-ladder. Not done unilaterally: the rewrite is opinionated and spans a coordination ledger.

SHARPENED by the convention finding: PR #1727's floor f = 2.118e-13 was the muon + convention-C floor, so the simple-pole evidence is C-frame as well as floor-derived. The floor IDENTITY is arithmetic and frame-independent; only the floor's magnitude is frame-dependent. That is a second, independent reason the eight downstream artifacts cannot be quoted as they stand, and it means the sweep should scope them to C rather than merely annotate the floor issue.


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: OPEN.** Not done: the eight artifacts still quote the withdrawn floor-derived simple-pole evidence without annotation. The Lean docstring is the most visible case, and it also carries muon/convention-C numbers. The sweep should scope each artifact to convention C as well as flag the floor identity.

Evidence: `d5eeff99c5`/`0feccb2b09` (2026-08-23) landed only the audit `docs/audits/2026-08-23-qbeta-simple-pole-evidence-is-the-residual-floor.md` and a probe refresh. None of the 8 artifacts was swept. `folio/…/mass-theory/q-beta-radius-of-convergence-gate.lean:9-13` still cites PR #1727 (`c_k·u^k → 2.118e-13`, `β = 0.999`) as having "established" the simple pole. `grep -c` for `2026-08-23`/`residual-floor`/`tv6l`/`withdrawn` returns 0 in the 06-02, 06-04 residue-a-unblock, 06-04 precision-ceiling verdict and 06-22 two-pole audits. Only the new audit references tv6l.

Status: `todo` → `todo` (unchanged: edited today by another session, or held in-progress).
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.

## 2026-10-10 — follow-up review (re-check of the `qou-avtq` sweep flags)

**Scope is wider than the bean's 8 artifacts: 16 carriers.** They include the published proof block `q-beta-radius-of-convergence-gate-proof.md` (lines 52, 56, 93, 95) and five doc/scope files not on the list. Suggested order: the proof block and the Lean docstring first.

Checked read-only against qou `main` at `aa914b606a`, mpmath 1.3.0. Full write-up: `qou-review/avtq-reopened-beans-2026-10-10.md` (project files). Status unchanged.

## 2026-12-12 — two carriers retired to fsh-guts (owner decision card 2026-12-12 (thread "Resolve reopened AVTQ beans"): "Retire to fsh-guts")

`conj:q-beta-radius-of-convergence-gate` (block, proof block `q-beta-radius-of-convergence-gate-proof.md`, sibling Lean) moved to `fsh-guts/retired-blocks/mass-theory` on branch `claude/project-thread-97ddf2` (issue litlfred/qou#13899; audit event `ae-2026-12-12-001`). That removes the published proof block and the Lean docstring, the two carriers the 2026-10-10 review put first.

Carriers still on main:
- `q-beta-direction-sanity-gate-proof.md` Step 1 uses the flat asymptote ≈ 2.1e-13 measured on the window, and calls it the "radius-of-convergence gate computation".
- The producer `qbeta_radius_of_convergence_gate_probe.py`.
- `QOU/Nuclear/SilverAnchorGrounding.lean:28` (docstring).
- `appendix-formalisation-notes/q-beta-bar-even-kernel-typeclass.lean` (`u_substrate`, PR #1727).
- The audits listed above.

Bean stays `todo`.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).
