---
# qou-rpjz
$schema: bean/1.0.0
title: 'Formalise ring-first the matrix specialisation and B3 non-conjugacy for the braid-prime tests'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-11T22:31:31Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/braids-and-knots/braid-prime-tests-interpretation-remark. The Cayley–Hamilton specialisation to integer 2x2 matrices of trace 7 and det 8, and B_3 non-conjugacy of the two Stern–Brocot braids (Burau traces 40 and 36), moved out of prop:braid-prime-tests-are-frobenius-tests after the strangler flagged a Matrix use (pre-transcription T4). A matrix version is kept at /mnt/project-files/drain-vol-i-ii-2026-12-11/BraidPrimeFrobenius-matrix-version.lean.

## Done when

A ring-first Lean (no Matrix / !![ ) proves both, passing the pre-transcription ratchet, and the remark cites it.

## Fill-lean 2026-12-11 (qou PR #13695, branch claude/fill-lean-F2-2026-12-11)

Proved ring-first: prop:braid-prime-matrix-specialisation-and-b3-nonconjugacy, Lean BraidPrimeFrobenius.braid_matrix_specialisation_and_nonconjugacy (2x2 matrices as the quaternion algebra; Burau traces 40/36).
