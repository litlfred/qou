---
# qou-t1n8
$schema: bean/1.0.0
title: 'GAP: reconcile the three complex readings of tr_M (modulus/phase, Re/Im binding-Q_beta, Re/Im mass-width)'
status: completed
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-11-22T10:47:44Z
updated_at: 2026-12-22T11:50:00Z
parent: qou-wxhi
---

Owner 2026-11-22 (thread "Derive the n-p cell's E0 and eps->MeV map", PR #8955): "Is the mass the real part of something? And the EM the imaginary part? And the braid words intertwine these things?" Owner asked that every issue uncovered be beaned.

FINDING (corpus grep of content/ + docs/audits only; computations/ and beans not searched for this): the corpus carries THREE inequivalent complex readings, none reconciled with the others:
1. rem:mass-modulus-em-phase-color-grading (mass-endomorphism/): POLAR. mass = |tr_M|, EM = arg tr_M (U(1) framing / Chern-Simons phase via the ribbon twist q^{2w c(lambda)}), color = S3 irrep grading. A remark interpreting prop:color-spacetime-s5-factorization; no Lean.
2. conj:binding-qbeta-complex-volume + sec:complex-volume-intro: ADDITIVE. V = E0 tr_M((Pi_free - 1) o M); binding = Re V, Q_beta = Im V. Algebraic reconstruction Lean-proved; physical match conjectural. The intro says "there is no complex mass" (Im q0 = 0; complex structure is fibre-level only).
3. conj:complex-mass-constituent-functional: ADDITIVE, different pair. mass = Re Vol_C, Im = CS = decay width; CS named as the partner "already used for alpha_EM". Scaffold class, no instance.

OPEN: state whether these are one object in three coordinates or three different objects. Specifically (a) modulus/phase vs Re/Im are not the same split unless one is a log of the other (log tr_M = log|tr_M| + i arg tr_M would make reading 1 the Re/Im of log tr_M); (b) readings 2 and 3 assign Im to different observables (Q_beta vs width) and Re to different ones (binding vs mass). (c) at the archimedean level q0 is real, so tr_M at q0 is real and arg is 0 or pi: say where the phase lives (fibre q, root of unity, framing).

Not started. Related: alpha_EM thread "Settle which alpha_em form is canonical"; bean for the electron-word test (sibling of this one).



2026-11-22, from thread 'Settle which alpha_em form is canonical' (PR #8987): under convention D the iota-odd part (iota: sigma -> -sigma^-1) of the Markov trace is exactly (y3/2)*tau with tau = chi_3 - chi_111 the alpha_em functional; tau(w) = q^e - (-q^-1)^e depends only on the writhe e. Sorry-free Lean: QOU/AlphaEM/TauExponentSum.lean. Electron sigma0 sigma1 sigma0: tau = q^3 + q^-3. At q = 1, tau = 1 - (-1)^e (not yet compared with -m_e/720). Consistent with the writhe-phase reading of rem:mass-modulus-em-phase-color-grading; does NOT show mass is the iota-even part.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).


## 2026-12-15: q = 1 trace definition settled (owner tap 12:17Z, card T1a option A)
The neutron trace keeps the Markov [2]^3 normalisation and g(1) = 1, so the ×2.236 Q_β gap is not in the trace definition. The open item is now reading step D1 (Q_β = |ε_flavour(V³)|·E₀). Audit §4e, issue #14612. Rejected alternatives at q₀: per-state ÷3 gives Q_β 1.296910 MeV (+65.78 %); g(1) = 1/2 gives 0.699758 MeV (−10.55 %).

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.

## 2026-12-22 — claimed (thread "Derive the α-step shell term from the trace")
Owner tap 2026-12-15 16:14:05Z "Reconcile the complex readings". Done on branch claude/t1n8-complex-readings-2026-12-15 (re-merged with main and re-verified 2026-12-22): ring-first Lean `QOU/MassTheory/BarIsStarOnUnitary.lean` (bar involution = star at a unitary point; no sorry) and audit `docs/audits/2026-12-15-three-complex-readings.md`. R1 and R3 are Re/Im of a log of a trace; R2 is stated on a difference. Waiting on the owner card: PR lemma+audit only, or also restate conj:binding-qbeta-complex-volume on the log-ratio.

## 2026-12-22 — completed (PR #17138 merged)
Lemma `QOU/MassTheory/BarIsStarOnUnitary.lean` and audit `docs/audits/2026-12-15-three-complex-readings.md` on main. Answer: R1 and R3 are Re/Im of a log of a trace; R2 is stated on a difference. Restating conj:binding-qbeta-complex-volume on the log-ratio was offered and not chosen (owner tap 09:47Z, "PR: lemma and audit only"); reopen as a new work item if wanted.
