---
# qou-geot
$schema: bean/1.0.0
title: 'Tie ħ to q through the loops on Bring''s surface'
status: in-progress
type: task
priority: high
tags:
    - bring-geometry
created_at: 2026-12-27T04:32:00Z
updated_at: 2026-12-27T07:00:00Z
parent: qou-geoc
---

Follows the open question of qou-geob: Bring's surface can be quantized with all of S₅, but with a parameter ħ that nothing found so far ties to q.

Scope: the skein algebra of the closed surface with its S₅ action; the conventions relating A and q; real q (*-structure, trace, Hilbert space); the local picture at a fixed point on Bring; and whether ħ = f(q) is forced.

Not in scope: qou-geoh (explicit quantum traces) and the quantum-cone fibre, which other threads hold.

Being worked by the thread of session cse_01Qmmkt7GZn56LgRXmDx59mY.

## Done when

ħ = f(q) is derived, or shown not to be forced, with the choices that remain named.

## Verdict, 2026-12-27

- S₅ acts on the loop algebra for every q, over any commutative ring with A a unit. The no-go results concern quantum versions of Bring itself, so there is no contradiction.
- The level's ħ is tied to q by construction, log q = iπ/(k + 2). **Bring's own ħ = 1/N is not tied to q.** For no q are the weight-r forms a module over the loop algebra with a V strand (by hand, two steps in Lean).
- With one added premise, that a particle is a puncture with a form-valued wave function, only 1/ħ mod 1 is fixed: N ≡ ∓2/(k + 2) for the adjoint. There is no real solution for real q ≠ 1.
- For real q an invariant trace and a unitary representation exist (cited), with log q = π/s and s continuous, so q₀ is not selected.
- Level 3 on Bring is Fibonacci ⊗ the mirror of level 1, 800 = 50 × 16, compatibly with S₅, and the same happens at every odd level. √−3 does not survive in level 1's data, so this gives no link from √−3 to √5.
- The ζ₅ in the closed-surface shears is a classical cross-ratio, the same for every A. It is not q.

**Open:** what selects s, and litlfred's choice about the premise.

Source: `/mnt/project-files/hbar-q-loops-2026-12-27/results.md`, with `LoopFibreTwist.lean` there, recorded at that thread's request.

## The particle premise, 2026-12-27

litlfred chose to **study** the premise that a particle is a marked point on Bring's surface with a form-valued wave function. It is not adopted.

- It exists at every level k ≥ 2, with 1/ħ = n − 2/(k + 2) for the adjoint and n a free whole number (a published Chern class gives the same relation, arXiv:1311.3028).
- A finite-rank internal space forces the twist to be a root of unity: θ^(6d) = 1, and θ^d = 1 with S₅ (Lean, `ParticleTwist.lean`). So real q ≠ 1 is excluded.
- It differs from the premise that particles are sources of quantum pressure, which allows real q. litlfred has a card to choose between them.

Source: `/mnt/project-files/hbar-q-loops-2026-12-27/particle-premise.md`.

## The quantum-pressure picture, 2026-12-27

litlfred chose the quantum-pressure picture over the marked point (reported by the thread "Tie ħ to q through Bring's loops").

- **Failed:** a step that joins symmetric points of Bring's tiling. For every whole weight N ≥ 1 it needs q + 1/q ≥ √2·φ ≈ 2.288, and the paper has 2.011. The shortest such distance has cosh = φ/√2; the pentagon edge has cosh = φ.
- **Failed:** a fall of 1/q per edge on the {5,4} tiling. With the forced shunt it holds at a vertex if and only if the side neighbours average the vertex value (Lean, any commutative ring). On the lift the field falls faster (computed).
- **Open:** the step as a scaling of Bring's cone by q, as in N64. The fall is then exactly q^(−N), N64's unit Reeb weight gives N = 1, and no length is needed. It needs N64's Reeb circle to be the fibre circle of Bring's cone, for which no proof has been found.

Source: `/mnt/project-files/hbar-q-loops-2026-12-27/pressure-network.md`, with `PressureStep.lean` there.

## Is N64's Reeb circle the fibre circle of Bring's cone? 2026-12-27

- **q = 1: yes, up to a double cover.** A spin structure makes Bring's fibre circle the right maximal torus of SL₂. By hand; needs a second reading.
- **q ≠ 1: not proved.** In a commutative domain with q ≠ 1 and q² ≠ 1, every classical point of the aether has b = c = 0 and ad = 1 (Lean, `character_diagonal`). So the non-commutative loop group of Bring's surface can't sit inside it. This rules out that construction, not every quantum version of Bring.
- **Correction:** one strand has N = 1/2, so ħ = 2 in the area normalisation, not ħ = 1.
- States: N = 1 has 4. N = 1/2 has none with all of S₅. With A₅ there are two doublets V and V′ whose product is the 4 coordinates.
- Reader's note (thread "Nail down Bring's geometric connections"): those doublets are the sections of the two rulings, O(1,0) and O(0,1) on Bring. Each has degree 3, but neither is a spin structure, since the two are different and only their product is K.

