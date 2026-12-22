---
# qou-q6j2
$schema: bean/1.0.0
title: '6j infra part 2: theta, tetrahedron, cleared 6j symbol, Racah sum, orthogonality, pentagon, symmetries'
status: todo
type: task
priority: normal
tags:
    - mathlibext
    - six-j
created_at: 2026-12-17T13:34:06Z
updated_at: 2026-12-22T16:05:00Z
parent: qou-q6ji
---

Scope (handoff 2026-12-17, items 2-4): theta and tetrahedron evaluations in the Kauffman-Lins normalisation as (numerator, denominator) pairs; the 6j symbol as tet * Delta / (theta * theta) with the cleared form primary and the quotient form under unit hypotheses; the terminating Racah sum and its identification with the terminating q-Racah 4phi3 in base q^2 as far as provable without sorry; orthogonality, Biedenharn-Elliott pentagon and tetrahedral symmetries, small spins first. Anything not proved is listed here by name with its citation, never left as a sorry.

Ref: Kauffman-Lins, Temperley-Lieb Recoupling Theory and Invariants of 3-Manifolds (1994), Ch. 6-7, 9; Kirillov-Reshetikhin (1989); Masbaum-Vogel, 3-valent graphs and the Kauffman bracket (1994).

Part 2a is up: MathlibExt/QuantumSixJ/Racah.lean on branch claude/mathlibext-quantum-6j-racah, head 47787f8b2a (qBinom_symm, qMult, racahSum with its 144 symmetries, theta / tet / 6j as pairs, spin-1/2 values). lean-direct exit 0, no sorry. What it leaves open is bean qou-q6j3.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.
