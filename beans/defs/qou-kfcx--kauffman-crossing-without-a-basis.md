---
# qou-kfcx
$schema: bean/1.0.0
title: 'Kauffman crossing: scalar endomorphisms and the square root of q without a chosen basis'
status: completed
type: task
priority: medium
parent: qou-xp08
created_at: 2026-12-23T17:31:33Z
updated_at: 2026-12-24T02:34:54Z
---

Issue #18473, branch claude/kauffman-crossing-simple (stacked on claude/half-twist-root). thm:kauffman-crossing: if the braiding of V0 transcribes to a + b (cup-cap), then ab = 1 and delta = -(a^2 + a^-2), and endomorphisms are scalars when delta^2 - 4 is not a zero divisor. Lean: MathlibExt/QuantumSL2/KauffmanCrossing.lean. Independent reading passed at 762a74d693.

## Follow-on
- [x] (thm:crossing-from-loop-value, PR 20196) corollary for a two-strand chiral universe over a domain with delta^2 != 4, from crossingInSpan_of_loopScalar, after PR #18437 merges
- [x] End(V x V) = R + R(cup-cap) in the same form, without a basis: thm:kauffman-fusion, issue #18480, branch claude/kauffman-fusion (stacked), Lean MathlibExt/QuantumSL2/KauffmanSquare.lean; condition: delta^2 - 4 not a zero divisor; independent reading passed at f5d34e3bf7
- [x] every map between any numbers of strands is planar: thm:strands-are-planar, issue #18490, branch claude/planar-strands (stacked), Lean MathlibExt/QuantumSL2/{TensorTower,StrandPower,StrandTower}.lean proved; read and passed at 898ab08de8, then strengthened at 64b7698716 to the conditions 2j <= l+1 and 3j <= m+n+2 (divided powers), second reading passed
- [x] sharpness for maps that commute with K, E, F: prop:planar-bounds-sharp, same branch, Lean MathlibExt/QuantumSL2/NonPlanar.lean; independent reading passed at d0f0b166d9
- [ ] (moved to qou-pbs7) sharpness for functors on a braided category: with F^(N+1) the divided power and Phi the map of that proposition, Psi = F^(N+1) Phi - Phi F^(N+1) commutes with K, E, F and D_0 and is not planar (computed by the reader for N = 1, 2, 3, not proved); then the category of maps that commute with all L_ij and L'_ij should be braided by c_q

https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW

2026-12-24: done. Merged with PR 18555.
