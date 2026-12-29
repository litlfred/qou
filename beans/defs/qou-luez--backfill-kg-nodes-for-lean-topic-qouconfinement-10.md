---
# qou-luez
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Confinement (106 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:28Z
updated_at: 2026-11-28T20:58:28Z
parent: qou-qm2d
targets:
    - 'def:chebyshev-torus-coefficients'
    - 'prop:hecke-1d-irrep-closed-form-character'
---

Library modules in topic `QOU.Confinement` with no block in the paper: 106 need a block, 25 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Confinement`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 11:58Z — claimed
Thread "Drain work items on epics". Triage first (helpers vs blocks), then the blocks go on a card for the owner.

## 2026-12-26 12:15Z
Triage: /mnt/project-files/kg-backfill-2026-12-25/confinement-triage.md (134 modules: B31 H23 W20->11 blocks, I60; D16 R22 N14 E5). Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMTKzYbRoTAtxYsfLqsr9rv4 (rec 10 blocks: W2+W3 merged, W9 waits for MassTheory LinearLayoutNoBulk). Later cards: 22 retire candidates, relinks list, interpretive modules. Split with sibling: FluidDynamics (qou-r6wy) taken by another thread; Observations (qou-qzlg) next for this thread.

## 2026-12-26 13:00Z
Owner tapped "Write 10 blocks" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMTKzYbRoTAtxYsfLqsr9rv4); 9 blocks after the photon-vertex merge. PR litlfred/qou#19864 (draft until strangler clean). Follow-ups: (1) def:chebyshev-torus-coefficients is inconsistent (recursion c_{n+1}=c_n h + c_n + d_n gives h+1 not h; formula gives c_3 = h^2-1, power gives h^2+1); (2) AtomicityGroupRank.lean docstring calls rank G = rank Lie G standard/open with no reductivity (false for G_a); (3) W9 gamma-gamma linear layout waits for MassTheory LinearLayoutNoBulk block; (4) 22 retire candidates + relinks in the triage file need owner cards; (5) W5 overlap with prop:hecke-1d-irrep-closed-form-character (block re-centred on nf_pow).

## 2026-12-29 09:4xZ
Owner tapped "Retire all 9, open the PR" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMC5fo6YuimiV7wNTmoSr48X). PR litlfred/qou#21516 retires AtomicitySelfDualChain, BetaReceptivity, CentralElement, ChannelSeparation, MarkovPeelH3, SelectionRules, UniversalILP, confinement_operator_selection, ground_state_ordering to fsh-guts (7d89381c85). Not retired: the nuclear/mass candidates (deuteron, Delta-lambda, Option E, DemandStability, mass_categorical_descent, transfer_matrix_identities, NucleonNFWitness, TrefoilCanonicalMassUnit) for the N-table threads, and MostowRigidity (3 importers). tritium_qvalue_symbolic was already gone. Follow-up (1) chebyshev-torus is in PRs 19940 and 21410.
