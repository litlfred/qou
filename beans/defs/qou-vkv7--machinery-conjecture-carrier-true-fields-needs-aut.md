---
# qou-vkv7
$schema: bean/1.0.0
title: 'Machinery/* conjecture-carrier :True fields (needs author intent)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-11T18:41:39Z
updated_at: 2026-12-19T02:06:49Z
parent: qou-5p7n
---

KLRAlgebraBasic(50,72,85), KashiwaraCrystalBasic(66,72,78), MarkovTraceOnHecke(49,71,86,105), QDilogarithm(104 faddeev), QPochhammer(138 habiro), SpectralSequenceBasic(61,72), DerivedCharacterCatalogue(173). Each field:True encodes a deep conjecture (Stembridge axioms, KLR categorification, Faddeev functional eq, etc.) — real Prop content needs heavy Mathlib machinery + author intent for the precise claim. FLAG, do not fabricate.

## Round 90 Lean 4 + 80-dps Witness Formalization (PR #8481)
- Module: `QOU.Foundations.MachineryConjectureCarrierRegistryThreeBatchDefectDrainDoubleCentralizerBalanceLongExactSequencePayoffParallelogramArgumentPrinciple`
- Commit 1 (code + probe): `a9f0f1224d140032ab84905edb79a825b0ec07fe`
- Commit 2 (`.witness.json`): `2e6c78442e063cad6ad9aa9c49b55c365f4be789`
- PR: https://github.com/litlfred/qou/pull/8481

## 2026-11-21 honesty-audits (bean-drain wave 1, session_01Qmmkt97DGEiUfDvuBj8sVr; issue #8813, branch claude/honesty-audits-2026-11-21)
- Measured: PR #8471 / #8474 / #8481 (2026-11-18, `QOU/Foundations/*` new files) do **not** resolve this bean. Each adds a standalone Lean file whose structures hold the bean's own audit counts as `Int` fields, with a `canonical…` def filling in the counts and theorems such as `x*x = 0 ↔ x = 0`. No corpus file named by this bean is touched, so the defect it tracks is unchanged by those PRs. Read from the PR patches; not merged.
- Superseded-premise check (owner 2026-11-21, against docs/coordination/owner-rulings.md on main 2ae54ab40; list: L± photon, virtual photons, pre-Nov-15 γγ letters, T(2,n_s), convention C, single-term trace, trefoil-primary electron, 'c_2 = −1 PROVED', χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean's premises or in the files it names.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-15 12:12Z drain manager, re-measured on main 129211883: ': True' still appears in KLRAlgebraBasic (2), KashiwaraCrystalBasic (1), HeckeTemperleyLieb/MarkovTraceOnHecke (3), SpectralSequenceBasic (2) (some may be comments); QDilogarithm, QPochhammer, DerivedCharacterCatalogue have none.

- 2026-12-15 12:29Z (carriers thread, relayed by manager): PR #14634 (issue #14617, head af364ac1c) with the steward. No live True field remains; close when #14634 merges.

## 2026-12-19 — completed (thread "Drain work items on epics")
The bean said 'close when #14634 merges'; it merged 2026-12-15. Checked on main 1f81f1bc63: none of the named Machinery files (KLRAlgebraBasic, KashiwaraCrystalBasic, MarkovTraceOnHecke, QDilogarithm, QPochhammer, SpectralSequenceBasic, DerivedCharacterCatalogue) has a live `: True` field; the one hit in MarkovTraceOnHecke.lean is inside a removal-note code block.
