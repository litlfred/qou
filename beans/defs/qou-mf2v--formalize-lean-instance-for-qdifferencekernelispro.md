---
# qou-mf2v
$schema: bean/1.0.0
title: Formalize Lean instance for QDifferenceKernelIsProlongationSymbol (Unconditional Closure)
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T20:45:16Z
updated_at: 2026-12-15T12:40:00Z
parent: b9cj
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-19 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## Round 80 Execution Note (2026-11-17T08:30:05Z)

- **Status**: `in-progress` (PR awaiting merge; no unilateral closure).
- **PR**: [`litlfred/qou#8281`](https://github.com/litlfred/qou/pull/8281) (`feat/qou-b9cj-2g9j-mf2v-ql68-vnqe-yaz9`, HEAD `a1a5cc9d31f5e1ebdd07e681f60c9089a97bff5f`).
- **Lean Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/QJetProlongationSymbolAndMellorMelvinMilnorBrick.lean` (wired into `QOU.lean`, compiled with Lean 4.24.0, 0 findings across all 7 static Lean audits).
- **80-dps Probe & Witness**: `computations/probes/q_jet_prolongation_symbol_and_mellor_melvin_milnor_brick_probe.py` & `computations/probes/q-jet-prolongation-symbol-and-mellor-melvin-milnor-brick.witness.json` (`scriptCommitSha = 806124de41e190e32fc1067832d4c70dbfefebc0`, `outputHash = b877931046495a3920ba02d962916c3947a2eeb70cc28395bac6afca4f75490d`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8281, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. QDifferenceKernelIsProlongationSymbol instance still missing. #8281 closed unmerged.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).


## 2026-12-27 claimed by "Drain the exposition backlog lane"
Looks refutable as stated. prop:prolonged-periods-fixed-depth gives the prolonged periods φ(M^n v_0) a recurrence with constant coefficients. The binding carrier [m+2]_q b_{m+2} = b_{m+1} + b_m has b_{m+1}/b_m → 0 for q > 1, and no nowhere-zero sequence with that property satisfies such a recurrence. Checking prior work, then Lean.

## 2026-12-27: refuted, owner card pending
The class cannot get a contentful instance. The binding terms (normalised, unnormalised, and I(n)/n at q = 1) satisfy no constant-coefficient recurrence, so they are not periods φ(M^n v_0) of a finite-rank operator; without finite rank every sequence is of that form. Lean: QOU/MassTheory/Backing/BindingRecurrenceNotConstant.lean and ProlongedPeriodsFixedDepth.binding_terms_not_periods, standard axioms. Branch claude/binding-not-prolonged-periods. After the tap: retire qdifference-kernel-prolongation-symbol. Its proved side remarks (parity of the scalar kernel, shift operators on the ramified chart, only the identity dilation lifts to Bring's surface) keep their Lean in QOU/MassTheory and BraidKnotOctonion; giving them their own blocks is a possible follow-up.

## 2026-12-27 14:36Z
Owner tapped "Replace it, merge when checks pass" 13:53Z. PR litlfred/qou#20769, head cb09da4322b, handed to the merge manager. Follow-up if wanted: own blocks for the proved side remarks of the retired conjecture.

## 2026-12-27: #20769 merged; follow-on
With finite-rank periods and a polynomial kernel in G(qx) = R(x) G(x), at most one body order is non-zero (Lean QCalculus/PolynomialKernelMonomial.lean, periods_monomial). So conj:binding-manybody-eq-jet-filtration cannot keep its q-difference clause next to its anchors at n = 2 and n = 4. Branch claude/binding-periods-qdifference; owner card pending.

## 2026-12-27 15:15Z
Owner tapped "Remove it, merge when checks pass" 15:06Z. PR litlfred/qou#20837, handed to the merge manager.
