---
# qou-asp3
$schema: bean/1.0.0
title: 'nu_q handoff: ASEP gap = hbar_q^2 and Gaertner Cole-Hopf duality as anchors (R4, R5)'
status: completed
type: task
priority: normal
created_at: 2026-11-30T13:20:00Z
updated_at: 2026-12-31T18:45:00Z
parent: qou-asep
---

Exact: infinite-volume gap (sqrt p - sqrt r)^2 = (1 - q^{-1})^2 = hbar_q^2 (Lean gap_limit_eq_hbar_sq); so nu_q = hbar_q/2 = sqrt(gap)/2 numerically, which is NOT a derivation. Self-duality D = prod (1-eta_x) Q^{-N_{>x}} on the reflecting chain (A5); k=1 is the lattice Cole-Hopf of route C. Owned by the nu_q child (session_01EucfRm6SxmV46zcaaJMjVb) and the route-B session; this bean only hands over.

2026-12-31 (session_01EucfRm6SxmV46zcaaJMjVb): COMPLETED, handover received and absorbed, verified on origin/main f5c90ea0fc. (1) Gap anchor: docs/audits/2026-11-30-qns-nu-q-derivation-options.md section 0a records gap = hbar_q^2 as a lead, not a derivation (PR #10495, merge bfb578634d). (2) Lattice Cole-Hopf anchor: same memo, cross-linked as the lattice form of route C; route C is on main as prop:euclidean-cole-hopf-viscosity (folio/meqou-geometry-and-mass/mechanics-of-the-aether/euclidean-cole-hopf-viscosity.md, Lean QOU.FluidDynamics.EuclideanColeHopf). The ASEP Lean (gap_limit_eq_hbar_sq) moved to MathlibContrib.LowDimTopology.HeckeASEP in litlfred/mathlib4 (shim folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HeckeASEP.lean); not re-verified here, because that repository is not attached to this session. nu_q itself is now N75 (identification), PR #22245.
