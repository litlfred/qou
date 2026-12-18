---
# qou-kmno
$schema: bean/1.0.0
title: 'Formalise the selection rule (S) of prop:bring-spectral-sunset-selection (invariance plus Schur) in Lean'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - tracking
    - brings-surface
created_at: 2026-12-11T14:38:49Z
updated_at: 2026-12-15T16:00:00Z
---

Result-completeness drain vol3, 2026-12-11 (owner standing rule, rule 2: hidden hypothesis stated). prop:bring-spectral-sunset-selection now assumes (S): C_abc = 0 unless N(rho_a, rho_b, rho_c) != 0 and an even number of reflection-odd factors. In Lean (S) is the field TypedCut.selection (QOU/Core/BringSpectralSunset.lean). The argument is in rem:bring-sunset-selection-schur: the triple integral is an isometry-invariant trilinear form, and an invariant linear functional on rho_a (x) rho_b (x) rho_c is zero when that tensor product has no invariants (Schur; serre1977).

## Done when

A Lean theorem shows, for a finite group G acting linearly on finite-dimensional spaces over a field of characteristic 0, that a G-invariant trilinear form restricted to isotypic pieces with <chi_a chi_b chi_c, 1> = 0 vanishes (and the parity version), and TypedCut.selection is derived from it for a type-adapted basis; then (S) moves from hypothesis to conclusion in the block.

## Fill-lean 2026-12-11 (qou PR #13693, branch claude/fill-lean-E-2026-12-11)

(S) proved from integral invariance plus Schur's lemma and reflection parity: MathlibExt/InvariantTrilinearSchur.lean, QOU/Core/BringSunsetSchur.lean (spectral_sunset_statement_of_schur). Remaining stated hypothesis: no invariants when N = 0 (character formula, serre1977).

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
