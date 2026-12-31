---
# qou-y4ay
$schema: bean/1.0.0
title: 'Stage-T2 discharge of the conditional premises under the sub-ppb rows: FormCPinned (alpha_EM Form C) and the Cottingham n-p split class'
status: todo
type: task
priority: normal
tags:
    - accuracy-frontier
    - epistemic-status
    - unstaffed
parent: qou-10v9
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-31T23:20:00Z
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** Form-C 1/alpha_EM (-0.024 ppb, -0.16 sigma) and the Cottingham Delta m_np (+35.4 eV) agree with experiment but rest on zero-instance hypothesis classes (`FormCPinned`, documented in `QOU/PreTranscription/MolecularHybridizationAndBlochB3Jet.lean` as the narrowing of `AlphaEmTwoLoopBlochSchwingerClass`, and the Cottingham split class). No bean tracked them. The sibling premises are tracked elsewhere: m_K/m_pi [Selected] (qou-3l2l), electroweak vev fixed point (qou-z3x8, qou-rpt1), three-strand port cap (qou-6ldx).

**Done when.** Each class has an instance proved from the model (row becomes Derived) or a refutation (row is removed), per the estimate-status rules; never by adding an instance that assumes the conclusion.

## 2026-12-31 23:20Z — status read on main 56f260f028+ (session_01EucfRoPjLK5N2ghvXT4GRo, scorecard-audit lane; not claimed)

Still open. By a text scan of `folio/**/*.lean` (not a Lean build), none of these has an instance line: `FormCPinned`, `AlphaEmTwoLoopBlochSchwingerClass`, `CottinghamInelasticBreitDarwinSplitClass`, `CottinghamTypeBNucleonSplitClass`, `CottinghamIntraNucleonScale4BPremise`. So neither row has become Derived and neither is refuted.

Two things a worker should know before starting:
- The Cottingham n-p rows were relabelled Selected on 2026-12-17 (PR #15419: A1 was the closest of five pathways). A later witness (`np-two-sector-pathway-a.witness.json`) presents A1 as Conditional with the other four "structurally eliminated". The label is with the owner as an open question (sent to the swarm manager 2026-12-31); see the note on qou-b090. Discharging a class does not settle that question.
- The 12-17 audit left the Form C rows for the owner (one of six candidates for the order-alpha^2 term; made canonical by the owner on 2026-12-15); card option B was not taken, so they stay Conditional.

No proof work was attempted in this pass.
