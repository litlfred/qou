---
# qou-v0gn
$schema: bean/1.0.0
title: 'Settle conj:pauli-ladder-fermi-spacing: Pauli-ladder spacing at the radius-law Fermi energy'
status: todo
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:43:09Z
updated_at: 2026-12-23T15:00:00Z
parent: qou-dtrs
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/pauli-ladder-fermi-spacing.ts` (conj:pauli-ladder-fermi-spacing, "Pauli-ladder spacing at the radius-law Fermi energy"). Lean carrier: `QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## 2026-12-23 not derived; the premises leave ε free (thread "Derive the Pauli ladder spacing")

Branch `claude/project-thread-avgz2j`, note `docs/audits/2026-12-23-pauli-ladder-spacing-not-fixed.md`. No PR yet (owner card).
- Lean carrier defect: `spacing_eq` covered `A = 0` and so forced `8ε = 0`. On the branch it asks for `0 < A`.
- Every ε satisfies the restated class and the level-count premises; one spacing fixes ε. One number is missing.
- One nucleon per site gives ε = 0 (with PR #18356), and the continuum value is above the lattice Fermi level at the same density.
- Missing: a premise that nucleons move on sites finer than one per nucleon, and the density. Bean stays open.
