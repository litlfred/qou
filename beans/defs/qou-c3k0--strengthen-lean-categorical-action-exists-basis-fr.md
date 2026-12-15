---
# qou-c3k0
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-action-exists — basis-free categorical trace on finite-rank fibres'
status: in-progress
type: task
tags:
    - lean
created_at: 2026-12-08T00:29:35Z
updated_at: 2026-12-15T13:30:00Z
parent: qou-u3jb
---

QOU.CategoricalActionExists.categorical_action_exists proves ev ∘ swap ∘ (Phi ⊗ id) ∘ coev = LinearMap.trace for a finite free module using a chosen basis. Follow-up: state it for Module.Free + Module.Finite with Mathlib's canonical coevaluation (contractLeft / dualTensorHom) so no basis appears, and, if wanted, the version in a rigid symmetric monoidal category (Mathlib CategoryTheory.Monoidal.Rigid) on the transcribed fibre category.

2026-12-15 (thread 'Strengthen seven QOU-chapter Lean proofs'): PR #14667 (issue #14666), head 9dd9cfdd, with the merge steward. Basis-free coev via dualTensorHomEquiv; coev_eq_sum_basis; agreement review pass recorded. Not done: the rigid-symmetric-monoidal-category version (the bean's 'if wanted' part). Complete when #14667 merges.