Nothing is adopted. Source: `/mnt/project-files/hbar-q-loops-2026-12-27/circle-match.md`, with `ReebMatch.lean` there.

## The quantum quadric route, 2026-12-27

**Failed for real q ≠ 1.** With V and V′ as strands the ring is the quantum 2×2 matrices of determinant zero, where a normal Bring cubic is already excluded (qou-geod). In the axis of a 5-cycle, the two-sided ideal of the cubic contains each of its four monomials times powers of a generator (Lean, `piece_mem_of_isUnit`). The quotient has constant dimension 8 from degree 6 on, at the four values of q computed, where Bring's own ring grows by 6 a degree. So it is a finite set of points, not a curve. The same holds with 1/q on the second strand.

The by-hand steps for q = 1 in `circle-match.md` (§2 and §4) have had their second reading, with no error found.

Source: `/mnt/project-files/hbar-q-loops-2026-12-27/quantum-quadric.md`, with `quantum_quadric.py` and `QuantumQuadric.lean`.

## q only as the time step, 2026-12-27

After litlfred's message on Wick-rotated time steps. If q acts only as the step, Bring's surface need not be deformed.

- The step by any unit q acts on the classical cone and commutes with every symmetry that keeps the weights (Lean).
- Products of opposite weights, from the aether at q and from functions on the spin cover of Bring's unit tangent bundle, form an algebra. In it the aether's step by u is Bring's step by u⁻¹ (Lean, `step_eq_step_inv`). For this use the obstacle at q ≠ 1 is gone.
- **Limit:** the proof works for any two graded algebras. It does not single out Bring, does not tie ħ to q, and nothing fixes the size of the tiling. Using it is a choice of setting.
- The factor 2 (one strand is N = 1/2) needs one extra condition: tangent direction paired with tangent direction.

Nothing is adopted. Source: `/mnt/project-files/hbar-q-loops-2026-12-27/time-step.md`, with `TurnStep.lean`.

## Ruling and trace results, 2026-12-27

**litlfred ruled "Only in the time step"** for where q acts on Bring's surface. Draft [PR 20474](https://github.com/litlfred/qou/pull/20474) records it.

- For braid generators x, y, the commutator of two full twists is (x y⁻¹)³, the Borromean braid, and the commutator of two crossings is y⁻¹x (Lean, `TileHolonomy.lean`).
- For two unipotent steps of size ħ_q, the trace weighted by q and 1/q exceeds q + 1/q by exactly 2ħ_q times the shunt (Lean).
- No S₅-equivariant map from the 240 ideal tetrahedra to the 240 flag triangles keeps neighbours together (computed over all 240 surjections of the figure-eight group to S₅; each gives 20 cusps).
- No reason was found for 1/ħ_q² in the mass law.

Source: `/mnt/project-files/hbar-q-loops-2026-12-27/stokes-traces.md`.

## Twisted Dirac operator with tile holonomies, 2026-12-27

- The face formula d₁d₀ = H − 1 holds for transports that don't commute (Lean).
- The trace of D² does not see the connection. The trace of D⁴ sees the sum over faces of τ(2 − H − H⁻¹), which adds up over Bring's 24 pentagons (Lean, and checked exactly on the map with 30 vertices, 60 edges and 24 faces).
- The Borromean Markov trace is 1 minus half of one such term.
- The curvature does not explain 1/ħ_q² in the mass law. A rule that would give the power −2 is on a card for litlfred and is **not adopted**.

Source: `/mnt/project-files/hbar-q-loops-2026-12-27/twisted-dirac.md`. The Lean, `QOU.BringsSurface.TileHolonomy`, is on draft [PR 20474](https://github.com/litlfred/qou/pull/20474), which also carries ledger rows 47 and 48.

## Return maps and pentagon tiles, 2026-12-27

- The figure-eight braid is the first return of a piece of Dehornoy's section to itself on Bring's surface. Only even powers of the crossing tile return, so the Borromean braid does not (Lean, `returns_even`; the lift by hand).
- If all 120 rotations are kept, a pentagon can carry a power of the tile only when the power is a multiple of 5, so neither braid of the mass laws fits (by hand, with exact computation).
- Without the symmetry every tile fits, so nothing is forced.
- The volumes of the returns do not give the ratio 2 of the laws, and q stays free.

Sources: `/mnt/project-files/hbar-q-loops-2026-12-27/return-maps.md`, `/mnt/project-files/hbar-q-loops-2026-12-27/pentagon-tiles.md`.
