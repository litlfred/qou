---
# qou-kp44
$schema: bean/1.0.0
title: 'Prove or refute: discrete vortex spectrum items 1-3 (q-Laplacian eigenvalues, intensity levels, ladder transitions)'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - fluid-dynamics
created_at: 2026-12-08T00:10:44Z
updated_at: 2026-12-22T22:28:45Z
parent: b9cj
---

Tracking bean for the restatement of fluid-dynamics/discrete-vortex-spectrum.ts as a conjecture (owner card 2026-12-08, mixed route): its Lean returned class fields or held by definition, so nothing was proved. Created by thread "Drain fluid-dynamics and quantum-networks proofs" (https://claude.ai/code/session_01Qmmkt6usaV2qRSarLvW9rh).

## Done when
Proved (narrative + agreeing non-vacuous Lean, relabelled back) or refuted, with the block updated.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: q-fluid conjectures (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.



2026-12-20: owner card posted: which operator is Delta_q (q-Euler squared / covariant q-difference / model definition).



2026-12-20: owner card "Square of q-Euler operator". PR #16284: item 1 is now prop:vortex-filament-q-laplacian (proved, Lean vortex_filament_q_laplacian); items 2-3 (renumbered 1-2) stay conjectural under this work item.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). Owner card posted: define the vortex energy as the scaled q-Casimir (q-rotor), which makes items 1-2 provable. Lean being prepared on that basis.

2026-12-22: Lean ready, QOU/FluidDynamics/VortexRotorSpectrum.lean on branch claude/f6a-lean-flip-rotor-2026-12-22 (axioms propext, Quot.sound; commutative ring, q = s^2, q - 1/q regular). apply_string: the q-rotor is c[j][j+1] on the spin-j string. transition: E_{j+1} - E_j = c[2j+2]. The selection rule stays an assumption. Draft text: /mnt/project-files/r5-f6a-work/vortex-rotor/. Waiting for the owner's card; apply after #17502 merges (shared file bec-vortex-data).

## 2026-12-22 closed
Merged in PR #17637. The vortex energy is defined as the q-rotor and its levels and level differences are proved over a commutative ring (discrete_vortex_spectrum). That a transition changes the spin by one is an assumption of the model, and the text says so in all three places.

## Summary of Changes
The vortex energy is defined as the q-rotor and its levels and level differences are proved over a commutative ring (discrete_vortex_spectrum). That a transition changes the spin by one is an assumption of the model, and the text says so in all three places.
