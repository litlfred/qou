---
# qou-kfcx
$schema: bean/1.0.0
title: 'Kauffman crossing: scalar endomorphisms and the square root of q without a chosen basis'
status: in-progress
type: task
priority: medium
parent: qou-xp08
created_at: 2026-12-23T17:31:33Z
updated_at: 2026-12-23T18:15:46Z
---

Issue #18473, branch claude/kauffman-crossing-simple (stacked on claude/half-twist-root). thm:kauffman-crossing: if the braiding of V0 transcribes to a + b (cup-cap), then ab = 1 and delta = -(a^2 + a^-2), and endomorphisms are scalars when delta^2 - 4 is not a zero divisor. Lean: MathlibExt/QuantumSL2/KauffmanCrossing.lean. Independent reading passed at 762a74d693.

## Follow-on
- [ ] corollary for a two-strand chiral universe over a domain with delta^2 != 4, from crossingInSpan_of_loopScalar, after PR #18437 merges
- [x] End(V x V) = R + R(cup-cap) in the same form, without a basis: thm:kauffman-fusion, issue #18480, branch claude/kauffman-fusion (stacked), Lean MathlibExt/QuantumSL2/KauffmanSquare.lean; condition: delta^2 - 4 not a zero divisor; independent reading passed at f5d34e3bf7
- [ ] every map between any numbers of strands is planar: thm:strands-are-planar, issue #18490, branch claude/planar-strands (stacked), Lean MathlibExt/QuantumSL2/{TensorTower,StrandPower,StrandTower}.lean proved; read and passed at 898ab08de8, then strengthened at 64b7698716 to the conditions 2j <= l+1 and 3j <= m+n+2 (divided powers), second reading requested
- [ ] sharpness: Lean example of a non-planar equivariant map when a condition fails (first at 6 factors, q^2 = -1; computed by the reader, not proved)

https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW
