# What fixes the sector weights of the decay functional (2026-12-24)

Bean qou-tcnr. No block, number or scored row changes. No probe was run and no measured value is used.
Lean: `BraidKnotOctonion/SectorWeightKink.lean` (any number of strands) and `QOU/Nuclear/DecayFunctionalKink.lean` (the nucleon
pair), over any commutative ring with invertible `q`, no `sorry`.

## Question

The free-neutron decay functional is `ε = w_n tr M_n − w_p tr M_p`, with `tr` the trace on the weight space of the
neutron or proton sector of three strands. The paper takes `w_n / w_p = q^{±2}` from the pivotal element (the exponent's sign is
the label convention). The audit of 2026-12-18 left a choice open: the pivotal element could instead sit in the density. After
conditioning on charge that gives `w_n = w_p`, and the split is zero. What decides between the two?

## Result

Condition K (first Markov move): closing the last strand after one crossing gives a functional of the remaining strands that
again depends only on the sector. An arbitrary factor per sector is allowed.

| Statement | Lean |
|---|---|
| K forces `w(k+1) = q² w(k)` for neighbouring sectors `1 ≤ k ≤ n` of `n + 2` strands | `ratio_forced` |
| On three strands this is exactly the nucleon pair | `nucleon_ratio` |
| The weights `s q^{2k}` satisfy K, for every `s` | `kinkInvariant_geometric` |
| Equal weights leave only `(q² − 1) w = 0` | `equal_weights` |
| If `q ↦ q⁻¹` exchanges the two sectors, the weights are `q⁻¹ s` and `q s` with `s` invariant | `exists_normaliser` |
| The functional is then `s (q tr M_n − q⁻¹ tr M_p)` | `decay_eq` |

**Why.** Take a word of the first `n + 1` strands with `k` second letters. If its last letter is the first one, the closure is
`q w(k) + (q − q⁻¹) w(k+1)`; if it is the second one, the closure is `q w(k+1)`. Both words lie in the same sector, so the two
values agree, and `w(k) = q⁻² w(k+1)` follows.

## What this changes

- The conditioned density reading does not satisfy K unless `q² = 1` or the weights vanish. So the open choice becomes a
  question about K, not about where an operator is written.
- The assumption "the amplitude is the weight-space trace" is replaced by two weaker ones: K, and the exchange of the
  sectors under `q ↦ q⁻¹`.
- The factor `s` is not fixed. The per-state value is `1/3` and the share in the Markov trace is `1/[2]³`; both are invariant
  under `q ↦ q⁻¹`. In `m_n − m_p = |ε| Λ` only the product `s Λ` enters, so `s` and the energy scale are one unknown.

## What stays open

1. Why the physical decay functional satisfies K. The mass functional of the paper does, because it is the Markov trace. The
   decay functional is defined as a difference of its two sector components, up to `s`.
2. Why the element is `V³` in both sectors.
3. The product `s Λ` (`conj:decay-energy-scale`).

## Literature

That a trace invariant under the Markov moves needs the weight `diag(q⁻¹, q)` on each strand, up to scale, is the
standard notion of an enhanced Yang-Baxter operator: V. Turaev, "The Yang-Baxter equation and invariants of links", Invent.
Math. 92 (1988). Cited from memory, not re-read. The point here is that one move, on the interior sectors, is enough.
