---
# qou-pa4q
$schema: bean/1.0.0
title: 'U3: which q-step is canonical for c_q, t_P and ħ_q (investigate; downstream impact recorded)'
status: completed
type: task
created_at: 2026-11-30T18:57:54Z
updated_at: 2026-12-29T08:20:00Z
parent: qou-s028
targets:
    - 'def:categorical-hamiltonian'
    - 'def:information-speed-of-light'
    - 'def:quantum-planck-constant'
---

Owner 2026-11-30: "U3 - leave as bean for investigation. what are downstream impacts?"

QUESTION. Which q-step is canonical for the physics: forward Δ₊ = q − 1 (today's c_q = 1/Δ₊), backward Δ₋ = ħ_q = 1 − q⁻¹ (today's ħ_q, t_P = 1/Δ₋), two-sided h = q − q⁻¹ = Δ₊ + Δ₋ (photon vertex cone speed, QOU/Core/PhotonConeSpeed.lean), h/2, or ln q. Today c_q and t_P use DIFFERENT one-sided steps (forward vs backward).

DOWNSTREAM IMPACT (measured 2026-11-30, proton q0 = 1.10997858275138...):
1. ħ_q re-reading RE-PINS q0. The proton pin solves m_p/m_e = [2 (Vol(4₁)/ħ_q²) F_Bor(q) − 12]/w_e(q) (tools/qou-substrate/.../constants.py:115,142,411,444); CAL-2 m_μ/m_e = Vol(4₁)/ħ_q² likewise. Replacing ħ_q changes the Vol/ħ² factor by 0.812 (fwd), 0.225 (h), 0.898 (h/2), 0.902 (ln q) and so moves q0, hence every q0-dependent witness, ppb comparison and the accuracy scorecard. Owner ruling 2026-11-29 keeps ħ_q for CAL-2.
2. c_q re-reading leaves q0 alone; it rescales E = 𝔪 c_q² (bean qou-91w7) and the unit charts of def:categorical-hamiltonian (E₀ = 𝔪_e c_q² ħ_q in MeV). c²/c_q² = 1.232 (bwd), 0.277 (h), 1.107 (h/2), 1.111 (ln q). Reach: 15 blocks use def:information-speed-of-light; 20 use def:quantum-planck-constant; 96 .py files reference HBAR_Q.
3. Known mixed chains (inventory 2026-11-30): Kelvin dispersion (symmetric D_q, ħ_q units), q-heat kernel ((q−q⁻¹)⁻² operator, weight-1 via q⁻¹ + ħ_q = 1), c_q (fwd) vs t_P (bwd).
Prerequisite: U1 (one upstream q-step definition, owner card 2026-11-30) so the dependence is a single edge. Anti-fit: choose by derivation, never by which step improves a compared number.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-23 — claimed by thread "Restate five open investigations in Lean"
Owner card tap 07:13:53Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg9UWaMwftwoz9JT4EaQuQ9m), option verbatim *"Restate as Lean statements"*: each open question becomes a precise Lean statement, plainly labelled open; parts that cannot be stated go to fsh-guts. Branch claude/project-thread-qwibc2. No PR without the owner's OK.

## 2026-12-23 — result, thread "Restate five open investigations in Lean"
Lean `QOU/Core/QStepFreedom.lean`, sorry-free, over a commutative ring. A normalised step a·q + b + c·q⁻¹ (zero and slope 1 at q = 1) is Δ₊ + c·Δ₊Δ₋, so the choice is one coefficient: c = 0 is Δ₊, c = −1 is Δ₋. No bar-odd step over ℤ[q,q⁻¹] is normalised (its slope is even), so h needs the 1/2. ln q is not a Laurent polynomial in q (f(q²) = 2f(q) forces f = 0). Which step the physics uses remains a convention for the owner; no Lean statement decides it.
Branch claude/project-thread-qwibc2, commit c534adc1dd (no PR yet: needs the owner's OK). Parts with no Lean statement are in fsh-guts/deprecated/docs/2026-12-23-unstatable-parts-of-five-investigations.md.

2026-12-23 11:36Z: merged as PR #18223 (issue #18222). Claim released (in-progress → todo); the open parts are in the result note above.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T15:30Z — epic-owner triage (thread "Drain swarm handover epics")
Re-read against main 801f7d798f. Nothing an agent can close here without an owner choice: which q-step is physical is a convention; Lean QStepFreedom (PR 18223) shows no statement decides it. Left in-progress under the epic owner for tracking; no new compute run.

## 2026-12-27 17:40Z — owner card answered, done in PR #20828 (commit c7e6968db1)
Owner chose "Keep the mix, name it" (16:58Z). rem:q-step-convention records c_q forward / ħ_q backward as a convention, citing QStepFreedom.step_eq_normalisedStep. No numbers move. Complete when #20828 merges.

## 2026-12-29T08:20:00Z completed (thread "Drain swarm handover epics", owner "go" 2026-12-29 08:16Z)
Done: c_q = 1/(q-1) forward step and ħ_q = 1 - q⁻¹ backward step kept and named (owner card 2026-12-27 16:58Z, "Keep the mix, name it"); merged in PR #20828.
