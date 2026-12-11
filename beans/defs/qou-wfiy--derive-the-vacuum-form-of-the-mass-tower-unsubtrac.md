---
# qou-wfiy
$schema: bean/1.0.0
title: Derive the vacuum form of the mass tower (unsubtracted F vs subtracted S/D)
status: completed
type: task
created_at: 2026-11-30T23:10:31Z
updated_at: 2026-11-30T23:10:31Z
parent: qou-mfx2
---

Owner directive 2026-11-30: 'acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items.' Front F9 open-flags sweep. Block: def:mass-tower-colour-fidelity (PR #10538), item 4; provisionally F (owner). Evidence: F10i PR #10532 (flipping S->D flips every binding; F has S bindings and is >= 0). Task: derive the vacuum convention.

2026-11-30 (F10k #10550, owner "Keep, record defect, fix"): under piece-locality the vacuum mass must be 0 (Lean vacuum_forced_zero), so the unsubtracted F is RULED OUT (M_F(U) = [2]² f(1) = 3.328); S vs D remains a choice (only a positivity principle separates them) and goes to the owner as a card. Acknowledged in def:mass-tower-colour-fidelity (#10538).

2026-12-01 CLOSED BY RULING: owner card "D = −S, masses ≥ 0 (Recommended)". D chosen; F and S kept as backups (docs/audits/2026-11-30-mtower-open-flags.md §Backups). Vacuum 0 forced by piece-locality (vacuum_forced_zero, #10550); positivity chosen. Applied in def:mass-tower-colour-fidelity (PR #10553).
