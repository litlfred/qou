---
# qou-y7o7
$schema: bean/1.0.0
title: Discharge NT-T4 TransferLemmas → UNCONDITIONAL strong-AJ (provide the class instance)
status: todo
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-20T04:47:59Z
updated_at: 2026-11-22T21:52:52Z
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
