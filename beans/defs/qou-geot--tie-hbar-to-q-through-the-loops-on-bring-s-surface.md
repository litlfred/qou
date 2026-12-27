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
updated_at: 2026-12-27T05:40:00Z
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
