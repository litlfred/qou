---
# qou-geoh
$schema: bean/1.0.0
title: 'Quantum traces for closed curves on the whole Bring surface, compatible with the pentagon tiling'
status: completed
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T11:50:00Z
parent: qou-geoc
---

Dropped after 2026-12-07 (`computations/probes/bring_q_geodesics/RESULTS.md`). Quantum traces are computed exactly on the systole torus only, for an ideal triangulation that is not Bring's compact tiling. Open there: the closed surface, through its Kauffman bracket skein algebra, and whether the braid action moves these traces by quantum mutations.
The q there is the quantum-torus parameter. It is not identified with the Hecke q or with q₀.
Related: k8dj (S₅ on the quantum character variety).

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

A quantum trace is defined for the closed surface with its S₅ action, or the obstruction is named.

## 2026-12-27, result (thread "Settle which Podleś sphere fits Bring")

**Verdict: defined, with its S₅ action, and the generic-q obstruction is named.**
- Every A: the class [γ] in the skein algebra of the closed surface, with S₅ acting by automorphisms.
- Exact data on the tiling with vertices at the 24 pentagon centres: the 60 sides have shear ζ (primitive fifth root of 1), the 30 diagonals shear 1. Trivial holonomy at all 24 vertices, traces in ℤ[φ] at level √5, unchanged by flipping all diagonals (`bring_closed_surface_traces/closed_shears.py`; Lean `puncture_five`, `puncture_ten`).
- A a primitive N-th root of −1, N odd: a unique irreducible representation of dimension N⁹ with T_N(ρ(γ)) = −tr γ (cited: arXiv:1505.01522, arXiv:2211.13700). The S₅ action on it is by hand.
- **Obstruction at generic q:** quantum traces embed the algebra of the 24-punctured surface. Filling the punctures works on a subspace of a representation, not as an algebra map.

Not done: explicit N⁹ matrices. The structure for every q (*-structures, functionals, ħ = f(q)) is with the thread on ħ and loops.

Full note: [2026-12-27-podles-family-bring-cayley-closed-traces.md](https://github.com/litlfred/qou/blob/claude/project-thread-tghqa0/docs/audits/2026-12-27-podles-family-bring-cayley-closed-traces.md) (branch `claude/project-thread-tghqa0`, PR #20624, issue #20623).
