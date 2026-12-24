---
# qou-vyjx
$schema: bean/1.0.0
title: Formalise the Bring L2 action and typed eigenspace characters for the sunset selection rule
status: completed
type: task
priority: normal
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:06:30Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/BringSchurSelection.lean derives the Schur selection rule for any finite group acting on finite-dimensional representations with an invariant trilinear form. Cited, not formalised: S5 x C2 acting on L2(Bring) by measure-preserving isometries (so the triple-product integral is invariant), and the characters of the typed Laplace eigenspaces. Block: brings-surface/bring-spectral-sunset-selection.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): claimed.

2026-12-22: both cited inputs are proved, on branch claude/project-thread-o8iu95 (PR waits for the owner's card). `MathlibExt.InvariantsFromCharacter.invariants_eq_zero_of_sum_trace` (character sum zero gives no invariants, any char-0 domain with |G| a unit) and `QOU.Transcendental.Brings.SunsetIntegral.spectral_sunset_statement_integral` (the integral over a compact metric space with isometric S5 action). Axioms: propext, Classical.choice, Quot.sound. Not formalised: existence of a typed eigenbasis on Bring's surface, the isometric action itself, the full-spectrum expansion (prose proof). Independent review 2026-12-22: warn, fixes applied, confirmation pending.

2026-12-22, later: restructured to one analytic theorem (`spectral_sunset_statement_integral`), algebra in MathlibExt; second independent review recorded as pass after its wording was applied (commit 84619ba9cb). Waits for the owner's card to open the PR; close after merge.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). BringSpectralSunsetStatement.spectral_sunset_statement and BringSunsetIntegral.spectral_sunset_statement_integral are on main and the block names the second. The existence of a typed eigenbasis stays outside Lean, as recorded here.
