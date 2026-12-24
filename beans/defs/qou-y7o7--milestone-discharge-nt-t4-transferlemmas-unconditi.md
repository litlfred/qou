---
# qou-y7o7
$schema: bean/1.0.0
title: Discharge NT-T4 TransferLemmas → UNCONDITIONAL strong-AJ (provide the class instance)
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-20T04:47:59Z
updated_at: 2026-12-23T03:55:00Z
parent: c7vs
---


Former title (before 2026-10-04, when this became a story under a programme epic): MILESTONE: discharge NT-T4 TransferLemmas → UNCONDITIONAL strong-AJ (provide the class instance)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

**Re-scoped, still open.** As titled ("provide the class instance") this is impossible: `not_transferLemmas` (`Machinery/StrongAJFigureEightInstances.lean`) proves `TransferLemmas` has no instance over a nontrivial ring, because `minimality` is phrased with `topDeg` on a Laurent ring. Before any instance work, the class needs restating: `minimality` in terms of the L-length `topDeg − bottomDeg`, or the ideal taken in the non-localized `A⟨L⟩` (Nguyen–Tran's order). That is a change to a source class, so it was put to the owner on a decision card on 2026-11-22. Even after the restatement, `minimality` for the real recurrence ideal is the [Tr4] Lemmas 3.1–3.3 content, i.e. the strong AJ conjecture itself for 4₁: the restatement makes the carrier honest, it does not prove it. Sibling `qou-xru7` scrapped.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** Formal mathematics (volume conjecture, Lean hyperbolic/AJ infrastructure, Mathlib gaps). Checked its premises against owner-rulings.md on main: it uses none of the retired ones (σ₀σ₁ photon, trefoil electron, convention C, z = 1 Q_β base, census selection, absolute mass, muon pin A, substrate-q₀ derivation, virtual photons, SM quark charges). Today's rulings (strand colour states, b = −qX on colour singlets with flavour trace values unchanged, convention D on the baryon sector, photon kept with fixed constant 1) do not reach knot-complement geometry. Its batch-PR notes (Nov 16–18 Round PRs) are all still open and unmerged as of 2026-11-22.

## 2026-11-22 — TransferLemmas restated (owner card "Restate with L-length")

Done on PR #9141, commit f6b5788f1. TransferLemmas (Machinery/StrongAJFigureEight.lean) now measures order by lLength = top − bottom of the L-support. strong_aj_figure_eight_of_transfer derives I = span {Â} via principal_of_length_division_minimality (sorry-free, standard axioms), and a non-vacuity example (I = ⊤, Â = 1) shows the class is inhabited. The old topDeg class is kept as TransferLemmasTopDeg with not_transferLemmasTopDeg. Still open for a 4₁ instance: division for the length (skew-Laurent Euclidean property; NOT brick B3, which divides topDeg) and minimality (plain AJ content; AJMinimality.lean shows [Tr4] L3.1–3.3 do not supply it). aj_mem is corpus-proved.

## 2026-11-22 — merged
PR #9141 merged to main (3a1a9e87e).

## 2026-12-22 23:59Z claimed
Thread "Prove cited information and knot results in Lean". Plan for minimality, without character varieties:
1. If (c0, c1, c2) with coefficients in k[q][q^N] kills J_4_1, eliminating with the known inhomogeneous order-2 recurrence gives alpha J(N) + beta J(N+1) = gamma.
2. Combining this with the recurrence at N gives X J(N) = Y, and deg J(N) = N(N-1) grows quadratically while X, Y are polynomials in q^N, so X = 0. That is a Riccati equation a beta beta' - b alpha beta' + c alpha alpha' = 0 (prime: m -> qm).
3. Divide alpha, beta by the common power of q - 1 and set q = 1: A_4_1(L, M) would have a root L in k(M). Its discriminant is not a square, so alpha = beta = 0.
Defect found: `NoLowOrderHomogAnnihilator` in AJMinimality.lean quantifies over all functions Z -> K as coefficients, and is then false (c0(N) = J(N+1), c1(N) = -J(N), c2 = 0). The coefficients must be polynomials in q^N. Needs an owner card with the proof.

## 2026-12-23 00:25Z proved, waiting for the owner's card
Nguyen–Tran, Theorem 1 (`strong_AJ_figure_eight`) and minimality of the recurrence (`eq_zero_of_order_two`) are proved in Lean with standard axioms only, in `QOU/BraidsAndKnots/StrongAJFigureEightTheorem.lean` and six supporting files. Patch 0003 in `/mnt/project-files/milestone-drain-2026-12-22/round5/blitvic/`. Not pushed: it goes in the next batch after PR 17803 merges and the owner taps.
Inputs that stay definitions: Habiro's formula for the coloured Jones function and the A-polynomial. `TransferLemmas` (the principal-ideal claim) is a different, stronger statement than the source's theorem and stays conditional.

## 2026-12-23 Done: the source's theorem is on main, PR 17912 (merge fae96273e0), after the owner's card. `TransferLemmas` (principal ideal) is stronger than the source and stays conditional; it is not part of this result.
