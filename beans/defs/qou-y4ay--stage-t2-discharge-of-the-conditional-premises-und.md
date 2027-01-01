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
updated_at: 2027-01-01T03:40:00Z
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

## 2026-12-31 23:55Z — Cottingham half read, corpus first (session_01EucfRoPjLK5N2ghvXT4GRo); no proof PR opened, and why

**Finding: the two Cottingham classes carry no hypothesis that a proof could discharge.**

- `CottinghamInelasticBreitDarwinSplitClass` (`QOU/EightfoldWay/CottinghamInelasticAndBreitDarwin.lean`, line 200) has four fields: `dmStrong` equals the Type-B character expression times `mP`; `dmNet = dmStrong + dmBorn + dmPolInel + dmRecoil`; `mN = mP + dmNet`; `qBeta = dmNet - me`. `CottinghamTypeBNucleonSplitClass` (`DiquarkQuadrupoleIsobaricIdentity.lean`, line 273) is the same with one electromagnetic term.
- Every field is a definition of one symbol by the others. The electromagnetic terms `dmBorn`, `dmPolInel`, `dmRecoil`, `dmEM` are free parameters of the class: nothing ties them to the Cottingham formula or to the model. An instance therefore exists for any numbers one likes. The file proves this itself: `cottinghamInelasticBreitDarwinSplitClass_rational_consistent` builds one over the rationals at `q = 2` with `dmBorn = -48`, `dmPolInel = -25`, `dmRecoil = -1`.
- So "an instance proved from the model" (this item's done-when) can be written in a few lines and would establish nothing; it would be the vacuous discharge this item forbids ("never by adding an instance that assumes the conclusion"). I did not write it.

**Where the unproved content actually is** (none of it inside these classes):
1. The reading that the model's neutron-proton split IS strong term plus electromagnetic self-energy plus recoil: an identification (`ident:type-b-higgs-pole-split` and the Cottingham conjecture block).
2. The value of the electromagnetic term: the Cottingham formula with the Walker–Loud subtraction and a dipole form factor, imported from the literature (External formula), evaluated at the anchor `q * Λ_D = m_p`, which is a hypothesis (qou-ef87).
3. The choice of pathway A1 among five (Selected; audit `docs/audits/2026-12-31-pathway-a1-obstruction-check.md`, PR #22297 merged).

**Proposed for this item** (for the swarm manager / owner; nothing changed): split it. Keep the Form C half here. Replace the Cottingham half by qou-ef87 (derive the anchor, settle A3) plus one item to state point 1 as an identification block with the model quantity named in Lean, so that the row's label rests on something a reader can check. As they stand, the two classes should not be cited on the page as the "conjecture" the row is conditional on.

Form C half: not read in this pass.

## 2027-01-01 03:40Z — split (swarm manager's instruction; session_01EucfRoPjLK5N2ghvXT4GRo)

This item now covers the **Form C half only** (`FormCPinned` / `AlphaEmTwoLoopBlochSchwingerClass`). Nothing is closed as solved.

The Cottingham half is carried by two items under qou-ef00:
- **qou-ef87**: derive the anchor `q * Λ_D = m_p`, and prove or drop the A3 double-counting claim.
- **qou-ef88**: state "the split is strong term + EM self-energy + recoil" as an identification naming the model quantity in Lean.

Survey of the other classes cited on the page for the same defect: `docs/audits/2027-01-01-hypothesis-classes-cited-on-accuracy-page.md` (PR #22376).
