---
name: chiral-holonomy-nuclear
description: 2026-12-03 chiral (mirror-odd) braid holonomy on nuclear cycles: charge symmetric, zero on ground blocks; PR #10967, issue #10966
metadata:
  type: project
  modified: 2026-12-03T14:01:22.736Z
---
- Owner hypothesis 2026-12-03: missing chiral/torsion (non-abelian Stokes, right-hand rule) term in binding/activation/rebound; tetrahedron stores chiral energy in higher towers.
- PR #10967 (branch claude/project-thread-wy2v3b), probe computations/probes/chiral_holonomy/, audit docs/audits/2026-12-03-chiral-holonomy-nuclear-cycles.md. 7/7 preregistered held, exact sympy, scope (a).
- No braid word (σ or σ⁻¹) separates T_z=μ from −μ (Jimbo–Schur–Weyl) → chirality cannot give 3H CSB; only Cartan q^{4μ} (charge-like) is mirror- and T_z-odd.
- 3H/3He T=½ and 4He T=0 blocks: all cycle holonomies roots of unity (zero chiral energy); chiral energy only on higher-T blocks = G2 T(T+1) twist (already in corpus, G5 open).
- Planar q-6j bar-invariant: left/right tetrahedra equal; handedness only via framing θ_j ∝ q^{j(j+2)/2}.
- Phase 2 (owner said "Both"): PR #10992 / issue #10990: Lean ChiralHolonomyChargeSymmetry (3-strand, any word) + TetrahedronMirrorInvariance (6j, framing), sorry-free, plus prop/prf/rem blocks in nuclear-interactions. General-n via Garside cited only.
- Blocked: G5, level n=A vs 3A, scale (C9-Λ), aether P1–P3. General-n Lean (Garside) is the natural follow-up.
Related: [[nuclear-qbeta-binding-pieces]], [[c9-lambda-scale]]
