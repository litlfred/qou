---
# qou-rpjz
$schema: bean/1.0.0
title: 'Formalise ring-first the matrix specialisation and B3 non-conjugacy for the braid-prime tests'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-15T16:00:00Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/braids-and-knots/braid-prime-tests-interpretation-remark. The Cayley–Hamilton specialisation to integer 2x2 matrices of trace 7 and det 8, and B_3 non-conjugacy of the two Stern–Brocot braids (Burau traces 40 and 36), moved out of prop:braid-prime-tests-are-frobenius-tests after the strangler flagged a Matrix use (pre-transcription T4). A matrix version is kept at /mnt/project-files/drain-vol-i-ii-2026-12-11/BraidPrimeFrobenius-matrix-version.lean.

## Done when

A ring-first Lean (no Matrix / !![ ) proves both, passing the pre-transcription ratchet, and the remark cites it.

## Fill-lean 2026-12-11 (qou PR #13695, branch claude/fill-lean-F2-2026-12-11)

Proved ring-first: prop:braid-prime-matrix-specialisation-and-b3-nonconjugacy, Lean BraidPrimeFrobenius.braid_matrix_specialisation_and_nonconjugacy (2x2 matrices as the quaternion algebra; Burau traces 40/36).

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).

## 2026-12-15 — formalised ring-first (PR #14909, issue #14908)
QOU/BraidsAndKnots/BraidPrimeTestsRingFirst.lean: hand-rolled M2 over a CommRing (no Matrix), cayley_hamilton, sq_of_trace_det, trace_conj, rho : B3 →* (M2 ℤ)ˣ, rho_braid37/41 (traces 40, 36), stern_brocot_not_conj. 0 sorry; axioms propext, Classical.choice, Quot.sound. lean.ref of rem:braid-prime-tests-interpretation. Ratchets clean, KG PASS. Complete when #14909 merges.

## 2026-12-15 — completed: PR #14909 merged.
