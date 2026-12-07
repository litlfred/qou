---
name: binding-error-anatomy
description: 2026-12-04 production binding 5.5% error is a cancellation: Coulomb ~10x too weak (implied spacing 21.5 fm vs 2.07) masked by short strong part; pairing/shell/half asymmetry missing
metadata:
  type: project
  modified: 2026-12-04T06:36:10.727Z
---
- Probe computations/probes/binding_error_anatomy/, audit docs/audits/2026-12-04-binding-error-anatomy.md, branch claude/project-thread-qc2vig. Diagnostic only, nothing wired.
- Overall strong scale fine (best s=0.998). Production Coulomb unit implies NN spacing 21.5 fm (cas) / 9.3 fm (beta) vs saturation 2.07 → ×10.4 too weak; Pb208 C 83 vs ~868 MeV.
- Rescaling Coulomb alone: 5.5% → 37%. So strong part is also short (Pb208 needs ~2504, has 1769).
- Residual shapes: asymmetry ≈ half a_A missing, pairing and shell absent. Unflagged choices: face/tet/hinge rules, geometric-mean caps, FCC placement, proton sublattice, cas vs beta radius.
- Changing production = owner call. See [[nuclear-qbeta-binding-pieces]], [[bound-neutron-qbeta-budget]].
